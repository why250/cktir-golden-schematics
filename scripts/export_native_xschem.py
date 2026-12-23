#!/usr/bin/env python3
"""Render native high-fidelity Xschem SVGs (and SPICE netlists) inside IIC-OSIC-TOOLS.

Expects `xschem` and open-source PDKs (`sky130A`, `gf180mcuD`, `ihp-sg13g2`) under
`$PDK_ROOT` (default `/foss/pdks`), as provided by `hpretl/iic-osic-tools:latest`.
Shallow-clones each upstream repo at its pinned commit so local `.sym` subcircuit
symbols resolve cleanly alongside the PDK symbol libraries.
"""
from __future__ import annotations

import json
import os
import shutil
import subprocess
import sys
from pathlib import Path

PDK_DIR_MAP = {
    "sky130": "sky130A",
    "gf180mcu": "gf180mcuD",
    "sg13g2": "ihp-sg13g2",
    "ihp_sg13g2": "ihp-sg13g2",
}


def find_xschemrc(pdk_root: Path, pdk_key: str) -> Path | None:
    pdk_name = PDK_DIR_MAP.get(pdk_key, pdk_key)
    candidates = [
        pdk_root / pdk_name / "libs.tech" / "xschem" / "xschemrc",
        pdk_root / pdk_name / "libs.tech" / "xschem" / ".xschemrc",
    ]
    for c in candidates:
        if c.is_file():
            return c
    return None


def clone_upstream(repo: str, commit: str, cache_dir: Path) -> Path | None:
    dest = cache_dir / repo.replace("/", "__")
    if dest.is_dir():
        return dest
    dest.parent.mkdir(parents=True, exist_ok=True)
    url = f"https://github.com/{repo}.git"
    r = subprocess.run(["git", "clone", "--depth", "1", url, str(dest)], capture_output=True, text=True)
    if r.returncode != 0:
        print(f"  [warn] clone failed for {repo}: {r.stderr.strip()[:120]}")
        return None
    if commit:
        subprocess.run(["git", "-C", str(dest), "fetch", "--depth", "1", "origin", commit], capture_output=True)
        subprocess.run(["git", "-C", str(dest), "checkout", "--quiet", commit], capture_output=True)
    return dest


def main() -> int:
    repo_root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(".")
    pdk_root = Path(os.environ.get("PDK_ROOT", "/foss/pdks"))
    xschem_bin = shutil.which("xschem")
    if not xschem_bin:
        print("ERROR: xschem not found on PATH", file=sys.stderr)
        return 1

    manifest_path = repo_root / "cmos_pdk_manifest.json"
    sources_path = repo_root / "cmos_pdk_sources.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    sources_by_id = {
        s["circuit_id"]: s
        for s in json.loads(sources_path.read_text(encoding="utf-8")).get("circuits", [])
    }

    cache_dir = Path("/tmp/upstream_repos")
    svg_native = 0
    spice_native = 0

    for e in manifest.get("entries", []):
        cid = e.get("circuit_id") or e.get("id")
        pdk_key = e.get("pdk", "")
        cdir = repo_root / "cmos_pdk" / cid
        local_sch = cdir / "reference.sch"
        if not local_sch.is_file():
            continue

        rcfile = find_xschemrc(pdk_root, pdk_key)
        src_meta = sources_by_id.get(cid, {})
        up_repo = e.get("upstream_repo") or src_meta.get("repo", "")
        up_commit = e.get("upstream_commit", "")
        up_sch_rel = src_meta.get("sch_path", "")

        sch_to_render = local_sch
        extra_paths: list[str] = [str(cdir.resolve())]
        if up_repo and up_sch_rel:
            up_dir = clone_upstream(up_repo, up_commit, cache_dir)
            if up_dir is not None:
                cand = up_dir / up_sch_rel
                if cand.is_file():
                    sch_to_render = cand
                    extra_paths.insert(0, str(cand.parent.resolve()))
                    if cand.parent.parent != up_dir.parent:
                        extra_paths.append(str(cand.parent.parent.resolve()))
                    extra_paths.append(str(up_dir.resolve()))

        env = os.environ.copy()
        env["PDK_ROOT"] = str(pdk_root)
        env["PDK"] = PDK_DIR_MAP.get(pdk_key, pdk_key)

        lib_append = "".join(f":{p}" for p in extra_paths)
        tcl_svg = f"append XSCHEM_LIBRARY_PATH {lib_append}; set dark_colorscheme 0"
        tmp_out_dir = Path("/tmp/xschem_svg_out")
        tmp_out_dir.mkdir(parents=True, exist_ok=True)
        svg_tmp = tmp_out_dir / f"{cid}.svg"
        svg_out = cdir / "reference.svg"
        if svg_tmp.exists():
            svg_tmp.unlink()

        cmd_svg = [xschem_bin, "-q", "-x"]
        if rcfile is not None:
            cmd_svg.extend(["--rcfile", str(rcfile)])
        cmd_svg.extend(["--tcl", tcl_svg, "--svg", "--plotfile", str(svg_tmp), str(sch_to_render.resolve())])

        r_svg = subprocess.run(cmd_svg, env=env, cwd=str(sch_to_render.parent), capture_output=True, text=True, timeout=60)
        if not (svg_tmp.is_file() and svg_tmp.stat().st_size > 500):
            # Fallback: invoke xschem svg_draw via --tcl
            tcl_draw = f"{tcl_svg}; xschem svg_draw {{{svg_tmp}}}"
            cmd_svg2 = [xschem_bin, "-q", "-x"]
            if rcfile is not None:
                cmd_svg2.extend(["--rcfile", str(rcfile)])
            cmd_svg2.extend(["--tcl", tcl_draw, str(sch_to_render.resolve())])
            r_svg = subprocess.run(cmd_svg2, env=env, cwd=str(sch_to_render.parent), capture_output=True, text=True, timeout=60)

        if svg_tmp.is_file() and svg_tmp.stat().st_size > 500:
            shutil.copyfile(svg_tmp, svg_out)
            e["svg_path"] = f"cmos_pdk/{cid}/reference.svg"
            e["svg_renderer"] = "xschem-native"
            svg_native += 1
            status_svg = f"SVG=native({svg_out.stat().st_size}B)"
        else:
            err_snip = (r_svg.stderr or r_svg.stdout or "").strip().replace("\n", " ")[:90]
            status_svg = f"SVG=fallback(rc={r_svg.returncode},{err_snip})"

        # Also attempt native SPICE netlist export for entries missing source.sp
        spice_out = cdir / "source.sp"
        status_sp = "SP=existing" if spice_out.is_file() else "SP=missing"
        if not spice_out.is_file():
            sp_tmp = cdir / "source.native.sp"
            tcl_sp = f"append XSCHEM_LIBRARY_PATH {lib_append}"
            cmd_sp = [xschem_bin, "-q", "-x", "-n"]
            if rcfile is not None:
                cmd_sp.extend(["--rcfile", str(rcfile)])
            cmd_sp.extend(["--tcl", tcl_sp, "-o", str(cdir.resolve()), "-N", sp_tmp.name, str(sch_to_render.resolve())])
            subprocess.run(cmd_sp, env=env, cwd=str(sch_to_render.parent), capture_output=True, text=True, timeout=60)
            if sp_tmp.is_file() and sp_tmp.stat().st_size > 80:
                sp_tmp.replace(spice_out)
                e["spice_path"] = f"cmos_pdk/{cid}/source.sp"
                spice_native += 1
                status_sp = f"SP=native({spice_out.stat().st_size}B)"
            elif sp_tmp.exists():
                sp_tmp.unlink()

        print(f"  {cid:32s} | {pdk_key:10s} | {status_svg:24s} | {status_sp}")

    entries = manifest.get("entries", [])
    manifest["summary"] = {
        **(manifest.get("summary") or {}),
        "with_svg": sum(1 for x in entries if x.get("svg_path")),
        "with_native_xschem_svg": svg_native,
        "with_spice": sum(1 for x in entries if x.get("spice_path")),
    }
    manifest_path.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"\nNative Xschem export complete: native_svg={svg_native}/{len(entries)}, new_native_spice={spice_native}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
