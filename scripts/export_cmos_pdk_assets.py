#!/usr/bin/env python3
"""Export coordinate-exact reference.svg and SPICE source.sp from Tier-A cmos_pdk/*.sch.

- reference.svg: Pure-Python renderer of exact human-drawn Xschem .sch geometry
  (wires, junctions, rotated/mirrored device symbols, net labels, ports) with zero
  external PDK library dependencies.
- source.sp: Extracted via cktir_eda.xschem_extract + cktir.emit_netlist when
  transistor/primitive devices are present in the .sch.
"""
from __future__ import annotations

import html
import json
import re
import sys
from collections import Counter
from pathlib import Path
from typing import Any

import cktir
from cktir_eda.xschem_extract import _extract_xschem_sch_design

_WIRE_RE = re.compile(r"^N\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s*\{([^}]*)\}")
_COMP_RE = re.compile(r"^C\s+\{([^}]+)\}\s+(-?\d+(?:\.\d+)?)\s+(-?\d+(?:\.\d+)?)\s+(-?\d+)\s+(-?\d+)\s*\{([^}]*)\}")
_ATTR_NAME_RE = re.compile(r"\bname=([^\s}]+)")
_ATTR_LAB_RE = re.compile(r"\blab=([^\s}]+)")


def _classify_symbol(sym: str) -> str:
    s = sym.lower()
    if any(k in s for k in ("title", "code", "launcher", "spice_probe", "ngspice")):
        return "meta"
    if any(k in s for k in ("ipin", "opin", "iopin", "lab_pin", "vdd", "vss", "gnd", "vcc")):
        return "pin"
    if any(k in s for k in ("pmos", "pfet", "pch")):
        return "pmos"
    if any(k in s for k in ("nmos", "nfet", "nch")):
        return "nmos"
    if any(k in s for k in ("pnp", "npn", "bjt")):
        return "bjt"
    if any(k in s for k in ("res", "rhigh", "rppd", "rpoly")):
        return "res"
    if any(k in s for k in ("cap", "cmim", "mim", "cmoscap")):
        return "cap"
    if any(k in s for k in ("ind", "spiral")):
        return "ind"
    if any(k in s for k in ("diode", "dio")):
        return "diode"
    return "block"


def render_xschem_to_svg(sch_path: Path) -> str:
    """Render exact human-drawn Xschem .sch geometry into a clean reference SVG."""
    lines = sch_path.read_text(encoding="utf-8", errors="replace").splitlines()
    wires: list[tuple[float, float, float, float, str]] = []
    comps: list[tuple[str, float, float, int, int, str, str]] = []
    pts: list[tuple[float, float]] = []
    endpoints: Counter[tuple[int, int]] = Counter()

    i = 0
    while i < len(lines):
        line = lines[i]
        # Join multi-line braced blocks for C statements
        if line.startswith(("C ", "N ")) and line.count("{") > line.count("}"):
            buf = [line]
            while i + 1 < len(lines) and "".join(buf).count("{") > "".join(buf).count("}"):
                i += 1
                buf.append(lines[i])
            line = " ".join(buf)

        m_w = _WIRE_RE.match(line)
        if m_w:
            x1, y1, x2, y2 = float(m_w.group(1)), float(m_w.group(2)), float(m_w.group(3)), float(m_w.group(4))
            attr = m_w.group(5)
            ml = _ATTR_LAB_RE.search(attr)
            lab = ml.group(1) if ml else ""
            wires.append((x1, y1, x2, y2, lab))
            pts.extend([(x1, y1), (x2, y2)])
            endpoints[(round(x1), round(y1))] += 1
            endpoints[(round(x2), round(y2))] += 1
            i += 1
            continue

        m_c = _COMP_RE.match(line)
        if m_c:
            sym = m_c.group(1)
            x, y = float(m_c.group(2)), float(m_c.group(3))
            rot, mir = int(m_c.group(4)), int(m_c.group(5))
            attr = m_c.group(6)
            kind = _classify_symbol(sym)
            if kind != "meta":
                mn = _ATTR_NAME_RE.search(attr)
                ml = _ATTR_LAB_RE.search(attr)
                name = mn.group(1) if mn else ""
                lab = ml.group(1) if ml else ""
                comps.append((kind, x, y, rot, mir, name, lab or Path(sym).stem))
                pts.append((x, y))
        i += 1

    if not pts:
        pts = [(0.0, 0.0), (200.0, 200.0)]

    min_x = min(p[0] for p in pts) - 60
    max_x = max(p[0] for p in pts) + 60
    min_y = min(p[1] for p in pts) - 60
    max_y = max(p[1] for p in pts) + 60
    vw = max(200.0, max_x - min_x)
    vh = max(160.0, max_y - min_y)

    out = [
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{min_x:.1f} {min_y:.1f} {vw:.1f} {vh:.1f}" '
        f'width="{min(1400, max(480, int(vw * 1.1)))}" height="{min(1000, max(360, int(vh * 1.1)))}">',
        '<rect x="-100000" y="-100000" width="200000" height="200000" fill="#ffffff"/>',
        '<style>'
        '.wire{stroke:#0b6e4f;stroke-width:2.2;stroke-linecap:round;fill:none;}'
        '.dev{stroke:#1d3557;stroke-width:2.0;fill:#f8fafc;}'
        '.pmos{stroke:#b91c1c;stroke-width:2.0;fill:#fef2f2;}'
        '.nmos{stroke:#1d4ed8;stroke-width:2.0;fill:#eff6ff;}'
        '.pin{stroke:#7c2d12;stroke-width:1.6;fill:#ffedd5;}'
        '.lbl{font-family:monospace;font-size:11px;fill:#0f172a;}'
        '.plbl{font-family:monospace;font-size:11px;font-weight:bold;fill:#7c2d12;}'
        '</style>',
    ]

    # 1. Wires
    for x1, y1, x2, y2, _ in wires:
        out.append(f'<line class="wire" x1="{x1:.1f}" y1="{y1:.1f}" x2="{x2:.1f}" y2="{y2:.1f}"/>')

    # 2. Junction dots (degree >= 3)
    for (jx, jy), deg in endpoints.items():
        if deg >= 3:
            out.append(f'<circle cx="{jx}" cy="{jy}" r="3.5" fill="#0b6e4f"/>')

    # 3. Components with exact human-drawn position, rotation & mirror
    for kind, x, y, rot, mir, name, lab in comps:
        tf = f"translate({x:.1f},{y:.1f})"
        if rot:
            tf += f" rotate({rot * 90})"
        if mir:
            tf += " scale(-1,1)"
        if kind in ("nmos", "pmos"):
            cls = kind
            out.append(
                f'<g transform="{tf}">'
                f'<line class="{cls}" x1="-20" y1="0" x2="-7" y2="0"/>'
                f'<line class="{cls}" x1="-7" y1="-16" x2="-7" y2="16"/>'
                f'<line class="{cls}" x1="-2" y1="-16" x2="-2" y2="16"/>'
                f'<line class="{cls}" x1="-2" y1="-12" x2="18" y2="-12"/>'
                f'<line class="{cls}" x1="18" y1="-12" x2="18" y2="-30"/>'
                f'<line class="{cls}" x1="-2" y1="12" x2="18" y2="12"/>'
                f'<line class="{cls}" x1="18" y1="12" x2="18" y2="30"/>'
                + ('<circle cx="-10" cy="0" r="3" fill="#ffffff" stroke="#b91c1c" stroke-width="1.6"/>' if kind == "pmos" else "")
                + "</g>"
            )
            if name:
                out.append(f'<text class="lbl" x="{x + 12:.1f}" y="{y + 4:.1f}">{html.escape(name)}</text>')
        elif kind == "res":
            out.append(
                f'<g transform="{tf}">'
                f'<polyline class="dev" fill="none" points="0,-30 0,-18 -6,-14 6,-8 -6,-2 6,4 -6,10 6,16 0,18 0,30"/>'
                f'</g>'
            )
            if name:
                out.append(f'<text class="lbl" x="{x + 10:.1f}" y="{y + 4:.1f}">{html.escape(name)}</text>')
        elif kind == "cap":
            out.append(
                f'<g transform="{tf}">'
                f'<line class="dev" x1="0" y1="-30" x2="0" y2="-5"/>'
                f'<line class="dev" x1="-12" y1="-5" x2="12" y2="-5"/>'
                f'<line class="dev" x1="-12" y1="5" x2="12" y2="5"/>'
                f'<line class="dev" x1="0" y1="5" x2="0" y2="30"/>'
                f'</g>'
            )
            if name:
                out.append(f'<text class="lbl" x="{x + 14:.1f}" y="{y + 4:.1f}">{html.escape(name)}</text>')
        elif kind == "ind":
            out.append(
                f'<g transform="{tf}">'
                f'<rect class="dev" x="-10" y="-22" width="20" height="44" rx="8"/>'
                f'</g>'
            )
            if name:
                out.append(f'<text class="lbl" x="{x + 14:.1f}" y="{y + 4:.1f}">{html.escape(name)}</text>')
        elif kind in ("bjt", "diode"):
            out.append(
                f'<g transform="{tf}">'
                f'<circle class="dev" cx="0" cy="0" r="14"/>'
                f'</g>'
            )
            if name:
                out.append(f'<text class="lbl" x="{x + 16:.1f}" y="{y + 4:.1f}">{html.escape(name)}</text>')
        elif kind == "pin":
            out.append(f'<circle class="pin" cx="{x:.1f}" cy="{y:.1f}" r="4.2"/>')
            txt = lab or name
            if txt:
                out.append(f'<text class="plbl" x="{x + 6:.1f}" y="{y - 4:.1f}">{html.escape(txt)}</text>')
        else:
            out.append(f'<rect class="dev" x="{x - 24:.1f}" y="{y - 16:.1f}" width="48" height="32" rx="4"/>')
            txt = name or lab
            if txt:
                out.append(f'<text class="lbl" x="{x - 20:.1f}" y="{y + 4:.1f}">{html.escape(txt[:14])}</text>')

    out.append("</svg>\n")
    return "\n".join(out)


def main() -> int:
    repo_root = Path(sys.argv[1])
    manifest_path = repo_root / "cmos_pdk_manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    entries = manifest.get("entries", [])
    svg_ok = 0
    spice_ok = 0
    for e in entries:
        cid = e.get("circuit_id") or e.get("id")
        cdir = repo_root / "cmos_pdk" / cid
        sch = cdir / "reference.sch"
        if not sch.is_file():
            continue
        # 1. Always export coordinate-exact reference.svg
        svg_out = cdir / "reference.svg"
        svg_out.write_text(render_xschem_to_svg(sch), encoding="utf-8")
        e["svg_path"] = f"cmos_pdk/{cid}/reference.svg"
        svg_ok += 1

        # 2. Export source.sp via cktir-eda when transistor/primitive devices exist
        spice_out = cdir / "source.sp"
        try:
            design = _extract_xschem_sch_design(sch, cid)
            mod = design.root
            if len(mod.devices) + len(mod.instances) > 0:
                sp = cktir.emit_netlist(design)
                if sp.strip():
                    cleaned_lines = []
                    for _l in sp.splitlines():
                        _l = re.sub(r"\bDC\s+dc\s+", "DC ", _l, flags=re.IGNORECASE)
                        _t = _l.split()
                        if _t and _t[0].upper().startswith("L") and len(_t) == 3:
                            _l = f"{_l} 1n"
                        cleaned_lines.append(_l)
                    spice_out.write_text("\n".join(cleaned_lines) + "\n", encoding="utf-8")
                    e["spice_path"] = f"cmos_pdk/{cid}/source.sp"
                    spice_ok += 1
        except Exception:
            pass

    manifest["summary"] = {
        **(manifest.get("summary") or {}),
        "with_svg": svg_ok,
        "with_spice": spice_ok,
    }
    manifest_path.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"Exported: svg={svg_ok}/{len(entries)}, spice={spice_ok}/{len(entries)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
