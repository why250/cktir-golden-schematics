"""Unit tests for Tier-A CMOS PDK corpus catalog and sync script."""
from __future__ import annotations

import json
import sys
from pathlib import Path
from typing import Any

import pytest

REPO_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(REPO_ROOT / "scripts"))

import sync_cmos_pdk_corpus as sync_mod


def test_seed_catalog_has_32_verified_entries_and_valid_split() -> None:
    sources, ratio = sync_mod.load_sources(REPO_ROOT / "cmos_pdk_sources.json")
    assert len(sources) == 32
    assert ratio == pytest.approx(0.70)
    by_pdk: dict[str, int] = {}
    for s in sources:
        by_pdk[s["pdk"]] = by_pdk.get(s["pdk"], 0) + 1
        assert s["license"] in sync_mod.ALLOWED_LICENSES
    assert by_pdk == {"sg13g2": 12, "sky130": 10, "gf180mcu": 10}
    splits = [sync_mod.assign_split(s["circuit_id"], ratio) for s in sources]
    assert splits == [sync_mod.assign_split(s["circuit_id"], ratio) for s in sources]
    assert 18 <= splits.count("calibration") <= 26


def test_license_rejection_raises_error(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> None:
    for bad in ("GPL-3.0", "NOASSERTION", ""):
        with pytest.raises(sync_mod.LicenseError):
            sync_mod.validate_spdx_license(bad, repo="org/bad")
    with pytest.raises(sync_mod.LicenseError):
        sync_mod.validate_spdx_license("MIT", expected="Apache-2.0", repo="org/mismatch")

    cat = tmp_path / "sources.json"
    cat.write_text(json.dumps({
        "sources": [{"circuit_id": "bad_lic", "pdk": "sky130", "topology": "OTA", "upstream_repo": "org/repo", "sch_path": "x.sch", "license": "Apache-2.0"}]
    }), encoding="utf-8")
    monkeypatch.setattr(sync_mod, "_http_get_json", lambda _u, **_kw: {"license": {"spdx_id": "LGPL-3.0"}, "default_branch": "main"})
    with pytest.raises(sync_mod.LicenseError):
        sync_mod.sync_cmos_pdk_corpus(cat, tmp_path)


def test_sync_manifest_schema_and_idempotent_resync(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> None:
    cat = tmp_path / "sources.json"
    cat.write_text(json.dumps({
        "calibration_ratio": 0.70,
        "sources": [
            {"circuit_id": "sg13g2_ota_5t", "pdk": "sg13g2", "topology": "5T OTA", "upstream_repo": "org/a", "sch_path": "x/ota.sch", "license": "Apache-2.0"},
            {"circuit_id": "sky130_ldo_1v8", "pdk": "sky130", "topology": "LDO", "upstream_repo": "org/b", "sch_path": "x/ldo.sch", "license": "MIT"},
        ],
    }), encoding="utf-8")
    raw_fetches: list[str] = []

    def fake_json(url: str, **_kw: Any) -> Any:
        if url.endswith("/repos/org/a"):
            return {"license": {"spdx_id": "Apache-2.0"}, "default_branch": "main"}
        if url.endswith("/repos/org/b"):
            return {"license": {"spdx_id": "MIT"}, "default_branch": "main"}
        if "/commits/" in url:
            return {"sha": "abc123def456" if "org/a" in url else "999888777666"}
        raise AssertionError(f"Unexpected URL: {url}")

    monkeypatch.setattr(sync_mod, "_http_get_json", fake_json)
    monkeypatch.setattr(sync_mod, "_http_get_text", lambda url, **_kw: (raw_fetches.append(url), "v {xschem}\n")[1])

    m1 = sync_mod.sync_cmos_pdk_corpus(cat, tmp_path)
    assert m1["tier"] == "A" and m1["summary"]["total"] == 2 and m1["summary"]["status_counts"]["synced"] == 2
    assert len(raw_fetches) == 2

    req = {"tier", "pdk", "topology", "license", "upstream_repo", "upstream_commit", "sch_path", "svg_path", "spice_path", "split"}
    for entry in m1["entries"]:
        assert req.issubset(entry.keys()) and entry["tier"] == "A" and entry["split"] in {"calibration", "heldout"}
        receipt = json.loads((tmp_path / "cmos_pdk" / entry["circuit_id"] / "LICENSE_RECEIPT.json").read_text(encoding="utf-8"))
        assert receipt["upstream_commit"] == entry["upstream_commit"] and receipt["license"] == entry["license"]

    m2 = sync_mod.sync_cmos_pdk_corpus(cat, tmp_path)
    assert m2["summary"]["status_counts"]["kept"] == 2 and m2["summary"]["status_counts"]["synced"] == 0
    assert len(raw_fetches) == 2


def test_dry_run_cli_succeeds(tmp_path: Path) -> None:
    assert sync_mod.main(["--sources", str(REPO_ROOT / "cmos_pdk_sources.json"), "--out", str(tmp_path), "--dry-run"]) == 0
    assert not (tmp_path / "cmos_pdk_manifest.json").exists()
