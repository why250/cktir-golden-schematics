"""Completeness and anti-clipping quality gate for all 32 Tier-A CMOS PDK reference SVGs."""
from __future__ import annotations

import json
import os
import sys
from pathlib import Path

import pytest

REPO_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO_ROOT / "scripts"))

import verify_reference_svgs as verifier


def _load_entries() -> list[dict]:
    manifest = json.loads((REPO_ROOT / "cmos_pdk_manifest.json").read_text(encoding="utf-8"))
    return manifest.get("entries", [])


ENTRIES = _load_entries()


def test_manifest_has_32_tier_a_entries() -> None:
    assert len(ENTRIES) == 32


@pytest.mark.parametrize("entry", ENTRIES, ids=lambda e: e.get("circuit_id") or e.get("id"))
def test_reference_svg_quality(entry: dict) -> None:
    if os.environ.get("ALLOW_UNCONVERTED_SVGS") == "1":
        pytest.skip("ALLOW_UNCONVERTED_SVGS=1 set during pre-export Wave 1")
    cid = entry.get("circuit_id") or entry.get("id")
    svg_path = REPO_ROOT / entry.get("svg_path", f"cmos_pdk/{cid}/reference.svg")
    res = verifier.check_svg(cid, entry.get("pdk", ""), svg_path, svg_renderer=entry.get("svg_renderer"))
    assert res.ok, f"{cid} failed SVG quality gate: {'; '.join(res.errors)}"
