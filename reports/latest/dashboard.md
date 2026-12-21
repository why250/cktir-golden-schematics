# cktir-flow Golden Calibration Dashboard (`ALERT`)

- **Timestamp (UTC)**: `2026-12-21T14:33:19Z`
- **cktir-flow**: `v0.25.0` | **Corpus SHA**: `bda9585` | **Accepted CC0 Circuits**: `165` (`cal=115`, `heldout=49`)

## Split Summary

| Split | Pairs | Pairwise Accuracy | Inversion Rate | Mean Gap (`G - F`) |
| :--- | ---: | ---: | ---: | ---: |
| **Calibration (70%)** | 115 | 88.7% (-1.7%) | 27.0% (+4.4%) | +13.92 (-1.14) |
| **Held-Out (30%)** | 49 | **93.9%** (+2.0%) | **20.4%** (+4.1%) | **+16.89** (-3.42) |

## Trigger Status

- `corpus_growth`: `False` (delta `+0`)
- `inversion_alert`: `True` (threshold `> 20%`)
- `regression_alert`: `True` (acc drop `-2.0%`, gap worsen `+3.42`)

## Held-Out Mean Feature Deltas (`feat(F) - feat(G)`)

| Feature | Mean Delta |
| :--- | ---: |
| `area_utilization` | -0.0866 |
| `aspect_ratio` | +0.1054 |
| `local_stub_ratio` | +0.2831 |
| `symmetry_alignment` | -0.0300 |
| `terminal_departures` | -1.2449 |
| `text_clipping` | +0.0000 |
| `text_overlaps` | +0.0816 |
| `wire_bends_per_net` | +1.3830 |
| `wire_crossings_per_net` | +0.8644 |
| `wire_len_per_net` | +376.2490 |
