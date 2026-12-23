# Plan: Tiered CMOS PDK Golden Corpus (`cmos_pdk/` Tier-A + CC0 Tier-B Safety Net)

- **Repository**: `why250/cktir-golden-schematics`
- **Base Commit**: `main@01cae53` (verified `2026-12-23`, `open_prs=0`)
- **Companion Plan**: `why250/cktir-flow` -> `docs/plans/pr-triptych-visual-diff-and-vlm-critic-plan.md`
- **Problem Statement**:
  1. The current corpus (`manifest.json`, `165` CC0-1.0 entries synced by `scripts/sync_cc0_gallery.py`) is heavily skewed toward small community/textbook schematics from Analog Canvas. Using its aggregate aesthetic score to tune CMOS IC placement/routing weights causes domain mismatch on real PDK analog/RF blocks.
  2. Meanwhile, the existing 8 SG13G2 PLL reference circuits in `cktir-flow` are too small for a statistically reliable calibration vs. blind held-out split (5 cal / 3 heldout).

## 1. Two-Tier Corpus Architecture

| Tier | Directory & Manifest | License Policy | Role in Closed Loop | Split Strategy |
| :--- | :--- | :--- | :--- | :--- |
| **Tier-A (Primary CMOS PDK)** | `cmos_pdk/` + `cmos_pdk_manifest.json` | Permissive OSI (`Apache-2.0`, `MIT`, `BSD-3-Clause`, `CC0-1.0`) with per-circuit `LICENSE_RECEIPT.json` + pinned commit SHA | Primary target for PR Triptych Visual Diff, VLM Four-Axiom Critic, and CMOS aesthetic calibration | Deterministic `sha256(circuit_id)` **70% `calibration` (~22)** / **30% `heldout` (~10)** |
| **Tier-B (CC0 Safety Net)** | `circuits/` + `manifest.json` (existing 165 CC0-1.0 entries) | `CC0-1.0` explicit dedication receipt (unchanged) | **Hard-gate regression safety net only** (`overlaps == 0`, `opens == 0`, `shorts == 0`, `failed_compile == 0`); no longer steers CMOS IC aesthetic weights | Existing 70/30 split preserved for backward compatibility |

## 2. Live-Verified 32-Circuit Open-PDK Seed Catalog (`cmos_pdk_sources.json`)

Every entry below was verified against the live GitHub API on `2026-12-23` for exact `.sch` path existence and explicit permissive SPDX license (`29 Apache-2.0`, `3 MIT`; `12 IHP SG13G2`, `10 SKY130`, `10 GF180MCU`).

### 2.1 IHP SG13G2 (12 circuits)

| `circuit_id` | Topology Class | Upstream Repository | Verified `.sch` Path | SPDX License |
| :--- | :--- | :--- | :--- | :--- |
| `sg13g2_ota_5t` | 5T OTA | `iic-jku/analog-circuit-design` | `xschem/ota-5t.sch` | `Apache-2.0` |
| `sg13g2_ota_diff` | Differential OTA | `iic-jku/analog-circuit-design` | `xschem/ota-diff.sch` | `Apache-2.0` |
| `sg13g2_ota_improved` | Improved Cascode OTA | `iic-jku/analog-circuit-design` | `xschem/ota-improved.sch` | `Apache-2.0` |
| `sg13g2_bandgap_banba` | Banba Sub-1V Bandgap | `iic-jku/analog-circuit-design` | `xschem/bandgap_banba.sch` | `Apache-2.0` |
| `sg13g2_bandgap_simple` | Classic BJT Bandgap | `iic-jku/analog-circuit-design` | `xschem/bandgap_simple.sch` | `Apache-2.0` |
| `sg13g2_current_mirror_improved` | Improved Current Mirror | `iic-jku/analog-circuit-design` | `xschem/current_mirror_improved.sch` | `Apache-2.0` |
| `sg13g2_folded_ota` | Folded-Cascode OTA | `satouhfares/foldedOTA-sg13g2` | `v1_ideal_current_sources/schematic/foldedOTA.sch` | `MIT` |
| `sg13g2_bmr_bias` | Beta-Multiplier Bias | `satouhfares/foldedOTA-sg13g2` | `v2_bmr_bias/BMR12u5.sch` | `MIT` |
| `sg13g2_lc_vco` | 2.4 GHz LC-Tank VCO | `Manimohan05/SG13G2_2.4GHz_LC_VCO_FPLL` | `xschem/lc-vco/LC_VCO.sch` | `Apache-2.0` |
| `sg13g2_charge_pump` | PLL Charge Pump | `Manimohan05/SG13G2_2.4GHz_LC_VCO_FPLL` | `xschem/charge-pump/CHARGE_PUMP.sch` | `Apache-2.0` |
| `sg13g2_pfd` | Phase-Frequency Detector | `Manimohan05/SG13G2_2.4GHz_LC_VCO_FPLL` | `xschem/phase-freq-detector/PHASE_FREQ_DET.sch` | `Apache-2.0` |
| `sg13g2_fpll_top` | 2.4 GHz LC-VCO FPLL Top | `Manimohan05/SG13G2_2.4GHz_LC_VCO_FPLL` | `xschem/top-pll/LC_VCO_FPLL.sch` | `Apache-2.0` |

### 2.2 SkyWater SKY130 (10 circuits)

| `circuit_id` | Topology Class | Upstream Repository | Verified `.sch` Path | SPDX License |
| :--- | :--- | :--- | :--- | :--- |
| `sky130_opamp_ef` | Rail-to-Rail Op-Amp | `RTimothyEdwards/sky130_ef_ip__opamp` | `xschem/sky130_ef_ip__opamp.sch` | `Apache-2.0` |
| `sky130_ota_5t` | 5T OTA | `mole99/sky130_leo_ip__ota5t` | `xschem/sky130_leo_ip__ota5t.sch` | `Apache-2.0` |
| `sky130_bandgap_core` | Bandgap Reference Core | `johnkustin/bandgapReferenceCircuit` | `schematics/bandgapCore.sch` | `Apache-2.0` |
| `sky130_bandgap_amp` | Bandgap Error Amplifier | `johnkustin/bandgapReferenceCircuit` | `schematics/amplifier_with_bias_current.sch` | `Apache-2.0` |
| `sky130_ldo_1v8` | 1.8V LDO Regulator | `AlexMenu/sky130_am_ip__ldo_01v8` | `xschem/sky130_am_ip__ldo_01v8.sch` | `Apache-2.0` |
| `sky130_ldo_regulator` | LDO Regulator + Error Amp | `chennakeshavadasa/Low-dropout-Voltage-Regulator-LDO-using-SKY130PDK` | `Schematics/Regulator.sch` | `MIT` |
| `sky130_comparator_7t` | 7T Analog Comparator | `JasonDim/ttgf26c-duth-zerva-comparator-7t` | `sky130_original/xschem/comparator_7t_sb.sch` | `Apache-2.0` |
| `sky130_por` | Power-On Reset | `efabless/sky130_ef_ip__power_on_reset` | `xschem/sky130_ef_ip__power_on_reset.sch` | `Apache-2.0` |
| `sky130_rdac_8bit` | 8-Bit 3.3V R-String DAC | `RTimothyEdwards/sky130_ef_ip__rdac3v_8bit` | `xschem/sky130_ef_ip__rdac3v_8bit.sch` | `Apache-2.0` |
| `sky130_adc_12bit` | 12-Bit 3.3V SAR ADC | `chipfoundry/sky130_ef_ip__adc3v_12bit` | `xschem/sky130_ef_ip__adc3v_12bit.sch` | `Apache-2.0` |

### 2.3 GlobalFoundries GF180MCU (10 circuits)

| `circuit_id` | Topology Class | Upstream Repository | Verified `.sch` Path | SPDX License |
| :--- | :--- | :--- | :--- | :--- |
| `gf180_bandgap_ocd` | OCD Bandgap Reference | `RTimothyEdwards/gf180mcu_ocd_ip__biasgen` | `xschem/gf180mcu_ocd_ip__bandgap.sch` | `Apache-2.0` |
| `gf180_biasgen_ocd` | Bias Current Generator | `RTimothyEdwards/gf180mcu_ocd_ip__biasgen` | `xschem/gf180mcu_ocd_ip__biasgen.sch` | `Apache-2.0` |
| `gf180_folded_cascode_ab` | Folded-Cascode Class-AB Op-Amp | `RTimothyEdwards/gf180mcu_ocd_ip__biasgen` | `xschem/se_folded_cascode_np_ab.sch` | `Apache-2.0` |
| `gf180_classab_buffer` | Class-AB Output Buffer | `RTimothyEdwards/gf180mcu_ocd_ip__biasgen` | `xschem/gf180mcu_ocd_ip__classab_buffer.sch` | `Apache-2.0` |
| `gf180_level_shift_5v` | 3.3V-to-5V Level Shifter | `RTimothyEdwards/gf180mcu_ocd_ip__biasgen` | `xschem/level_shift_5v.sch` | `Apache-2.0` |
| `gf180_bandgap_core` | Precision Bandgap Core | `jonahsaunders/gf180mcu_jonah_saunders_ip__bandgap` | `Bandgap_Core.sch` | `Apache-2.0` |
| `gf180_comparator_7t` | 7T CMOS Comparator | `JasonDim/ttgf26c-duth-zerva-comparator-7t` | `xschem/comparator_7t.sch` | `Apache-2.0` |
| `gf180_por_top` | 3.3V Power-On Reset | `RTimothyEdwards/gf180mcu_ocd_ip__por` | `xschem/gf180mcu_ocd_ip__por.sch` | `Apache-2.0` |
| `gf180_por_schmitt` | 3.3V Schmitt Trigger Inverter | `RTimothyEdwards/gf180mcu_ocd_ip__por` | `xschem/por_3v3_schmitt_inv.sch` | `Apache-2.0` |
| `gf180_analog_switch` | Transmission-Gate Analog Switch | `RTimothyEdwards/gf180mcu_ocd_ip__analog_switches` | `xschem/analog_switch_small.sch` | `Apache-2.0` |

## 3. Parallel-First Wave DAG & Disjoint Write-Sets

```
Wave 1 (Parallel, Disjoint Write-Sets):
  ├── Track A1: cmos_pdk_sources.json + scripts/sync_cmos_pdk_corpus.py + tests/test_sync_cmos_pdk.py
  └── Track A2: docs/corpus-tiering.md + README.md (Tier-A vs Tier-B contract & attribution)

Wave 2 (Depends on A1):
  └── Track B1: .github/workflows/weekly-sync-and-calibrate.yml + initial cmos_pdk/ & cmos_pdk_manifest.json sync
```

| Track | Wave | Exclusive Write-Set | `+LOC` Quota | Verification Gate |
| :--- | :---: | :--- | :---: | :--- |
| **A1** | 1 | `cmos_pdk_sources.json`, `scripts/sync_cmos_pdk_corpus.py`, `tests/test_sync_cmos_pdk.py` | `<= +350` | `pytest tests/test_sync_cmos_pdk.py` + dry-run schema validation |
| **A2** | 1 | `docs/corpus-tiering.md`, `README.md` | `<= +150` | Markdown link & table integrity check |
| **B1** | 2 | `.github/workflows/weekly-sync-and-calibrate.yml`, `cmos_pdk/**`, `cmos_pdk_manifest.json` | workflow `<= +60` | Workflow YAML validation + `cmos_pdk_manifest.json` 70/30 split & license audit |

## 4. Per-Track Handoff Packets

### Track A1: `cmos_pdk_sources.json` & `scripts/sync_cmos_pdk_corpus.py`
- **Goal**: Implement a Python 3 stdlib-only sync tool (mirroring `scripts/sync_cc0_gallery.py`) that reads `cmos_pdk_sources.json` (all 32 verified circuits from Section 2), fetches each upstream `.sch` at a pinned commit SHA, verifies the upstream repo's SPDX license is in `{"Apache-2.0", "MIT", "BSD-3-Clause", "CC0-1.0"}`, writes `cmos_pdk/<circuit_id>/reference.sch` + `LICENSE_RECEIPT.json`, optionally invokes `xschem` (or `cktir-eda` converter when available) to emit `reference.svg` and `source.sp`, and writes `cmos_pdk_manifest.json` with deterministic `sha256(circuit_id)` 70/30 `calibration`/`heldout` split.
- **Must Not Touch**: `scripts/sync_cc0_gallery.py`, `manifest.json`, `circuits/**`, `.github/workflows/**`.
- **Acceptance Criteria**:
  - `cmos_pdk_manifest.json` schema includes `tier: "A"`, `pdk`, `topology`, `license`, `upstream_repo`, `upstream_commit`, `sch_path`, `svg_path`, `spice_path`, `split` (`calibration` | `heldout`).
  - Unit tests (`tests/test_sync_cmos_pdk.py`) mock HTTP responses to verify license rejection (non-permissive SPDX raises error), deterministic 70/30 split stability, and idempotent re-sync.

### Track A2: Corpus Tiering Contract (`docs/corpus-tiering.md` & `README.md`)
- **Goal**: Document the Tier-A (`cmos_pdk/`, CMOS IC optimization & VLM critique) vs. Tier-B (`circuits/`, 165 CC0 hard-gate safety net) separation, attribution rules for `Apache-2.0`/`MIT` upstreams, and how `cktir-flow` consumes both manifests.
- **Must Not Touch**: `scripts/**`, `tests/**`, `.github/workflows/**`.

### Track B1: Dual-Tier Weekly Workflow & Initial Corpus Ingestion
- **Goal**: Update `.github/workflows/weekly-sync-and-calibrate.yml` (currently lines 35–53 run only `sync_cc0_gallery.py` + `manifest.json`) to run two distinct jobs/steps:
  1. Tier-A calibration loop on `cmos_pdk_manifest.json` -> `reports/latest/cmos_pdk_dashboard.md`
  2. Tier-B hard-gate safety-net check on `manifest.json` -> verifies `0` overlaps/opens/shorts without steering CMOS weights.
- **Depends On**: Track A1 merged.
