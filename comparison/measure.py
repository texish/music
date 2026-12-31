#!/usr/bin/env python3
"""Prints what is drawn on a page that compare.zsh has made, line by line of the score and from left to right.

    comparison/measure.py <folder>/<name>/<piece>.svg...

All is in staff spaces: x from the left end of the staff, heights from its lowest line. A `rule` is upright, a stem or a
barline, a `level` one is no line of the staff: a ledger line or one after a word; `beam` has its thickness and its slope,
`curve` the thickness of its middle, and `glyph` its place alone, for each program has its own names for them.
"""
import re
import sys
import xml.etree.ElementTree as tree

SVG, LINK = "{http://www.w3.org/2000/svg}", "{http://www.w3.org/1999/xlink}href"


def drawn(path):
    """What is on the page, as (kind, points, thickness), with y downwards in points."""
    for item in tree.parse(path).getroot():
        if item.tag == SVG + "g":
            for use in item.iter(SVG + "use"):
                yield "glyph", [(float(use.get("x")), float(use.get("y")))], 0
        elif item.tag == SVG + "path":
            a, b, c, d, e, f = 1, 0, 0, 1, 0, 0
            if item.get("transform"):
                a, b, c, d, e, f = map(float, re.findall(r"-?[\d.]+(?:e-?\d+)?", item.get("transform")))
            numbers = list(map(float, re.findall(r"-?[\d.]+(?:e-?\d+)?", item.get("d"))))
            points = [(a * x + c * y + e, b * x + d * y + f) for x, y in zip(numbers[::2], numbers[1::2])]
            thick = float(item.get("stroke-width", 0)) * abs(d) if item.get("stroke") else 0
            yield "curve" if "C" in item.get("d") else "line", points, thick


def measure(path):
    items = list(drawn(path))
    long = [(p[0][1], p[0][0], p[1][0], t) for k, p, t in items
            if k == "line" and len(p) == 2 and abs(p[0][1] - p[1][1]) < 0.01 and p[1][0] - p[0][0] > 50]
    long.sort()
    for i in range(0, len(long) - 4, 5):
        top, left, right, thick = long[i]
        foot = long[i + 4][0]
        space = (foot - top) / 4
        print(f"staff of {(right - left) / space:.2f}, space {space:.3f} pt, lines {thick / space:.3f}")
        rows = []
        for kind, points, t in items:
            xs, ys = [(x - left) / space for x, _ in points], [(foot - y) / space for _, y in points]
            t /= space
            if not -8 < sum(ys) / len(ys) < 12 or (max(xs) - min(xs)) * space > 0.99 * (right - left):
                continue
            wide, high = max(xs) - min(xs), max(ys) - min(ys)
            if kind == "glyph":
                rows.append((xs[0], f"glyph  at {ys[0]:6.2f}"))
            elif kind == "curve":
                # the middle of the outer curve and that of the inner
                mids = [(ys[k] + 3 * ys[k + 1] + 3 * ys[k + 2] + ys[k + 3]) / 8 for k in (0, 3)] if len(ys) >= 7 else [0, 0]
                rows.append((min(xs), f"curve  to {max(xs):6.2f}  from {ys[0]:5.2f} to {ys[3]:5.2f}, middle {mids[0]:5.2f}, "
                             f"thick {abs(mids[0] - mids[1]) + t:.3f}, ends {t:.3f}"))
            elif wide < 0.6 and high > 0.6:
                rows.append((sum(xs) / len(xs), f"rule   from {min(ys):5.2f} to {max(ys):5.2f}, thick {wide + t:.3f}"))
            elif len(points) == 2:
                rows.append((min(xs), f"level  to {max(xs):6.2f} at {ys[0]:5.2f}, thick {t:.3f}"))
            else:
                ends = sorted(zip(xs, ys))
                a, b = sorted(y for x, y in ends if x < min(xs) + 0.01), sorted(y for x, y in ends if x > max(xs) - 0.01)
                if a and b:
                    rows.append((min(xs), f"beam   to {max(xs):6.2f}  middle {(a[0] + a[-1]) / 2:5.2f} to {(b[0] + b[-1]) / 2:5.2f}, "
                                 f"thick {a[-1] - a[0] + t:.3f}, slope {(b[0] - a[0]) / (max(xs) - min(xs)):.3f}"))
        for x, words in sorted(rows):
            print(f"  {x:6.2f}  {words}")


if __name__ == "__main__":
    for name in sys.argv[1:]:
        print(f"== {name}")
        measure(name)
