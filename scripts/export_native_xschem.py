#!/usr/bin/env python3
"""Render native high-fidelity Xschem SVGs (and missing SPICE netlists) via Xschem.

Expects `xschem` and open-source PDKs (`sky130A`, `gf180mcuD`, `ihp-sg13g2`) under
`$PDK_ROOT` (default `/foss/pdks`), as provided by `hpretl/iic-osic-tools:latest`.
Shallow-clones each upstream repo at its pinned commit so local `.sym` subcircuit
symbols resolve cleanly alongside the PDK symbol libraries.

Export strategy per circuit:
  1. Primary:    xschem -q -x ... --command "xschem zoom_full center; xschem print svg {<out>} <W> <H>; exit" <sch>
  2. Fallback 1: xschem -q -x ... --command "xschem print svg {<out>} <W> <H> <x1> <y1> <x2> <y2>; exit" <sch>
  3. Fallback 2: xvfb-run -a -s "-screen 0 <W>x<H>x24" xschem -q ... --command "xschem zoom_full center; xschem print svg {<out>} <W> <H>; exit" <sch>
"""
from __future__ import annotations

import argparse
import json
import os
import re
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

EXTRA_PDK_XSCHEM_SUBDIRS = {
    "sg13g2": ["ihp-sg13cmos5l"],
    "ihp_sg13g2": ["ihp-sg13cmos5l"],
}

# External IP / stdcell symbol repos referenced by upstream .gitmodules or xschemrc
# but omitted from the standalone circuit repository.
EXTRA_SYMBOL_REPOS: dict[str, list[str]] = {
    "gf180_analog_switch": ["RTimothyEdwards/gf180mcu_as_sc_mcu7t3v3"],
    "gf180_por_top": ["RTimothyEdwards/gf180mcu_as_sc_mcu7t3v3"],
    "sky130_adc_12bit": [
        "RTimothyEdwards/sky130_ef_ip__ccomp3v",
        "RTimothyEdwards/sky130_ef_ip__cdac3v_12bit",
    ],
    "sky130_por": [
        "efabless/sky130_am_ip__ldo_01v8",
        "efabless/sky130_ak_ip__cmos_vref",
        "efabless/sky130_sw_ip__por",
        "RTimothyEdwards/sky130_ef_ip__analog_switches",
        "efabless/sky130_cw_ip",
    ],
    "sky130_rdac_8bit": [
        "efabless/sky130_ef_ip__samplehold",
    ],
}

_ABS_SYM_RE = re.compile(r"^(C\s+\{)(/[^}]+\.sym)(\})")


def extra_pdk_xschem_paths(pdk_root: Path, pdk_key: str) -> list[str]:
    out: list[str] = []
    for sub in EXTRA_PDK_XSCHEM_SUBDIRS.get(pdk_key, []):
        cand = pdk_root / sub / "libs.tech" / "xschem"
        if cand.is_dir():
            out.append(str(cand.resolve()))
    # Check PDK libs.ref for GF180 3.3V stdcells if preinstalled
    if pdk_key == "gf180mcu":
        sc_dir = pdk_root / "gf180mcuD" / "libs.ref" / "gf180mcu_as_sc_mcu7t3v3" / "xschem"
        if sc_dir.is_dir():
            out.append(str(sc_dir.resolve()))
    return out


def collect_sym_dirs(repo_dir: Path) -> list[str]:
    """Return all unique directories containing *.sym files inside a cloned dependency repo."""
    dirs: list[str] = []
    seen: set[str] = set()
    for sym_file in repo_dir.rglob("*.sym"):
        if ".git" in sym_file.parts:
            continue
        d = str(sym_file.parent.resolve())
        if d not in seen:
            seen.add(d)
            dirs.append(d)
    return dirs


def prepare_render_schematic(
    sch_path: Path,
    tmp_dir: Path,
    cid: str,
    pdk_root: Path,
    pdk_key: str,
    extra_paths: list[str],
) -> Path:
    """Rewrite unresolvable absolute author .sym paths in a temp copy without touching source .sch."""
    text = sch_path.read_text(encoding="utf-8", errors="replace")
    if not any(line.startswith("C {/") for line in text.splitlines()):
        return sch_path

    pdk_xschem_dir = pdk_root / PDK_DIR_MAP.get(pdk_key, pdk_key) / "libs.tech" / "xschem"
    changed = False
    new_lines: list[str] = []
    for line in text.splitlines():
        m = _ABS_SYM_RE.match(line)
        if m:
            abs_sym = m.group(2)
            if not Path(abs_sym).is_file():
                base = Path(abs_sym).name
                replacement = None
                # 1. Search upstream / local extra_paths by basename
                for ep in extra_paths:
                    cand = Path(ep) / base
                    if cand.is_file():
                        replacement = str(cand.resolve())
                        break
                # 2. Map double-underscore PDK names (e.g. sky130_fd_pr__pnp_05v5.sym -> sky130_fd_pr/pnp_05v5.sym)
                if replacement is None and "__" in base and pdk_xschem_dir.is_dir():
                    lib_part, sym_part = base.split("__", 1)
                    cand = pdk_xschem_dir / lib_part / sym_part
                    if cand.is_file():
                        replacement = f"{lib_part}/{sym_part}"
                if replacement is not None:
                    line = f"{m.group(1)}{replacement}{m.group(3)}{line[m.end():]}"
                    changed = True
        new_lines.append(line)

    if not changed:
        return sch_path
    tmp_dir.mkdir(parents=True, exist_ok=True)
    tmp_sch = tmp_dir / f"{cid}.resolved.sch"
    tmp_sch.write_text("\n".join(new_lines) + "\n", encoding="utf-8")
    return tmp_sch

MIN_SVG_BYTES = 4096
MIN_SVG_ELEMENTS = 10

_NUM_RE = re.compile(r"-?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?")
_SVG_OPEN_RE = re.compile(r"<svg\b([^>]*)>", re.IGNORECASE)
_ATTR_WIDTH_RE = re.compile(r'\bwidth="([^"]+)"')
_ATTR_HEIGHT_RE = re.compile(r'\bheight="([^"]+)"')
_ATTR_VIEWBOX_RE = re.compile(r'\bviewBox="([^"]+)"')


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


def parse_sch_bbox(
    sch_path: Path, pad_ratio: float = 0.08, min_pad: float = 120.0
) -> tuple[float, float, float, float]:
    """Return (x1, y1, x2, y2) covering all C/N/L/B/T/P coordinates in reference.sch with margin."""
    lines = sch_path.read_text(encoding="utf-8", errors="replace").splitlines()
    records: list[str] = []
    i = 0
    while i < len(lines):
        line = lines[i]
        if line and line[0] in ("N", "L", "B", "C", "T", "P") and len(line) > 1 and line[1] == " ":
            buf = [line]
            depth = line.count("{") - line.count("}")
            while depth > 0 and i + 1 < len(lines):
                i += 1
                buf.append(lines[i])
                depth += lines[i].count("{") - lines[i].count("}")
            records.append(" ".join(buf))
        i += 1

    xs: list[float] = []
    ys: list[float] = []
    for rec in records:
        tag = rec[0]
        if tag == "N":
            m = re.match(r"^N\s+(-?[\d.]+)\s+(-?[\d.]+)\s+(-?[\d.]+)\s+(-?[\d.]+)", rec)
            if m:
                xs.extend([float(m.group(1)), float(m.group(3))])
                ys.extend([float(m.group(2)), float(m.group(4))])
        elif tag in ("L", "B"):
            m = re.match(r"^[LB]\s+\d+\s+(-?[\d.]+)\s+(-?[\d.]+)\s+(-?[\d.]+)\s+(-?[\d.]+)", rec)
            if m:
                xs.extend([float(m.group(1)), float(m.group(3))])
                ys.extend([float(m.group(2)), float(m.group(4))])
        elif tag in ("C", "T"):
            m = re.match(r"^[CT]\s+\{[^}]*\}\s+(-?[\d.]+)\s+(-?[\d.]+)", rec)
            if m:
                xs.append(float(m.group(1)))
                ys.append(float(m.group(2)))
        elif tag == "P":
            m = re.match(r"^P\s+\d+\s+\d+\s+(.*?)\s*\{", rec)
            if m:
                nums = [float(v) for v in _NUM_RE.findall(m.group(1))]
                for k in range(0, len(nums) - 1, 2):
                    xs.append(nums[k])
                    ys.append(nums[k + 1])

    if not xs or not ys:
        return (-200.0, -150.0, 200.0, 150.0)

    min_x, max_x = min(xs), max(xs)
    min_y, max_y = min(ys), max(ys)
    dx = max(max_x - min_x, 400.0)
    dy = max(max_y - min_y, 300.0)
    pad_x = max(dx * pad_ratio, min_pad)
    pad_y = max(dy * pad_ratio, min_pad)
    return (min_x - pad_x, min_y - pad_y, max_x + pad_x, max_y + pad_y)


def compute_canvas_size(bbox: tuple[float, float, float, float], long_edge: int = 2000) -> tuple[int, int]:
    """Compute (width, height) preserving bbox aspect ratio, clamped to [800, 2400]."""
    x1, y1, x2, y2 = bbox
    dx = max(x2 - x1, 400.0)
    dy = max(y2 - y1, 300.0)
    if dx >= dy:
        width = long_edge
        height = int(round(long_edge * dy / dx))
    else:
        height = long_edge
        width = int(round(long_edge * dx / dy))
    width = max(800, min(2400, width))
    height = max(800, min(2400, height))
    return width, height


def count_svg_primitives(svg_txt: str) -> tuple[int, int, int]:
    """Return (paths, lines, texts) counts from SVG text."""
    paths = len(re.findall(r"<path\b", svg_txt))
    lines = len(re.findall(r"<line\b", svg_txt))
    texts = len(re.findall(r"<text\b", svg_txt))
    return paths, lines, texts


def _parse_numeric_dim(raw: str | None, fallback: float) -> float:
    if not raw:
        return fallback
    m = _NUM_RE.search(raw)
    if not m:
        return fallback
    val = float(m.group(0))
    return val if val > 0 else fallback


def normalize_xschem_svg(svg_txt: str, width: int, height: int) -> str:
    """Ensure root <svg> has explicit viewBox matching width/height and a white background."""
    m = _SVG_OPEN_RE.search(svg_txt)
    if not m:
        return svg_txt

    attrs = m.group(1)
    mw = _ATTR_WIDTH_RE.search(attrs)
    mh = _ATTR_HEIGHT_RE.search(attrs)
    w = _parse_numeric_dim(mw.group(1) if mw else None, float(width))
    h = _parse_numeric_dim(mh.group(1) if mh else None, float(height))
    w_str = f"{int(round(w))}" if abs(w - round(w)) < 1e-3 else f"{w:g}"
    h_str = f"{int(round(h))}" if abs(h - round(h)) < 1e-3 else f"{h:g}"

    if not _ATTR_VIEWBOX_RE.search(attrs):
        new_attrs = f'{attrs.rstrip()} viewBox="0 0 {w_str} {h_str}"'
        svg_txt = svg_txt[: m.start(1)] + new_attrs + svg_txt[m.end(1) :]

    # Ensure crisp white background rect if no l0/white background rect exists
    has_bg = bool(
        re.search(r'<rect\b[^>]*class="l0"', svg_txt)
        or re.search(r'<rect\b[^>]*fill="#(?:fff|ffffff|FFF|FFFFFF)"', svg_txt)
    )
    if not has_bg:
        bg_rect = f'\n<rect x="0" y="0" width="{w_str}" height="{h_str}" fill="#ffffff"/>\n'
        style_end = svg_txt.find("</style>")
        if style_end != -1:
            insert_at = style_end + len("</style>")
            svg_txt = svg_txt[:insert_at] + bg_rect + svg_txt[insert_at:]
        else:
            svg_open_end = svg_txt.find(">")
            if svg_open_end != -1:
                svg_txt = svg_txt[: svg_open_end + 1] + bg_rect + svg_txt[svg_open_end + 1 :]

    return svg_txt


def _is_valid_svg_candidate(svg_path: Path) -> tuple[bool, int, int, int, int]:
    """Return (valid, byte_size, paths, lines, texts)."""
    if not svg_path.is_file():
        return (False, 0, 0, 0, 0)
    size = svg_path.stat().st_size
    txt = svg_path.read_text(encoding="utf-8", errors="ignore")
    paths, lines, texts = count_svg_primitives(txt)
    valid = size > MIN_SVG_BYTES and (paths + lines) >= MIN_SVG_ELEMENTS
    return (valid, size, paths, lines, texts)


def _run_xschem_attempt(
    cmd: list[str],
    env: dict[str, str],
    cwd: Path,
    svg_tmp: Path,
    timeout: int = 90,
) -> tuple[bool, int, str, int, int, int, int]:
    """Execute one xschem attempt and return (valid, rc, err, size, paths, lines, texts)."""
    if svg_tmp.exists():
        svg_tmp.unlink()
    try:
        proc = subprocess.run(cmd, env=env, cwd=str(cwd), capture_output=True, text=True, timeout=timeout)
        rc = proc.returncode
        err = (proc.stderr or proc.stdout or "").strip().replace("\n", " ")[:120]
    except subprocess.TimeoutExpired:
        return (False, -1, "timeout", 0, 0, 0, 0)
    valid, size, paths, lines, texts = _is_valid_svg_candidate(svg_tmp)
    return (valid, rc, err, size, paths, lines, texts)


def build_arg_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(description="Export native uncropped Xschem SVGs for Tier-A CMOS PDK circuits.")
    p.add_argument("repo_root", nargs="?", default=".", help="Path to cktir-golden-schematics root")
    p.add_argument("--only", default="", help="Comma-separated list of circuit IDs to export")
    p.add_argument("--pdk", default="", help="Filter by PDK key (sky130|gf180mcu|sg13g2)")
    p.add_argument("--strict", action="store_true", help="Exit non-zero unless all selected circuits export validly")
    p.add_argument("--cache-dir", default="/tmp/cktir_upstream_repos", help="Cache directory for upstream clones")
    return p


def main(argv: list[str] | None = None) -> int:
    args = build_arg_parser().parse_args(argv)
    repo_root = Path(args.repo_root).resolve()
    pdk_root = Path(os.environ.get("PDK_ROOT", "/foss/pdks"))
    xschem_bin = shutil.which("xschem")
    if not xschem_bin:
        print("ERROR: xschem not found on PATH", file=sys.stderr)
        return 1
    xvfb_bin = shutil.which("xvfb-run")

    only_set = {s.strip() for s in args.only.split(",") if s.strip()} if args.only else set()
    pdk_filter = args.pdk.strip().lower()

    manifest_path = repo_root / "cmos_pdk_manifest.json"
    sources_path = repo_root / "cmos_pdk_sources.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    sources_by_id = {
        s["circuit_id"]: s
        for s in json.loads(sources_path.read_text(encoding="utf-8")).get("circuits", [])
        or json.loads(sources_path.read_text(encoding="utf-8")).get("sources", [])
    }

    cache_dir = Path(args.cache_dir)
    tmp_out_dir = Path("/tmp/xschem_svg_out")
    tmp_out_dir.mkdir(parents=True, exist_ok=True)

    selected_entries = []
    for e in manifest.get("entries", []):
        cid = e.get("circuit_id") or e.get("id")
        pdk_key = (e.get("pdk") or "").lower()
        if only_set and cid not in only_set:
            continue
        if pdk_filter and pdk_key != pdk_filter:
            continue
        selected_entries.append(e)

    if not selected_entries:
        print("ERROR: no matching circuits selected", file=sys.stderr)
        return 1

    svg_native = 0
    spice_native = 0
    failures: list[str] = []

    for e in selected_entries:
        cid = e.get("circuit_id") or e.get("id")
        pdk_key = e.get("pdk", "")
        cdir = repo_root / "cmos_pdk" / cid
        local_sch = cdir / "reference.sch"
        if not local_sch.is_file():
            failures.append(cid)
            print(f"  {cid:32s} | {pdk_key:10s} | SVG=missing_sch")
            continue

        rcfile = find_xschemrc(pdk_root, pdk_key)
        src_meta = sources_by_id.get(cid, {})
        up_repo = e.get("upstream_repo") or src_meta.get("upstream_repo") or src_meta.get("repo", "")
        up_commit = e.get("upstream_commit", "")
        up_sch_rel = src_meta.get("sch_path", "")

        sch_to_render = local_sch
        local_has_wires = any(
            line.startswith("N ")
            for line in local_sch.read_text(encoding="utf-8", errors="replace").splitlines()
        )
        extra_paths: list[str] = [str(cdir.resolve())]
        if up_repo and up_sch_rel:
            up_dir = clone_upstream(up_repo, up_commit, cache_dir)
            if up_dir is not None:
                cand = up_dir / up_sch_rel
                if cand.is_file():
                    cand_has_wires = any(
                        line.startswith("N ")
                        for line in cand.read_text(encoding="utf-8", errors="replace").splitlines()
                    )
                    if cand_has_wires or not local_has_wires:
                        sch_to_render = cand
                    extra_paths.insert(0, str(cand.parent.resolve()))
                    if cand.parent.parent != up_dir.parent:
                        extra_paths.append(str(cand.parent.parent.resolve()))
                    extra_paths.append(str(up_dir.resolve()))

        extra_dep_paths: list[str] = []
        for dep_repo in EXTRA_SYMBOL_REPOS.get(cid, []):
            dep_dir = clone_upstream(dep_repo, "", cache_dir)
            if dep_dir is not None:
                extra_dep_paths.extend(collect_sym_dirs(dep_dir))

        lib_paths = [*extra_pdk_xschem_paths(pdk_root, pdk_key), *extra_paths, *extra_dep_paths]
        sch_to_render = prepare_render_schematic(
            sch_to_render,
            tmp_out_dir,
            cid,
            pdk_root,
            pdk_key,
            extra_paths,
        )

        bbox = parse_sch_bbox(sch_to_render)
        x1, y1, x2, y2 = bbox
        width, height = compute_canvas_size(bbox)

        env = os.environ.copy()
        env["PDK_ROOT"] = str(pdk_root)
        env["PDK"] = PDK_DIR_MAP.get(pdk_key, pdk_key)

        lib_append = "".join(f":{p}" for p in lib_paths)
        tcl_svg = f"append XSCHEM_LIBRARY_PATH {lib_append}; set dark_colorscheme 0"
        svg_tmp = tmp_out_dir / f"{cid}.svg"
        svg_out = cdir / "reference.svg"
        sch_abs = str(sch_to_render.resolve())

        base_args = [xschem_bin, "-q", "-x"]
        if rcfile is not None:
            base_args.extend(["--rcfile", str(rcfile)])
        base_args.extend(["--tcl", tcl_svg])

        # Stage 1: Primary headless zoom_full center + print svg
        cmd_primary = [
            *base_args,
            "--command",
            f"xschem zoom_full center; xschem print svg {{{svg_tmp}}} {width} {height}; exit",
            sch_abs,
        ]
        # Stage 2: Explicit world bbox print svg
        cmd_bbox = [
            *base_args,
            "--command",
            f"xschem print svg {{{svg_tmp}}} {width} {height} {x1:.1f} {y1:.1f} {x2:.1f} {y2:.1f}; exit",
            sch_abs,
        ]
        attempts: list[tuple[str, list[str]]] = [
            ("primary", cmd_primary),
            ("bbox", cmd_bbox),
        ]
        # Stage 3: xvfb-run without -x
        if xvfb_bin:
            xvfb_cmd = [xvfb_bin, "-a", "-s", f"-screen 0 {width}x{height}x24", xschem_bin, "-q"]
            if rcfile is not None:
                xvfb_cmd.extend(["--rcfile", str(rcfile)])
            xvfb_cmd.extend(
                [
                    "--tcl",
                    tcl_svg,
                    "--command",
                    f"xschem zoom_full center; xschem print svg {{{svg_tmp}}} {width} {height}; exit",
                    sch_abs,
                ]
            )
            attempts.append(("xvfb", xvfb_cmd))

        exported_stage = ""
        best_info = (False, 0, "", 0, 0, 0, 0)
        for stage_name, cmd_attempt in attempts:
            res = _run_xschem_attempt(cmd_attempt, env, sch_to_render.parent, svg_tmp)
            valid, rc, err, size, paths, lines, texts = res
            if valid:
                exported_stage = stage_name
                best_info = res
                break
            if (paths + lines) > (best_info[4] + best_info[5]) or best_info[3] == 0:
                best_info = res

        if exported_stage:
            raw_svg = svg_tmp.read_text(encoding="utf-8", errors="ignore")
            norm_svg = normalize_xschem_svg(raw_svg, width, height)
            svg_out.write_text(norm_svg, encoding="utf-8")
            e["svg_path"] = f"cmos_pdk/{cid}/reference.svg"
            e["svg_renderer"] = "xschem-native"
            svg_native += 1
            _, _, _, size, paths, lines, texts = best_info
            status_svg = (
                f"SVG={exported_stage}({len(norm_svg.encode('utf-8'))}B,"
                f"p={paths},l={lines},t={texts},{width}x{height})"
            )
        else:
            _, rc, err, size, paths, lines, texts = best_info
            failures.append(cid)
            status_svg = f"SVG=FAIL(rc={rc},{size}B,p={paths},l={lines},{err})"

        # Only generate missing SPICE netlists; never overwrite existing source.sp
        spice_out = cdir / "source.sp"
        status_sp = "SP=existing" if spice_out.is_file() else "SP=missing"
        if not spice_out.is_file():
            sp_tmp = cdir / "source.native.sp"
            tcl_sp = f"append XSCHEM_LIBRARY_PATH {lib_append}"
            cmd_sp = [xschem_bin, "-q", "-x", "-n"]
            if rcfile is not None:
                cmd_sp.extend(["--rcfile", str(rcfile)])
            cmd_sp.extend(["--tcl", tcl_sp, "-o", str(cdir.resolve()), "-N", sp_tmp.name, sch_abs])
            subprocess.run(cmd_sp, env=env, cwd=str(sch_to_render.parent), capture_output=True, text=True, timeout=60)
            if sp_tmp.is_file() and sp_tmp.stat().st_size > 80:
                sp_tmp.replace(spice_out)
                e["spice_path"] = f"cmos_pdk/{cid}/source.sp"
                spice_native += 1
                status_sp = f"SP=native({spice_out.stat().st_size}B)"
            elif sp_tmp.exists():
                sp_tmp.unlink()

        print(f"  {cid:32s} | {pdk_key:10s} | {status_svg:48s} | {status_sp}")

    all_entries = manifest.get("entries", [])
    total_valid_svgs = 0
    for x in all_entries:
        xcid = x.get("circuit_id") or x.get("id")
        xsvg = repo_root / "cmos_pdk" / xcid / "reference.svg"
        if x.get("svg_renderer") == "xschem-native" and _is_valid_svg_candidate(xsvg)[0]:
            total_valid_svgs += 1

    manifest["summary"] = {
        **(manifest.get("summary") or {}),
        "with_svg": sum(1 for x in all_entries if x.get("svg_path")),
        "with_native_xschem_svg": total_valid_svgs,
        "with_spice": sum(1 for x in all_entries if x.get("spice_path")),
    }
    manifest_path.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    print(
        f"\nNative Xschem export complete: native_svg={svg_native}/{len(selected_entries)}, "
        f"total_valid_corpus_svgs={total_valid_svgs}/{len(all_entries)}, new_native_spice={spice_native}"
    )
    if failures:
        print(f"Failed circuits ({len(failures)}): {', '.join(failures)}", file=sys.stderr)
    if args.strict and svg_native != len(selected_entries):
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
