# cktir-golden-schematics

Open, rights-verified two-tier golden analog/mixed-signal schematic corpus used for continuous scorer calibration, VLM Four-Axiom critique, PR visual diffing, and hard-gate regression checks in [`why250/cktir-flow`](https://github.com/why250/cktir-flow).

## Two-Tier Corpus Architecture

See [`docs/corpus-tiering.md`](docs/corpus-tiering.md) for the full contract, attribution rules, and `cktir-flow` integration commands.

- **Tier-A (`cmos_pdk/` + `cmos_pdk_manifest.json`)**: 32 open-PDK CMOS analog/RF circuits (12 IHP SG13G2, 10 SKY130, 10 GF180MCU) under permissive OSI licenses (`Apache-2.0`, `MIT`, `BSD-3-Clause`, `CC0-1.0`) with per-circuit `LICENSE_RECEIPT.json` and pinned commit SHAs. Drives CMOS aesthetic calibration, VLM critique, and PR Triptych Visual Diff (`70% calibration / 30% heldout`).
- **Tier-B (`circuits/` + `manifest.json`)**: 165 explicit **`CC0-1.0`** community schematics synced by `scripts/sync_cc0_gallery.py`. Acts strictly as a **hard-gate regression safety net** (`overlaps == 0`, `opens == 0`, `shorts == 0`, `failed_compile_count == 0`) without steering CMOS IC aesthetic weights.
- **External Netlist-Only Benchmark (`benchmarks/cfe-2608/`)**: Reference-only manifest (50 SKY130 transistor-level tasks from [`MiniMax-AI/Chip-First-Exam`](https://github.com/MiniMax-AI/Chip-First-Exam) Analog `2608`, pinned commit SHA) for `SPICE -> LLM/cktir -> Xschem -> ngspice` roundtrip evaluation. Upstream content is **`CC-BY-NC-4.0`** and is **never vendored** into this repo; fetch locally on demand into the gitignored `.cache/` via `scripts/fetch_cfe_2608.py`.

## Rights & Provenance Policy

- **Explicit License Gates**: Tier-A enforces an SPDX allowlist (`Apache-2.0`, `MIT`, `BSD-3-Clause`, `CC0-1.0`) with pinned commit receipts in `LICENSE_RECEIPT.json`; Tier-B enforces explicit `CC0-1.0` dedication receipts in `meta.json` (`rights`).
- **No Extracted Symbol Catalogs**: Each entry stores only individual circuit files and provenance receipts. No reusable symbol library tables, AGPL application code, or proprietary PDK models are stored here.

## Repository Layout

```text
cmos_pdk/<circuit_id>/
  reference.sch         # Pinned open-PDK Xschem schematic
  LICENSE_RECEIPT.json  # Upstream repo, pinned commit SHA, SPDX license & source URL
cmos_pdk_sources.json   # Verified 32-circuit open-PDK seed catalog (Tier-A)
cmos_pdk_manifest.json  # Tier-A deterministic 70% calibration / 30% heldout index
circuits/<id>/
  meta.json             # Original metadata, author/byline, revision, and verbatim CC0 receipt
  schematic.svg         # Verified golden schematic preview SVG
  source.sp             # Extracted SPICE netlist
manifest.json           # Tier-B CC0 safety-net deterministic 70/30 split index
docs/
  corpus-tiering.md     # Tier-A vs Tier-B contract, attribution & cktir-flow usage
benchmarks/cfe-2608/
  manifest.json            # Pinned 50-task SKY130 netlist-only benchmark index (reference-only, CC-BY-NC-4.0)
  README.md                # License/canary boundary & on-demand fetch instructions
scripts/
  sync_cmos_pdk_corpus.py  # Tier-A open-PDK sync script (Python 3 stdlib only)
  sync_cc0_gallery.py      # Tier-B incremental CC0-only sync script (Python 3 stdlib only)
  fetch_cfe_2608.py        # On-demand fetcher for external CFE Analog 2608 netlists (gitignored .cache/)
.github/workflows/
  weekly-sync-and-calibrate.yml  # Weekly sync + cktir-flow calibration workflow
```

## Usage

### Sync Tier-A (CMOS PDK) & Tier-B (CC0 Safety Net)
```bash
# Tier-A dry-run validation / live sync
python3 scripts/sync_cmos_pdk_corpus.py --sources cmos_pdk_sources.json --out . --dry-run
python3 scripts/sync_cmos_pdk_corpus.py --sources cmos_pdk_sources.json --out .

# Tier-B incremental CC0-1.0 sync
python3 scripts/sync_cc0_gallery.py --out .

# External netlist-only benchmark (CFE Analog 2608, reference-only CC-BY-NC-4.0, gitignored .cache/)
python3 scripts/fetch_cfe_2608.py --dry-run
python3 scripts/fetch_cfe_2608.py --tasks 44 --include-instruction --include-reference
```

### Calibrate & Gate `cktir-flow` Against Both Tiers
```bash
# Tier-A calibration split (70%) — inspect blind spots & fit Bradley-Terry weights
python3 /path/to/cktir-flow/scripts/calibrate_scorer.py \
  --manifest cmos_pdk_manifest.json --split calibration --out /tmp/cal_report --fit-weights

# Dual-tier blind held-out gate (Tier-A aesthetic + Tier-B 0/0/0 hard-gate safety net)
python3 /path/to/cktir-flow/scripts/run_autonomous_gate.py \
  --tier-a-manifest cmos_pdk_manifest.json --tier-b-manifest manifest.json \
  --base-report /tmp/base_tier_a.json --head-out /tmp/head_out --verdict-json /tmp/verdict.json
```
