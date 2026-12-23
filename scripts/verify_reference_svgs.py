#!/usr/bin/env python3
"""Validate completeness and viewport quality of Tier-A cmos_pdk/*/reference.svg files.

Optionally renders a labeled 4x8 PNG contact sheet via cairosvg + Pillow for fast
human visual inspection of all 32 schematics.
"""
from __future__ import annotations

import argparse
import io
import json
import math
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path

MIN_SVG_BYTES = 4096
MIN_PATH_LINE_COUNT = 20
MIN_TEXT_COUNT = 2
MIN_SPAN_RATIO = 0.35

_NUM_RE = re.compile(r"-?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?")
_SVG_OPEN_RE = re.compile(r"<svg\b([^>]*)>", re.IGNORECASE)
_VIEWBOX_RE = re.compile(r'\bviewBox="([^"]+)"')
_PATH_D_RE = re.compile(r'<path\b[^>]*\bd="([^"]+)"')
_LINE_RE = re.compile(r"<line\b([^>]*)>")
_TEXT_TAG_RE = re.compile(r"<text\b([^>]*)>")
_TRANSLATE_RE = re.compile(r"translate\(\s*([^,\s)]+)[\s,]+([^)\s]+)\s*\)")
_ATTR_NUM_RE = {
    k: re.compile(rf'\b{k}="([^"]+)"') for k in ("x", "y", "x1", "y1", "x2", "y2")
}


@dataclass
class SvgCheckResult:
    circuit_id: str
    pdk: str
    svg_path: Path
    size_bytes: int = 0
    path_count: int = 0
    line_count: int = 0
    text_count: int = 0
    viewbox: tuple[float, float, float, float] | None = None
    span_ratio_x: float = 0.0
    span_ratio_y: float = 0.0
    errors: list[str] = field(default_factory=list)

    @property
    def ok(self) -> bool:
        return not self.errors


def _extract_attr_float(attrs: str, key: str) -> float | None:
    m = _ATTR_NUM_RE[key].search(attrs)
    if not m:
        return None
    nm = _NUM_RE.search(m.group(1))
    return float(nm.group(0)) if nm else None


def _parse_path_coords(d: str) -> tuple[list[float], list[float]]:
    """Extract vertex coordinates from an SVG path `d` attribute."""
    tokens = re.findall(r"[A-Za-z]|-?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?", d)
    xs: list[float] = []
    ys: list[float] = []
    cmd = ""
    cx, cy = 0.0, 0.0
    sx, sy = 0.0, 0.0
    i = 0

    def read_float() -> float:
        nonlocal i
        val = float(tokens[i])
        i += 1
        return val

    while i < len(tokens):
        tok = tokens[i]
        if tok.isalpha():
            cmd = tok
            i += 1
            if cmd in ("Z", "z"):
                cx, cy = sx, sy
            continue
        try:
            if cmd in ("M", "L", "T"):
                x, y = read_float(), read_float()
                cx, cy = x, y
                if cmd == "M":
                    sx, sy = cx, cy
                    cmd = "L"
                xs.append(cx)
                ys.append(cy)
            elif cmd in ("m", "l", "t"):
                dx, dy = read_float(), read_float()
                cx, cy = cx + dx, cy + dy
                if cmd == "m":
                    sx, sy = cx, cy
                    cmd = "l"
                xs.append(cx)
                ys.append(cy)
            elif cmd == "H":
                cx = read_float()
                xs.append(cx)
                ys.append(cy)
            elif cmd == "h":
                cx += read_float()
                xs.append(cx)
                ys.append(cy)
            elif cmd == "V":
                cy = read_float()
                xs.append(cx)
                ys.append(cy)
            elif cmd == "v":
                cy += read_float()
                xs.append(cx)
                ys.append(cy)
            elif cmd == "C":
                x1, y1, x2, y2, x, y = [read_float() for _ in range(6)]
                xs.extend([x1, x2, x])
                ys.extend([y1, y2, y])
                cx, cy = x, y
            elif cmd == "c":
                dx1, dy1, dx2, dy2, dx, dy = [read_float() for _ in range(6)]
                xs.extend([cx + dx1, cx + dx2, cx + dx])
                ys.extend([cy + dy1, cy + dy2, cy + dy])
                cx, cy = cx + dx, cy + dy
            elif cmd in ("S", "Q"):
                x1, y1, x, y = [read_float() for _ in range(4)]
                xs.extend([x1, x])
                ys.extend([y1, y])
                cx, cy = x, y
            elif cmd in ("s", "q"):
                dx1, dy1, dx, dy = [read_float() for _ in range(4)]
                xs.extend([cx + dx1, cx + dx])
                ys.extend([cy + dy1, cy + dy])
                cx, cy = cx + dx, cy + dy
            elif cmd == "A":
                _rx, _ry, _rot, _laf, _sf, x, y = [read_float() for _ in range(7)]
                cx, cy = x, y
                xs.append(cx)
                ys.append(cy)
            elif cmd == "a":
                _rx, _ry, _rot, _laf, _sf, dx, dy = [read_float() for _ in range(7)]
                cx, cy = cx + dx, cy + dy
                xs.append(cx)
                ys.append(cy)
            else:
                i += 1
        except (IndexError, ValueError):
            break
    return xs, ys


def check_svg(circuit_id: str, pdk: str, svg_path: Path, svg_renderer: str | None = None) -> SvgCheckResult:
    res = SvgCheckResult(circuit_id=circuit_id, pdk=pdk, svg_path=svg_path)
    if not svg_path.is_file():
        res.errors.append("missing reference.svg")
        return res

    res.size_bytes = svg_path.stat().st_size
    if res.size_bytes <= MIN_SVG_BYTES:
        res.errors.append(f"size {res.size_bytes}B <= {MIN_SVG_BYTES}B")

    txt = svg_path.read_text(encoding="utf-8", errors="ignore")
    res.path_count = len(re.findall(r"<path\b", txt))
    res.line_count = len(re.findall(r"<line\b", txt))
    res.text_count = len(re.findall(r"<text\b", txt))

    if (res.path_count + res.line_count) < MIN_PATH_LINE_COUNT:
        res.errors.append(f"paths+lines={res.path_count + res.line_count} < {MIN_PATH_LINE_COUNT}")
    if res.text_count < MIN_TEXT_COUNT:
        res.errors.append(f"texts={res.text_count} < {MIN_TEXT_COUNT}")

    m_svg = _SVG_OPEN_RE.search(txt)
    if not m_svg:
        res.errors.append("missing <svg> root element")
        return res

    m_vb = _VIEWBOX_RE.search(m_svg.group(1))
    if not m_vb:
        res.errors.append("missing viewBox attribute")
    else:
        vb_vals = [float(v) for v in _NUM_RE.findall(m_vb.group(1))]
        if len(vb_vals) == 4 and vb_vals[2] > 0 and vb_vals[3] > 0:
            res.viewbox = (vb_vals[0], vb_vals[1], vb_vals[2], vb_vals[3])
        else:
            res.errors.append(f"invalid viewBox='{m_vb.group(1)}'")

    xs: list[float] = []
    ys: list[float] = []
    for d in _PATH_D_RE.findall(txt):
        px, py = _parse_path_coords(d)
        xs.extend(px)
        ys.extend(py)
    for attrs in _LINE_RE.findall(txt):
        for kx, ky in (("x1", "y1"), ("x2", "y2")):
            vx = _extract_attr_float(attrs, kx)
            vy = _extract_attr_float(attrs, ky)
            if vx is not None and vy is not None:
                xs.append(vx)
                ys.append(vy)
    for attrs in _TEXT_TAG_RE.findall(txt):
        mt = _TRANSLATE_RE.search(attrs)
        if mt:
            try:
                xs.append(float(mt.group(1)))
                ys.append(float(mt.group(2)))
            except ValueError:
                pass
        else:
            vx = _extract_attr_float(attrs, "x")
            vy = _extract_attr_float(attrs, "y")
            if vx is not None and vy is not None:
                xs.append(vx)
                ys.append(vy)

    if res.viewbox is not None:
        _, _, vw, vh = res.viewbox
        if xs and ys:
            res.span_ratio_x = (max(xs) - min(xs)) / vw
            res.span_ratio_y = (max(ys) - min(ys)) / vh
        max_span = max(res.span_ratio_x, res.span_ratio_y)
        if max_span < MIN_SPAN_RATIO:
            res.errors.append(
                f"rendered span too small (x={res.span_ratio_x:.1%}, y={res.span_ratio_y:.1%} < {MIN_SPAN_RATIO:.0%})"
            )

    if svg_renderer is not None and svg_renderer != "xschem-native":
        res.errors.append(f"svg_renderer='{svg_renderer}' != 'xschem-native'")

    return res


def validate_corpus(
    repo_root: Path,
    only: set[str] | None = None,
    pdk: str = "",
) -> list[SvgCheckResult]:
    manifest_path = repo_root / "cmos_pdk_manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    results: list[SvgCheckResult] = []
    for entry in manifest.get("entries", []):
        cid = entry.get("circuit_id") or entry.get("id")
        entry_pdk = entry.get("pdk", "")
        if only and cid not in only:
            continue
        if pdk and entry_pdk.lower() != pdk.lower():
            continue
        svg_path = repo_root / entry.get("svg_path", f"cmos_pdk/{cid}/reference.svg")
        results.append(check_svg(cid, entry_pdk, svg_path, svg_renderer=entry.get("svg_renderer")))
    return results


def render_contact_sheet(results: list[SvgCheckResult], output_path: Path) -> bool:
    try:
        import cairosvg
        from PIL import Image, ImageDraw
    except ImportError as exc:
        print(
            f"[contact-sheet] Missing dependency ({exc}); install with: pip install cairosvg pillow",
            file=sys.stderr,
        )
        return False

    n = len(results)
    if n == 0:
        return False
    cols = 4 if n >= 4 else n
    rows = math.ceil(n / cols)
    cell_w, cell_h = 480, 340
    label_h = 28
    pad = 12

    sheet_w = cols * cell_w + (cols + 1) * pad
    sheet_h = rows * (cell_h + label_h) + (rows + 1) * pad
    sheet = Image.new("RGB", (sheet_w, sheet_h), (245, 247, 250))
    draw = ImageDraw.Draw(sheet)

    for idx, r in enumerate(results):
        row = idx // cols
        col = idx % cols
        x0 = pad + col * (cell_w + pad)
        y0 = pad + row * (cell_h + label_h + pad)
        border_color = (22, 163, 74) if r.ok else (220, 38, 38)
        draw.rectangle([x0 - 1, y0 - 1, x0 + cell_w + 1, y0 + cell_h + label_h + 1], outline=border_color, width=2)
        draw.rectangle([x0, y0, x0 + cell_w, y0 + cell_h], fill=(255, 255, 255))
        if r.svg_path.is_file():
            try:
                png_bytes = cairosvg.svg2png(
                    url=str(r.svg_path),
                    output_width=cell_w - 8,
                    output_height=cell_h - 8,
                    background_color="white",
                )
                tile = Image.open(io.BytesIO(png_bytes)).convert("RGB")
                tile.thumbnail((cell_w - 8, cell_h - 8))
                tx = x0 + (cell_w - tile.width) // 2
                ty = y0 + (cell_h - tile.height) // 2
                sheet.paste(tile, (tx, ty))
            except Exception as exc:
                draw.text((x0 + 10, y0 + 10), f"render error: {str(exc)[:40]}", fill=(220, 38, 38))
        status_tag = "OK" if r.ok else "FAIL"
        label = f"[{status_tag}] {r.circuit_id} ({r.pdk}) | p={r.path_count} l={r.line_count} t={r.text_count}"
        draw.rectangle([x0, y0 + cell_h, x0 + cell_w, y0 + cell_h + label_h], fill=(241, 245, 249))
        draw.text((x0 + 6, y0 + cell_h + 8), label, fill=(15, 23, 42))

    output_path.parent.mkdir(parents=True, exist_ok=True)
    sheet.save(output_path)
    print(f"[contact-sheet] Saved {output_path} ({sheet_w}x{sheet_h}, {n} circuits)")
    return True


def build_arg_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(description="Verify Tier-A cmos_pdk/*/reference.svg completeness and viewBox.")
    p.add_argument("--repo-root", default=".", help="Path to cktir-golden-schematics root")
    p.add_argument("--only", default="", help="Comma-separated list of circuit IDs")
    p.add_argument("--pdk", default="", help="Filter by PDK key")
    p.add_argument("--strict", action="store_true", help="Exit non-zero if any checked SVG fails")
    p.add_argument("--contact-sheet", default="", help="Optional output PNG path for a 4x8 visual contact sheet")
    return p


def main(argv: list[str] | None = None) -> int:
    args = build_arg_parser().parse_args(argv)
    repo_root = Path(args.repo_root).resolve()
    only_set = {s.strip() for s in args.only.split(",") if s.strip()} if args.only else None

    results = validate_corpus(repo_root, only=only_set, pdk=args.pdk)
    passed = sum(1 for r in results if r.ok)
    for r in results:
        tag = "PASS" if r.ok else "FAIL"
        vb_str = "viewBox=OK" if r.viewbox else "viewBox=None"
        span_str = f"span={r.span_ratio_x:.0%}x{r.span_ratio_y:.0%}" if r.viewbox else "span=n/a"
        detail = f" | {'; '.join(r.errors)}" if r.errors else ""
        print(
            f"  [{tag}] {r.circuit_id:32s} | {r.size_bytes:7d}B | "
            f"p={r.path_count:4d} l={r.line_count:3d} t={r.text_count:3d} | {vb_str:12s} | {span_str}{detail}"
        )

    print(f"\nSVG verification summary: {passed}/{len(results)} PASS")

    if args.contact_sheet:
        render_contact_sheet(results, Path(args.contact_sheet))

    if args.strict and passed != len(results):
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
