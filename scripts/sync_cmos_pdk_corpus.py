#!/usr/bin/env python3
"""Tier-A CMOS PDK golden schematic corpus sync tool (Python 3 stdlib only)."""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import shutil
import subprocess
import urllib.parse
import urllib.request
from datetime import UTC, datetime
from pathlib import Path
from typing import Any

ALLOWED_LICENSES = frozenset({"Apache-2.0", "MIT", "BSD-3-Clause", "CC0-1.0"})
DEFAULT_UA = (
    "Mozilla/5.0 (compatible; Google-Agent; "
    "+https://developers.google.com/crawling/docs/crawlers-fetchers/google-agent)"
)
REQUIRED_SOURCE_KEYS = ("circuit_id", "pdk", "topology", "upstream_repo", "sch_path", "license")


class LicenseError(ValueError):
    """Raised when an upstream repository has a non-permissive or mismatched SPDX license."""


def assign_split(circuit_id: str, calibration_ratio: float = 0.70) -> str:
    digest = hashlib.sha256(circuit_id.encode("utf-8")).digest()
    return "calibration" if (int.from_bytes(digest[:4], "big") / float(2**32)) < calibration_ratio else "heldout"


def validate_spdx_license(spdx_id: str | None, *, expected: str | None = None, repo: str = "") -> str:
    norm = (spdx_id or "").strip()
    if norm not in ALLOWED_LICENSES:
        raise LicenseError(f"Non-permissive SPDX license {norm!r} for {repo or 'source'} (allowed: {sorted(ALLOWED_LICENSES)})")
    if expected and expected.strip() != norm:
        raise LicenseError(f"License mismatch for {repo}: catalog={expected!r} vs upstream={norm!r}")
    return norm


def _http_get_text(url: str, *, ua: str, token: str | None = None, timeout: int = 20) -> str:
    headers = {"User-Agent": ua, "Accept": "application/vnd.github+json"}
    if token:
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read().decode("utf-8", errors="replace")


def _http_get_json(url: str, *, ua: str, token: str | None = None, timeout: int = 20) -> Any:
    return json.loads(_http_get_text(url, ua=ua, token=token, timeout=timeout))


def load_sources(sources_path: Path) -> tuple[list[dict[str, Any]], float]:
    data = json.loads(sources_path.read_text(encoding="utf-8"))
    sources = data.get("sources")
    if not isinstance(sources, list) or not sources:
        raise ValueError(f"Invalid or empty sources list in {sources_path}")
    seen: set[str] = set()
    for item in sources:
        if not isinstance(item, dict):
            raise TypeError("Each source entry must be a JSON object")
        for key in REQUIRED_SOURCE_KEYS:
            if not str(item.get(key) or "").strip():
                raise ValueError(f"Source entry missing required field {key!r}: {item}")
        cid = str(item["circuit_id"]).strip()
        if cid in seen:
            raise ValueError(f"Duplicate circuit_id in sources: {cid!r}")
        seen.add(cid)
        validate_spdx_license(str(item["license"]), repo=str(item["upstream_repo"]))
    return sources, float(data.get("calibration_ratio", 0.70))


def _resolve_repo_meta(repo: str, *, api_base: str, ua: str, token: str | None, cache: dict[str, tuple[str, str]]) -> tuple[str, str]:
    if repo in cache:
        return cache[repo]
    info = _http_get_json(f"{api_base.rstrip('/')}/repos/{repo}", ua=ua, token=token)
    spdx = (info.get("license") or {}).get("spdx_id") if isinstance(info.get("license"), dict) else None
    spdx_norm = validate_spdx_license(spdx, repo=repo)
    branch = str(info.get("default_branch") or "main")
    commit_info = _http_get_json(f"{api_base.rstrip('/')}/repos/{repo}/commits/{urllib.parse.quote(branch)}", ua=ua, token=token)
    sha = str(commit_info.get("sha") or "").strip()
    if not sha:
        raise ValueError(f"Failed to resolve HEAD commit SHA for {repo}@{branch}")
    cache[repo] = (spdx_norm, sha)
    return spdx_norm, sha


def _maybe_convert_xschem(sch_path: Path, svg_path: Path, spice_path: Path) -> tuple[bool, bool]:
    xschem_bin = shutil.which("xschem")
    if not xschem_bin:
        return svg_path.is_file(), spice_path.is_file()
    if not svg_path.is_file():
        subprocess.run([xschem_bin, "-q", "-x", "--svg", "--plotfile", str(svg_path), str(sch_path)], check=False, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    if not spice_path.is_file():
        subprocess.run([xschem_bin, "-q", "-x", "-n", "-o", str(spice_path.parent), "-N", spice_path.name, str(sch_path)], check=False, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return svg_path.is_file(), spice_path.is_file()


def sync_cmos_pdk_corpus(
    sources_path: Path,
    out_root: Path,
    *,
    api_base: str = "https://api.github.com",
    raw_base: str = "https://raw.githubusercontent.com",
    ua: str = DEFAULT_UA,
    token: str | None = None,
    dry_run: bool = False,
    convert_xschem: bool = False,
) -> dict[str, Any]:
    sources, cal_ratio = load_sources(sources_path)
    pdk_dir = out_root / "cmos_pdk"
    repo_cache: dict[str, tuple[str, str]] = {}
    entries: list[dict[str, Any]] = []
    counts = {"synced": 0, "kept": 0, "dry_run": 0}
    now_iso = datetime.now(UTC).strftime("%Y-%m-%dT%H:%M:%SZ")

    for src in sources:
        cid, repo = str(src["circuit_id"]).strip(), str(src["upstream_repo"]).strip()
        sch_rel, expected_lic = str(src["sch_path"]).strip().lstrip("/"), str(src["license"]).strip()
        split = assign_split(cid, cal_ratio)
        if dry_run:
            counts["dry_run"] += 1
            entries.append({
                "tier": "A", "id": cid, "circuit_id": cid, "pdk": src["pdk"], "topology": src["topology"],
                "license": expected_lic, "upstream_repo": repo, "upstream_commit": src.get("upstream_commit") or "DRY_RUN",
                "sch_path": f"cmos_pdk/{cid}/reference.sch", "svg_path": f"cmos_pdk/{cid}/reference.svg",
                "spice_path": f"cmos_pdk/{cid}/source.sp", "split": split,
            })
            continue

        spdx_lic, head_sha = _resolve_repo_meta(repo, api_base=api_base, ua=ua, token=token, cache=repo_cache)
        validate_spdx_license(spdx_lic, expected=expected_lic, repo=repo)
        commit_sha = str(src.get("upstream_commit") or head_sha).strip()
        cdir = pdk_dir / cid
        sch_out, receipt_out, svg_out, spice_out = cdir / "reference.sch", cdir / "LICENSE_RECEIPT.json", cdir / "reference.svg", cdir / "source.sp"

        reused = False
        if sch_out.is_file() and receipt_out.is_file():
            try:
                old = json.loads(receipt_out.read_text(encoding="utf-8"))
                reused = old.get("upstream_commit") == commit_sha and old.get("license") == spdx_lic and old.get("sch_path") == sch_rel
            except (OSError, json.JSONDecodeError):
                reused = False

        if reused:
            counts["kept"] += 1
        else:
            raw_url = f"{raw_base.rstrip('/')}/{repo}/{commit_sha}/{urllib.parse.quote(sch_rel)}"
            sch_text = _http_get_text(raw_url, ua=ua, token=token)
            if not sch_text.strip():
                raise ValueError(f"Empty schematic downloaded from {raw_url}")
            cdir.mkdir(parents=True, exist_ok=True)
            sch_out.write_text(sch_text, encoding="utf-8")
            receipt = {
                "tier": "A", "circuit_id": cid, "pdk": src["pdk"], "topology": src["topology"],
                "license": spdx_lic, "upstream_repo": repo, "upstream_commit": commit_sha,
                "sch_path": sch_rel, "source_url": raw_url, "verified_at": now_iso,
            }
            receipt_out.write_text(json.dumps(receipt, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
            counts["synced"] += 1

        if convert_xschem:
            _maybe_convert_xschem(sch_out, svg_out, spice_out)

        entries.append({
            "tier": "A", "id": cid, "circuit_id": cid, "pdk": src["pdk"], "topology": src["topology"],
            "license": spdx_lic, "upstream_repo": repo, "upstream_commit": commit_sha,
            "sch_path": f"cmos_pdk/{cid}/reference.sch",
            "svg_path": f"cmos_pdk/{cid}/reference.svg" if svg_out.is_file() else None,
            "spice_path": f"cmos_pdk/{cid}/source.sp" if spice_out.is_file() else None,
            "split": split,
        })

    entries.sort(key=lambda e: e["circuit_id"])
    cal_cnt = sum(1 for e in entries if e["split"] == "calibration")
    manifest = {
        "schema": "cktir-cmos-pdk-manifest-v1", "tier": "A", "updated_at": now_iso,
        "allowed_licenses": sorted(ALLOWED_LICENSES), "calibration_ratio": cal_ratio,
        "summary": {"total": len(entries), "calibration": cal_cnt, "heldout": len(entries) - cal_cnt, "status_counts": counts},
        "entries": entries,
    }
    if not dry_run:
        (out_root / "cmos_pdk_manifest.json").write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return manifest


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Sync Tier-A permissive CMOS PDK golden schematics.")
    ap.add_argument("--sources", type=Path, default=Path("cmos_pdk_sources.json"), help="Seed catalog JSON.")
    ap.add_argument("--out", type=Path, default=Path("."), help="Target repository root directory.")
    ap.add_argument("--dry-run", action="store_true", help="Validate catalog schema and 70/30 split without network calls.")
    ap.add_argument("--convert-xschem", action="store_true", help="Invoke xschem (if on PATH) for SVG/SPICE export.")
    ap.add_argument("--user-agent", default=DEFAULT_UA, help="HTTP User-Agent header.")
    args = ap.parse_args(argv)
    manifest = sync_cmos_pdk_corpus(
        args.sources.resolve(), args.out.resolve(), ua=args.user_agent,
        token=os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN"),
        dry_run=args.dry_run, convert_xschem=args.convert_xschem,
    )
    s = manifest["summary"]
    print(f"Tier-A CMOS PDK sync ({'dry-run' if args.dry_run else 'live'}): total={s['total']} calibration={s['calibration']} heldout={s['heldout']} counts={s['status_counts']}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
