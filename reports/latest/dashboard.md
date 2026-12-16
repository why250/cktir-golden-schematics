# cktir-flow Golden Calibration Dashboard (`HEALTHY`)

- **Timestamp (UTC)**: `2026-12-16T08:01:25Z`
- **cktir-flow**: `v0.18.3` | **Corpus SHA**: `5e6a6f0` | **Accepted CC0 Circuits**: `165` (`cal=115`, `heldout=49`)

## Split Summary

| Split | Pairs | Pairwise Accuracy | Inversion Rate | Mean Gap (`G - F`) |
| :--- | ---: | ---: | ---: | ---: |
| **Calibration (70%)** | 115 | 90.4% (—) | 22.6% (—) | +15.06 (—) |
| **Held-Out (30%)** | 49 | **91.8%** (—) | **16.3%** (—) | **+20.31** (—) |

## Trigger Status

- `corpus_growth`: `False` (delta `+0`)
- `inversion_alert`: `False` (threshold `> 20%`)
- `regression_alert`: `False` (acc drop `+0.0%`, gap worsen `+0.00`)

## Held-Out Mean Feature Deltas (`feat(F) - feat(G)`)

| Feature | Mean Delta |
| :--- | ---: |
| `area_utilization` | -0.1083 |
| `aspect_ratio` | +0.1889 |
| `local_stub_ratio` | +0.2472 |
| `symmetry_alignment` | -0.0125 |
| `terminal_departures` | -1.2449 |
| `text_clipping` | +0.0000 |
| `text_overlaps` | +0.0612 |
| `wire_bends_per_net` | +1.7068 |
| `wire_crossings_per_net` | +1.0274 |
| `wire_len_per_net` | +476.7371 |

## Top Held-Out Inversion Cases

| Circuit | Golden | Flow | Gap |
| :--- | ---: | ---: | ---: |
| `999hff22kk` | 33.4 | 87.8 | -54.43 |
