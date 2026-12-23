#!/usr/bin/env python3
"""On-demand fetcher for the external MiniMax-AI/Chip-First-Exam (Analog 2608) netlist suite.

Downloads pinned SKY130 SPICE reference netlists (and optional instructions /
reference signoff metrics) into a gitignored local cache directory. Upstream
benchmark content is CC-BY-NC-4.0 and is never vendored into this repository.

Python 3 standard library only.
"""
from __future__ import annotations

import argparse
import json
import sys
import urllib.request
from pathlib import Path
from typing import Any

USER_AGENT = "cktir-golden-schematics/1.0 (cfe-2608-fetcher)"
RAW_BASE = "https://raw.githubusercontent.com"
DEFAULT_MANIFEST = Path("benchmarks/cfe-2608/manifest.json")
DEFAULT_OUT = Path("benchmarks/cfe-2608/.cache")


def _http_get_text(url: str, timeout: int = 30) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read().decode("utf-8")


def load_manifest(path: Path) -> dict[str, Any]:
    data = json.loads(path.read_text(encoding="utf-8"))
    if data.get("vendored_netlists") is not False:
        raise ValueError("Manifest must declare vendored_netlists=false for CC-BY-NC-4.0 isolation.")
    if not data.get("upstream_repo") or not data.get("upstream_commit"):
        raise ValueError("Manifest must pin upstream_repo and upstream_commit.")
    if not isinstance(data.get("entries"), list) or not data["entries"]:
        raise ValueError("Manifest entries must be a non-empty list.")
    return data


def select_entries(
    entries: list[dict[str, Any]],
    *,
    tasks: str | None = None,
    family: str | None = None,
) -> list[dict[str, Any]]:
    selected = list(entries)
    if family:
        allowed_families = {f.strip() for f in family.split(",") if f.strip()}
        selected = [e for e in selected if e["family"] in allowed_families]
    if tasks:
        tokens = {t.strip() for t in tasks.split(",") if t.strip()}
        selected = [
            e
            for e in selected
            if e["task_id"] in tokens or str(e["slot"]) in tokens
        ]
    return selected


def build_raw_url(upstream_repo: str, upstream_commit: str, relpath: str) -> str:
    return f"{RAW_BASE}/{upstream_repo}/{upstream_commit}/{relpath.lstrip('/')}"


def fetch_cfe_2608(
    manifest_path: Path,
    out_dir: Path,
    *,
    tasks: str | None = None,
    family: str | None = None,
    include_instruction: bool = False,
    include_reference: bool = False,
    force: bool = False,
    dry_run: bool = False,
) -> dict[str, Any]:
    manifest = load_manifest(manifest_path)
    repo = manifest["upstream_repo"]
    commit = manifest["upstream_commit"]
    selected = select_entries(manifest["entries"], tasks=tasks, family=family)

    counts = {"fetched": 0, "kept": 0, "planned": 0}
    results: list[dict[str, Any]] = []

    for entry in selected:
        tid = entry["task_id"]
        task_dir = out_dir / tid
        file_specs: list[tuple[str, Path]] = [
            (entry["netlist_relpath"], task_dir / "circuit.spi"),
        ]
        if include_instruction:
            file_specs.append((entry["instruction_relpath"], task_dir / "instruction.md"))
        if include_reference:
            file_specs.append((entry["reference_metrics_relpath"], task_dir / "reference.json"))

        task_files: list[dict[str, str]] = []
        for relpath, dest in file_specs:
            url = build_raw_url(repo, commit, relpath)
            if dry_run:
                counts["planned"] += 1
                task_files.append({"url": url, "dest": str(dest), "status": "planned"})
                continue
            if dest.exists() and not force:
                counts["kept"] += 1
                task_files.append({"url": url, "dest": str(dest), "status": "kept"})
                continue
            content = _http_get_text(url)
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_text(content, encoding="utf-8")
            counts["fetched"] += 1
            task_files.append({"url": url, "dest": str(dest), "status": "fetched"})

        results.append({
            "slot": entry["slot"],
            "task_id": tid,
            "family": entry["family"],
            "files": task_files,
        })

    return {
        "suite_id": manifest["suite_id"],
        "upstream_repo": repo,
        "upstream_commit": commit,
        "license": manifest["license"],
        "benchmark_canary": manifest["benchmark_canary"],
        "selected_tasks": len(selected),
        "counts": counts,
        "tasks": results,
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Fetch pinned SKY130 SPICE netlists from MiniMax-AI/Chip-First-Exam (Analog 2608) into a gitignored cache."
    )
    parser.add_argument("--manifest", type=Path, default=DEFAULT_MANIFEST, help="Path to cfe-2608 manifest.json")
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT, help="Local cache directory (gitignored)")
    parser.add_argument("--tasks", type=str, default=None, help="Optional comma-separated task IDs or slot numbers (e.g. 44,11)")
    parser.add_argument("--family", type=str, default=None, help="Optional comma-separated circuit family filter")
    parser.add_argument("--include-instruction", action="store_true", help="Also fetch instruction.md for each selected task")
    parser.add_argument("--include-reference", action="store_true", help="Also fetch results/reference.json for each selected task")
    parser.add_argument("--force", action="store_true", help="Overwrite already-cached files")
    parser.add_argument("--dry-run", action="store_true", help="Validate manifest and print planned downloads without writing files")
    args = parser.parse_args(argv)

    report = fetch_cfe_2608(
        args.manifest,
        args.out,
        tasks=args.tasks,
        family=args.family,
        include_instruction=args.include_instruction,
        include_reference=args.include_reference,
        force=args.force,
        dry_run=args.dry_run,
    )

    print(
        f"[{report['suite_id']}] {report['upstream_repo']}@{report['upstream_commit'][:12]} "
        f"| license={report['license']} (non-commercial; do not use in training corpora)"
    )
    print(
        f"Selected tasks: {report['selected_tasks']} | "
        f"fetched={report['counts']['fetched']} kept={report['counts']['kept']} planned={report['counts']['planned']}"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
