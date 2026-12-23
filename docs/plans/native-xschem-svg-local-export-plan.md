# Plan: Complete, Uncropped Native Xschem SVG Export (Local + CI) for All 32 Tier-A CMOS PDK Circuits

## 1. Code-Grounded Baseline

- **Repository**: `why250/cktir-golden-schematics` @ `main` (`50ed885`)
- **Corpus Inventory**: `32` Tier-A CMOS PDK circuits (`12` IHP SG13G2, `10` SKY130, `10` GF180MCU)
  - `reference.sch`: `32 / 32` present
  - `source.sp`: `32 / 32` present (native Xschem SPICE netlists complete)
  - `reference.svg`: `32 / 32` present on disk, **but `32 / 32` are defective**:
    - **30 / 32** are blank `3,096 B` canvases (`0 <path>`, `0 <line>`, `0 <text>`, `width="1000" height="700"`, `viewBox=None`).
    - **2 / 32** (`gf180_bandgap_core` at `27,308 B`, `218 <path>`; `gf180_biasgen_ocd` at `11,277 B`, `76 <path>`) contain genuine native Xschem symbols/wires **but are severely cropped** to a fixed `1000x700` default viewport (`viewBox=None`), slicing off outer sub-blocks (e.g. `gf180_bandgap_core` spans `x=[-1110, 2380], y=[-610, 1780]`, so left/right/bottom transistors and the Folded Cascode Bias Network are cut off).
- **Test Baseline**: `pytest -q tests` -> `8 passed` (`tests/test_cfe_2608.py`, `tests/test_sync_cmos_pdk.py`).

## 2. Exact Root-Cause Evidence (`file:symbol`)

| # | Gap / Failure Mode | Code Evidence (`file:symbol`) | Verified Impact |
|---|---|---|---|
| G1 | Invalid Tcl export command `xschem svg_draw` | `scripts/export_native_xschem.py:main` (line 116) | Run #4 (`51341792058`) exited `rc=0` with `native_svg=0/32` because Xschem's real Tcl command is `xschem print svg <file> [<W> <H>] [<x1> <y1> <x2> <y2>]`, not `xschem svg_draw`. |
| G2 | Unfitted default `1000x700` viewport causes 30 blank + 2 cropped SVGs | `scripts/export_native_xschem.py:main` (lines 114–120) | Plain headless `xschem -q -x --svg --plotfile` (Run #3) renders only the default viewport around `(0,0)` without `xschem zoom_full center` or explicit world bbox, clipping `gf180_bandgap_core` (`x=[-1110, 2380], y=[-610, 1780]`) and missing 30 circuits entirely. |
| G3 | Missing `viewBox` normalization & anti-clipping quality gate | `scripts/export_native_xschem.py:main` (lines 124–127) | Only checks `"<path" in svg_txt`; no check for `viewBox`, minimum element count (`>= 20`), file size (`> 4096 B`), or aspect-ratio alignment with `reference.sch`, allowing blank/cropped SVGs to be committed and marked `xschem-native`. |
| G4 | No one-command local execution wrapper + visual contact sheet | `.github/workflows/export-native-xschem.yml` (CI-only) | Re-running in GitHub Actions requires a ~4 min `iic-osic-tools` pull every time; there is no local Docker/native wrapper script or 32-circuit contact sheet generator for fast 1-pass local conversion and visual signoff. |

## 3. Parallel-First Wave DAG & Execution Matrix

> Tracks **A** and **B** have completely disjoint write-sets and can be implemented in parallel (or in one local session), followed by **Wave 2 (Track C)** which runs the local conversion once and commits all 32 verified native SVGs.

| Wave | Track / Branch | Dependencies | Parallel? | Allowed Write-Set | Forbidden Files | Est. `+LOC` | Risk |
|---|---|---|---|---|---|---|---|
| Wave 1 | **Track A** `feat/native-xschem-print-svg-exporter` | None | Yes (with B) | `scripts/export_native_xschem.py`, `scripts/run_local_xschem_export.sh`, `.github/workflows/export-native-xschem.yml` | `cmos_pdk/**`, `tests/**`, `scripts/verify_reference_svgs.py` | ~180 | Medium (Xschem `-x` vs `xvfb-run` viewport behavior) |
| Wave 1 | **Track B** `feat/svg-completeness-gate` | None | Yes (with A) | `scripts/verify_reference_svgs.py`, `tests/test_reference_svg_quality.py` | `scripts/export_native_xschem.py`, `cmos_pdk/**` | ~160 | Low |
| Wave 2 | **Track C** `feat/refresh-32-native-svgs` | Track A + Track B | Serial join | `cmos_pdk/*/reference.svg`, `cmos_pdk_manifest.json` | `scripts/**`, `tests/**` | Data-only (32 SVGs) | Low (gated by Track B `--strict`) |

## 4. Explicit Interface & Behavior Contracts

### 4.1 `scripts/export_native_xschem.py` (Track A)

- **Schematic Bounding Box Helper**:
  ```python
  def parse_sch_bbox(sch_path: Path, pad_ratio: float = 0.08, min_pad: float = 120.0) -> tuple[float, float, float, float]:
      """Return (x1, y1, x2, y2) covering all C/N/L/B/T coordinates in reference.sch with margin."""
  ```
- **Canvas Sizing**:
  - Given `dx = max(x2 - x1, 400.0)` and `dy = max(y2 - y1, 300.0)`, set `long_edge = 2000`, compute `width, height` preserving `dx / dy` aspect ratio (clamped to `[800, 2400]` on each axis).
- **Primary Export Command (Headless `-x` with `xschem print svg`)**:
  ```tcl
  xschem zoom_full center; xschem print svg {<svg_tmp>} <W> <H>; exit
  ```
  Invoked via:
  ```bash
  xschem -q -x --rcfile <pdk_xschemrc> \
    --tcl "append XSCHEM_LIBRARY_PATH :<extra_paths>; set dark_colorscheme 0" \
    --command "xschem zoom_full center; xschem print svg {<svg_tmp>} <W> <H>; exit" \
    <sch_to_render>
  ```
- **Automatic Fallback Chain (per circuit)**:
  1. Primary: `xschem -q -x ... --command "xschem zoom_full center; xschem print svg {<svg_tmp>} <W> <H>; exit" <sch>`
  2. Fallback 1 (explicit world bbox if primary produces `< 10` `<path>`/`<line>` elements or clips):
     `xschem -q -x ... --command "xschem print svg {<svg_tmp>} <W> <H> <x1> <y1> <x2> <y2>; exit" <sch>`
  3. Fallback 2 (if `xvfb-run` is available in container/host):
     `xvfb-run -a -s "-screen 0 <W>x<H>x24" xschem -q --rcfile <rc> --tcl "..." --command "xschem zoom_full center; xschem print svg {<svg_tmp>} <W> <H>; exit" <sch>`
- **SVG Post-Processing (`normalize_xschem_svg`)**:
  - Ensure root `<svg>` has explicit `viewBox="0 0 <W> <H>"` matching `width`/`height` so GitHub's previewer and `cairosvg` scale the entire schematic cleanly without clipping.
  - Ensure a crisp white `#ffffff` background `<rect>` (or verified `dark_colorscheme 0` light canvas).
  - Reject any output with `size <= 4096` or `(<path> + <line>) < 10` (never overwrite a valid file with a blank canvas).
- **CLI Flags**:
  - `python3 scripts/export_native_xschem.py <repo_root> [--only <cid1,cid2>] [--pdk <sky130|gf180mcu|sg13g2>] [--strict]`
  - With `--strict`, exit non-zero unless `native_svg == total_selected` (32/32 on full run).

### 4.2 `scripts/run_local_xschem_export.sh` (Track A)

- One-command local entrypoint supporting both **Docker** (recommended on macOS/Linux, zero PDK install required) and **native local `xschem`**:
  ```bash
  ./scripts/run_local_xschem_export.sh [--native] [--only gf180_bandgap_core]
  ```
- Default Docker mode:
  - Runs `docker run --rm --platform linux/amd64 -v "$PWD:/work" -w /work hpretl/iic-osic-tools:latest --skip bash -lc "python3 /work/scripts/export_native_xschem.py /work --strict"`.
  - Automatically handles UID/permissions and prints a clear summary + runs `scripts/verify_reference_svgs.py` at the end.

### 4.3 `scripts/verify_reference_svgs.py` & `tests/test_reference_svg_quality.py` (Track B)

- **CLI**:
  ```bash
  python3 scripts/verify_reference_svgs.py [--repo-root .] [--strict] [--contact-sheet /tmp/cmos_pdk_contact_sheet.png]
  ```
- **Per-Circuit Hard Checks**:
  1. `reference.svg` exists and file size `> 4096` bytes.
  2. `<path>` + `<line>` count `>= 20` (and `<text>` count `>= 2`).
  3. Root `<svg>` has explicit `viewBox` attribute.
  4. Rendered coordinate span (parsed from `<path d="...">` / `<line>` / `<text x= y=>`) occupies `>= 35%` of `viewBox` width or height and is not degenerate/empty.
  5. `cmos_pdk_manifest.json` marks `svg_renderer == "xschem-native"` for all 32 entries.
- **Contact Sheet Mode** (`--contact-sheet`):
  - Renders all 32 `reference.svg` files via `cairosvg` (if installed, else prints install hint) into a labeled `4x8` PNG grid so the developer can visually inspect all 32 schematics in one image.
- **Pytest Gate (`tests/test_reference_svg_quality.py`)**:
  - Runs the structural SVG validator on all 32 `cmos_pdk/*/reference.svg` files (skipping only if `ALLOW_UNCONVERTED_SVGS=1` is explicitly set during Wave 1 before Wave 2 commits the refreshed SVGs, then enabled unconditionally in Wave 2).

## 5. Non-Goals & Compatibility Guardrails

- **Do NOT modify** any `cmos_pdk/*/reference.sch` or `cmos_pdk/*/source.sp` files (`32/32` SPICE netlists are already verified).
- **Do NOT break** `cmos_pdk_manifest.json` schema consumed by `why250/cktir-flow`'s `PR Triptych Visual Diff` workflow (`circuit_id`, `pdk`, `svg_path`, `svg_renderer`, `spice_path`).
- **Do NOT commit** large temporary contact-sheet PNGs or `/tmp/upstream_repos` clones into the repository.
- **Keep existing tests green**: `tests/test_cfe_2608.py` and `tests/test_sync_cmos_pdk.py` (`8 passed`) must remain untouched and passing.

## 6. Risk & Mitigation

| Track | Primary Risk | Mitigation |
|---|---|---|
| Track A | `xschem -q -x` ignores `zoom_full` on some Xschem builds without an X display | Built-in 3-stage fallback: (1) `zoom_full center; print svg W H`, (2) explicit world bbox `print svg W H x1 y1 x2 y2`, (3) `xvfb-run` without `-x`. |
| Track A | Local macOS Apple Silicon (`arm64`) running `hpretl/iic-osic-tools:latest` (`amd64`) under Rosetta/QEMU | Pin `--platform linux/amd64` in `run_local_xschem_export.sh` and support `--only <cid>` for fast single-circuit smoke testing (`gf180_bandgap_core`) before running all 32. |
| Track A | Missing upstream local `.sym` subcircuit symbols when offline | Clone upstream repos once into a persistent cache dir (`/tmp/cktir_upstream_repos`) with clear warning if any symbol fails to resolve. |
| Track B | False-positive bbox check on small 4-device circuits (`gf180_classab_buffer`) | Set conservative thresholds (`size > 4096 B`, `paths+lines >= 20`, `texts >= 2`, span `>= 35%` of viewBox) calibrated against all 32 `reference.sch` sizes. |

## 7. Copy-Pasteable Local Execution & Verification Commands

```bash
# 1. Smoke-test on gf180_bandgap_core first (fast, ~15s after image pull)
./scripts/run_local_xschem_export.sh --only gf180_bandgap_core
python3 scripts/verify_reference_svgs.py --only gf180_bandgap_core --strict

# 2. Convert ALL 32 Tier-A CMOS PDK schematics in one pass
./scripts/run_local_xschem_export.sh

# 3. Verify all 32 SVGs strictly + generate 4x8 visual contact sheet
python3 scripts/verify_reference_svgs.py --strict --contact-sheet /tmp/cmos_pdk_contact_sheet.png

# 4. Run full repository test suite
pytest -q tests
```

## 8. Per-Track Handoff Packets

### Track A Handoff (`feat/native-xschem-print-svg-exporter`)
- **Goal**: Replace broken `xschem svg_draw` with `xschem zoom_full center; xschem print svg <out> <W> <H>` (+ bbox & `xvfb-run` fallbacks), add `viewBox` normalization, and add `scripts/run_local_xschem_export.sh`.
- **Files**: `scripts/export_native_xschem.py`, `scripts/run_local_xschem_export.sh`, `.github/workflows/export-native-xschem.yml`.
- **Done When**: `./scripts/run_local_xschem_export.sh --only gf180_bandgap_core` outputs an uncropped `gf180_bandgap_core/reference.svg` showing the full Beta Multiplier + Folded Cascode Bias Network with explicit `viewBox`.

### Track B Handoff (`feat/svg-completeness-gate`)
- **Goal**: Add `scripts/verify_reference_svgs.py` (with `--strict`, `--only`, and `--contact-sheet`) and `tests/test_reference_svg_quality.py`.
- **Files**: `scripts/verify_reference_svgs.py`, `tests/test_reference_svg_quality.py`.
- **Done When**: Running `python3 scripts/verify_reference_svgs.py` on `main@50ed885` accurately flags all 30 blank SVGs and 2 cropped (`viewBox=None`) SVGs, and `pytest -q tests` passes.

### Track C Handoff (`feat/refresh-32-native-svgs`)
- **Goal**: Execute `./scripts/run_local_xschem_export.sh` locally once, visually confirm `/tmp/cmos_pdk_contact_sheet.png`, and commit all 32 refreshed `cmos_pdk/*/reference.svg` + `cmos_pdk_manifest.json`.
- **Files**: `cmos_pdk/*/reference.svg`, `cmos_pdk_manifest.json`.
- **Done When**: `python3 scripts/verify_reference_svgs.py --strict` reports `32/32 PASS` and `pytest -q tests` passes with zero skips.

## 9. Quantitative Definition of Done (Before vs. Target)

| Metric | Baseline (`50ed885`) | Target (Post Wave 2) |
|---|---|---|
| Non-blank native Xschem SVGs (`>4KB`, `>=20` paths) | `2 / 32` | **`32 / 32`** |
| Uncropped SVGs with explicit `viewBox` | `0 / 32` | **`32 / 32`** |
| `gf180_bandgap_core/reference.svg` full-circuit render | Cropped (`1000x700`, `218` paths) | **Full uncropped schematic (`viewBox` present)** |
| `source.sp` native SPICE netlists | `32 / 32` | **`32 / 32`** (unchanged) |
| Automated SVG quality gate in `pytest` | `0` tests | **`32` circuit assertions passing** |
| Local one-command reproducible export | None | **`./scripts/run_local_xschem_export.sh`** |
