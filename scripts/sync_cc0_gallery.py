#!/usr/bin/env python3
"""Incremental CC0-1.0 golden schematic sync script (Python 3 stdlib only).

Fetches public ``verified=1&netlistable=1`` circuits from analog-canvas Community Gallery,
strictly filters for explicit ``CC0-1.0`` dedication receipts (never inferring licenses on
legacy entries), downloads ``schematic.svg`` and ``source.sp`` for new/updated revisions,
and maintains a deterministic 70% calibration / 30% heldout ``manifest.json``.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import sys
import urllib.error
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor, as_completed
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

DEFAULT_BASE_URL = "https://analog-canvas.tokenzhang.com"
DEFAULT_UA = (
    "Mozilla/5.0 (compatible; Google-Agent; "
    "+https://developers.google.com/crawling/docs/crawlers-fetchers/google-agent)"
)


def _http_get_text(url: str, *, ua: str, timeout: int = 20) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": ua})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read().decode("utf-8", errors="replace")


def _http_get_json(url: str, *, ua: str, timeout: int = 20) -> Any:
    return json.loads(_http_get_text(url, ua=ua, timeout=timeout))


def _has_explicit_cc0_receipt(rights: Any) -> bool:
    """Return True iff ``rights`` carries an explicit CC0-1.0 dedication receipt."""
    if not isinstance(rights, dict):
        return False
    top_lic = rights.get("license") or rights.get("spdx") or rights.get("dedication")
    if isinstance(top_lic, str) and top_lic.strip().upper() == "CC0-1.0":
        return True
    contribs = rights.get("contributions")
    if isinstance(contribs, list) and contribs:
        for item in contribs:
            if isinstance(item, dict):
                lic = item.get("license") or item.get("spdx")
                if isinstance(lic, str) and lic.strip().upper() == "CC0-1.0":
                    return True
    return False


def _assign_split(entry_id: str, calibration_ratio: float = 0.70) -> str:
    digest = hashlib.sha256(entry_id.encode("utf-8")).digest()
    bucket = int.from_bytes(digest[:4], "big") / float(2**32)
    return "calibration" if bucket < calibration_ratio else "heldout"


def _list_verified_netlistable(base_url: str, *, ua: str, max_items: int | None = None) -> list[dict[str, Any]]:
    entries: list[dict[str, Any]] = []
    cursor: str | None = None
    while True:
        params = {"verified": "1", "netlistable": "1", "limit": "60", "order": "oldest"}
        if cursor:
            params["cursor"] = cursor
        url = f"{base_url.rstrip('/')}/api/gallery?{urllib.parse.urlencode(params)}"
        page = _http_get_json(url, ua=ua)
        batch = page.get("entries") or []
        if not batch:
            break
        entries.extend(batch)
        if max_items is not None and len(entries) >= max_items:
            return entries[:max_items]
        cursor = page.get("nextCursor")
        if not cursor:
            break
    return entries


def _sync_one_entry(
    entry: dict[str, Any],
    *,
    base_url: str,
    circuits_dir: Path,
    ua: str,
) -> tuple[str, str, dict[str, Any] | None]:
    """Return (status, id, manifest_item_or_none)."""
    eid = str(entry.get("id") or "").strip()
    if not eid:
        return "skip_missing_id", "", None

    rights = entry.get("rights")
    if not _has_explicit_cc0_receipt(rights):
        return "skip_not_cc0", eid, None

    rev = str(entry.get("publicationRevision") or entry.get("revisionId") or "")
    prev_rev = str(entry.get("previewRevision") or "")
    cdir = circuits_dir / eid
    meta_path = cdir / "meta.json"
    svg_path = cdir / "schematic.svg"
    sp_path = cdir / "source.sp"

    # Incremental skip if already synced at exact same revision
    if meta_path.is_file() and svg_path.is_file() and sp_path.is_file():
        try:
            old_meta = json.loads(meta_path.read_text(encoding="utf-8"))
            if old_meta.get("publicationRevision") == rev and old_meta.get("previewRevision") == prev_rev:
                return "kept", eid, {
                    "id": eid,
                    "name": str(entry.get("name") or eid),
                    "license": "CC0-1.0",
                    "split": _assign_split(eid),
                    "svg_path": f"circuits/{eid}/schematic.svg",
                    "netlist_path": f"circuits/{eid}/source.sp",
                    "publicationRevision": rev,
                    "componentCount": entry.get("componentCount"),
                }
        except Exception:
            pass

    try:
        svg_url = f"{base_url.rstrip('/')}/api/gallery/{eid}/preview.svg"
        if prev_rev:
            svg_url += f"?v={urllib.parse.quote(prev_rev)}&render=formula-label-v5"
        svg_text = _http_get_text(svg_url, ua=ua)

        sp_url = f"{base_url.rstrip('/')}/api/gallery/{eid}?summary=1&netlist=spice"
        summary_data = _http_get_json(sp_url, ua=ua)
        spice_raw = summary_data.get("netlist") or summary_data.get("spice") or summary_data.get("netlistText") or ""
        if isinstance(spice_raw, dict):
            spice_raw = spice_raw.get("text") or spice_raw.get("spice") or ""
        spice_text = str(spice_raw)

        if "<svg" not in svg_text or not spice_text.strip():
            return "skip_missing_assets", eid, None

        # Preserve full verbatim rights receipt + normalized top-level license marker for ingest compatibility
        rights_record = dict(rights) if isinstance(rights, dict) else {}
        rights_record.setdefault("license", "CC0-1.0")

        cdir.mkdir(parents=True, exist_ok=True)
        svg_path.write_text(svg_text, encoding="utf-8")
        sp_path.write_text(spice_text.rstrip() + "\n", encoding="utf-8")
        meta_obj = {
            "id": eid,
            "name": entry.get("name") or eid,
            "author": entry.get("author"),
            "tags": entry.get("tags") or [],
            "componentCount": entry.get("componentCount"),
            "verified": bool(entry.get("verified")),
            "netlistable": bool(entry.get("netlistable")),
            "simVerified": bool(entry.get("simVerified")),
            "publicationRevision": rev,
            "previewRevision": prev_rev,
            "svg": "schematic.svg",
            "netlist": "source.sp",
            "rights": rights_record,
        }
        meta_path.write_text(json.dumps(meta_obj, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        return "synced", eid, {
            "id": eid,
            "name": str(entry.get("name") or eid),
            "license": "CC0-1.0",
            "split": _assign_split(eid),
            "svg_path": f"circuits/{eid}/schematic.svg",
            "netlist_path": f"circuits/{eid}/source.sp",
            "publicationRevision": rev,
            "componentCount": entry.get("componentCount"),
        }
    except Exception as exc:
        return f"error:{type(exc).__name__}", eid, None


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Incremental CC0-1.0 golden schematic corpus sync.")
    parser.add_argument("--out", type=Path, default=Path("."), help="Target repository root directory.")
    parser.add_argument("--base-url", default=DEFAULT_BASE_URL, help="Gallery base URL.")
    parser.add_argument("--max", type=int, default=None, help="Optional cap on scanned gallery entries.")
    parser.add_argument("--concurrency", type=int, default=12, help="Parallel download workers (default: 12).")
    parser.add_argument("--user-agent", default=DEFAULT_UA, help="HTTP User-Agent header.")
    args = parser.parse_args(argv)

    out_root = args.out.resolve()
    circuits_dir = out_root / "circuits"
    circuits_dir.mkdir(parents=True, exist_ok=True)

    listed = _list_verified_netlistable(args.base_url, ua=args.user_agent, max_items=args.max)
    counts: dict[str, int] = {}
    accepted: list[dict[str, Any]] = []

    with ThreadPoolExecutor(max_workers=max(1, args.concurrency)) as pool:
        futs = [
            pool.submit(_sync_one_entry, e, base_url=args.base_url, circuits_dir=circuits_dir, ua=args.user_agent)
            for e in listed
        ]
        for fut in as_completed(futs):
            status, _eid, item = fut.result()
            counts[status] = counts.get(status, 0) + 1
            if item is not None:
                accepted.append(item)

    accepted.sort(key=lambda x: x["id"])
    cal_cnt = sum(1 for x in accepted if x["split"] == "calibration")
    held_cnt = len(accepted) - cal_cnt

    manifest = {
        "schema": "cktir-flow-golden-manifest-v1",
        "source_url": args.base_url,
        "updated_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "allowed_licenses": ["CC0-1.0"],
        "calibration_ratio": 0.70,
        "summary": {
            "scanned": len(listed),
            "accepted": len(accepted),
            "calibration": cal_cnt,
            "heldout": held_cnt,
            "status_counts": dict(sorted(counts.items())),
        },
        "entries": accepted,
    }
    (out_root / "manifest.json").write_text(
        json.dumps(manifest, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )
    print(
        f"Sync complete: scanned={len(listed)}, accepted_cc0={len(accepted)} "
        f"(calibration={cal_cnt}, heldout={held_cnt}), counts={dict(sorted(counts.items()))}"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
