# cktir-golden-schematics

Open, rights-verified golden analog/mixed-signal schematic corpus (paired `schematic.svg` + `source.sp` netlists) curated strictly from **CC0-1.0** ("Publish as Open Circuit") community submissions, used for continuous scorer calibration and automatic schematic rendering benchmarks in [`why250/cktir-flow`](https://github.com/why250/cktir-flow).

## Rights & Provenance Policy

- **Strict CC0-1.0 Gate**: Every circuit stored under `circuits/<id>/` has an explicit, verified **`CC0-1.0`** dedication receipt recorded in its `meta.json` (`rights`). Legacy entries lacking explicit rights receipts and third-party datasets with non-CC0 licenses are automatically excluded by `scripts/sync_cc0_gallery.py`.
- **No Extracted Symbol Catalogs**: Each entry stores only an individual circuit's rendered `schematic.svg`, extracted SPICE `source.sp`, and `meta.json` provenance record (covered by the upstream CC0-1.0 dedication and Design Exception v1 for individual designs). No reusable symbol library tables, AGPL application code, or proprietary PDK models are stored here.

## Repository Layout

```text
circuits/<id>/
  meta.json        # Original metadata, author/byline, revision, and verbatim rights receipt
  schematic.svg    # Verified golden schematic preview SVG
  source.sp        # Extracted SPICE netlist
manifest.json      # Deterministic 70% calibration / 30% heldout split index (SHA-256 of ID)
scripts/
  sync_cc0_gallery.py  # Incremental CC0-only sync script (Python 3 stdlib only)
.github/workflows/
  weekly-sync-and-calibrate.yml  # Weekly incremental sync + cktir-flow calibration workflow
```

## Usage

### Incremental Sync (CC0-1.0 Verified + Netlistable Only)
```bash
python3 scripts/sync_cc0_gallery.py --out .
```

### Calibrate `cktir-flow` Against This Corpus
```bash
# Calibration split (70%) — inspect blind spots & fit Bradley-Terry weights
python3 /path/to/cktir-flow/scripts/calibrate_scorer.py \
  --manifest manifest.json --split calibration --out /tmp/cal_report --fit-weights

# Held-out split (30%) — generalization verification
python3 /path/to/cktir-flow/scripts/calibrate_scorer.py \
  --manifest manifest.json --split heldout --out /tmp/heldout_report
```
