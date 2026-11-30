"""Editable SVG reconstruction of a one-page PDF figure (for Visio and other editors).

Geometry, colors, line styles, dashes and the gradient are copied exactly from
the PDF (via ``pdftocairo -svg``) and written in absolute page coordinates.
Text is rebuilt as <text> elements in Times New Roman at the exact baseline
positions and sizes of the PDF (via PyMuPDF), so all labels stay editable:
  * Times text and upright math (digits, parentheses) -> regular,
  * math italic (CMMI) -> italic, bold math (CMBX) -> bold.
Glyphs without a Times New Roman counterpart (calligraphic letters, the dots of
\\cdots and \\vdots) are kept as their exact outlines.

The output uses basic SVG 1.1 only (rect, circle, line, polyline, polygon,
path, text, g, one linearGradient), with presentation attributes and absolute
coordinates: no clip paths, <use>/<symbol>, CSS or transforms.  Units are
points (1 user unit = 1 pt), so the drawing keeps its physical size.
"""
import math
import os
import re
import subprocess
import tempfile
import xml.etree.ElementTree as ET

import pymupdf as fitz

SVG = '{http://www.w3.org/2000/svg}'
XLINK = '{http://www.w3.org/1999/xlink}href'
FAMILY = 'Times New Roman'
SPACE_EM = 0.25            # width of the space of Times New Roman
STYLE_ATTRS = ('fill', 'fill-rule', 'fill-opacity', 'stroke', 'stroke-width', 'stroke-linecap',
               'stroke-linejoin', 'stroke-miterlimit', 'stroke-dasharray', 'stroke-dashoffset',
               'stroke-opacity')
ID = (1.0, 0.0, 0.0, 1.0, 0.0, 0.0)
LIGATURES = {'\ufb00': 'ff', '\ufb01': 'fi', '\ufb02': 'fl', '\ufb03': 'ffi', '\ufb04': 'ffl'}


# ----------------------------------------------------------------------------- helpers
def num(v):
    s = ('%.3f' % v).rstrip('0').rstrip('.')
    return '0' if s in ('', '-0') else s


def mul(m, n):
    """Affine composition m * n (apply n first)."""
    a1, b1, c1, d1, e1, f1 = m
    a2, b2, c2, d2, e2, f2 = n
    return (a1 * a2 + c1 * b2, b1 * a2 + d1 * b2, a1 * c2 + c1 * d2, b1 * c2 + d1 * d2,
            a1 * e2 + c1 * f2 + e1, b1 * e2 + d1 * f2 + f1)


def apply(m, p):
    a, b, c, d, e, f = m
    return (a * p[0] + c * p[1] + e, b * p[0] + d * p[1] + f)


def scale_of(m):
    return math.sqrt(abs(m[0] * m[3] - m[1] * m[2]))


def parse_transform(t):
    m = ID
    for name, args in re.findall(r'(\w+)\s*\(([^)]*)\)', t or ''):
        v = [float(x) for x in re.split(r'[\s,]+', args.strip()) if x]
        if name == 'matrix':
            n = tuple(v)
        elif name == 'translate':
            n = (1, 0, 0, 1, v[0], v[1] if len(v) > 1 else 0)
        elif name == 'scale':
            n = (v[0], 0, 0, v[1] if len(v) > 1 else v[0], 0, 0)
        else:
            raise ValueError('unsupported transform ' + name)
        m = mul(m, n)
    return m


def color(s):
    """'rgb(93.99%, ...)', 'rgb(1,2,3)', '#abc' -> '#rrggbb'; keeps 'none' and url()."""
    if s is None or s == 'none' or s.startswith('url('):
        return s
    m = re.match(r'rgb\(\s*([^,]+),\s*([^,]+),\s*([^)]+)\)', s)
    if m:
        vals = []
        for x in m.groups():
            x = x.strip()
            vals.append(float(x[:-1]) * 2.55 if x.endswith('%') else float(x))
        return '#%02X%02X%02X' % tuple(int(round(min(255, max(0, v)))) for v in vals)
    if s.startswith('#') and len(s) == 4:
        return '#' + ''.join(ch * 2 for ch in s[1:]).upper()
    return s.upper() if s.startswith('#') else s


def parse_d(d):
    """Absolute M/L/C/Z path data -> list of subpaths [start, [(op, pts...)], closed]."""
    toks = re.findall(r'[A-Za-z]|-?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?', d)
    subs, i, cur = [], 0, None
    while i < len(toks):
        op = toks[i]
        i += 1
        if op == 'M':
            p = (float(toks[i]), float(toks[i + 1]))
            i += 2
            cur = [p, [], False]
            subs.append(cur)
            while i < len(toks) and not toks[i].isalpha():   # implicit lineto
                cur[1].append(('L', (float(toks[i]), float(toks[i + 1]))))
                i += 2
        elif op == 'L':
            while i < len(toks) and not toks[i].isalpha():
                cur[1].append(('L', (float(toks[i]), float(toks[i + 1]))))
                i += 2
        elif op == 'C':
            while i < len(toks) and not toks[i].isalpha():
                v = [float(t) for t in toks[i:i + 6]]
                cur[1].append(('C', (v[0], v[1]), (v[2], v[3]), (v[4], v[5])))
                i += 6
        elif op in 'Zz':
            cur[2] = True
        else:
            raise ValueError('unsupported path command ' + op)
    return [s for s in subs if s[1]]          # drop bare trailing "M x y"


def transform_subs(subs, m):
    return [[apply(m, s[0]), [(seg[0],) + tuple(apply(m, p) for p in seg[1:]) for seg in s[1]], s[2]]
            for s in subs]


def subs_points(subs):
    pts = []
    for s in subs:
        pts.append(s[0])
        for seg in s[1]:
            pts.extend(seg[1:])
    return pts


def bbox(pts):
    xs, ys = [p[0] for p in pts], [p[1] for p in pts]
    return min(xs), min(ys), max(xs), max(ys)


def d_string(subs):
    out = []
    for start, segs, closed in subs:
        out.append('M %s %s' % (num(start[0]), num(start[1])))
        for seg in segs:
            out.append(seg[0] + ' ' + ' '.join('%s %s' % (num(p[0]), num(p[1])) for p in seg[1:]))
        if closed:
            out.append('Z')
    return ' '.join(out)


# ----------------------------------------------------------------------------- primitives
def close(a, b, tol=0.02):
    return abs(a - b) <= tol


def as_primitive(subs, filled):
    """Return (tag, attrs) for a rect/rounded rect/circle/line/polyline/polygon, or None."""
    if len(subs) != 1:
        return None
    start, segs, closed = subs[0]
    ops = ''.join(s[0] for s in segs)
    pts = [start] + [s[-1] for s in segs]
    if closed and set(ops) == {'L'} and len(pts) >= 4:
        if close(pts[-1][0], pts[0][0]) and close(pts[-1][1], pts[0][1]):
            pts = pts[:-1]
        if len(pts) == 4:
            x0, y0, x1, y1 = bbox(pts)
            if all((close(p[0], x0) or close(p[0], x1)) and (close(p[1], y0) or close(p[1], y1)) for p in pts) \
                    and len({(round(p[0], 2), round(p[1], 2)) for p in pts}) == 4:
                return 'rect', {'x': x0, 'y': y0, 'width': x1 - x0, 'height': y1 - y0}
        return 'polygon', {'points': ' '.join('%s,%s' % (num(p[0]), num(p[1])) for p in pts)}
    if closed and ops.count('C') == 4 and ops.count('L') in (0, 4) and len(ops) in (4, 8):
        curves = [s for s in segs if s[0] == 'C']
        prev = [start] + [s[-1] for s in segs]
        ends = []
        for k, s in enumerate(segs):
            if s[0] == 'C':
                ends.append((prev[k], s[3]))
        if ops.count('L') == 0:            # circle
            cx = sum(e[1][0] for e in ends) / 4
            cy = sum(e[1][1] for e in ends) / 4
            radii = [math.hypot(e[1][0] - cx, e[1][1] - cy) for e in ends]
            r = sum(radii) / 4
            if max(radii) - min(radii) < 0.01 * max(r, 0.1) + 0.005:
                return 'circle', {'cx': cx, 'cy': cy, 'r': r}
            x0, y0, x1, y1 = bbox([e[1] for e in ends])
            on_axes = all(close(e[1][0], cx, 0.01) or close(e[1][1], cy, 0.01) for e in ends)
            if on_axes and x1 - x0 > 0 and y1 - y0 > 0:    # axis-aligned ellipse
                return 'ellipse', {'cx': cx, 'cy': cy, 'rx': (x1 - x0) / 2, 'ry': (y1 - y0) / 2}
            return None
        rs = [abs(e[1][0] - e[0][0]) for e in ends] + [abs(e[1][1] - e[0][1]) for e in ends]
        r = sum(rs) / len(rs)
        if max(rs) - min(rs) < 0.02:       # rounded rectangle with equal corner radii
            x0, y0, x1, y1 = bbox(pts)
            return 'rect', {'x': x0, 'y': y0, 'width': x1 - x0, 'height': y1 - y0, 'rx': r, 'ry': r}
        return None
    if not closed and set(ops) == {'L'}:
        if len(pts) == 2:
            return 'line', {'x1': pts[0][0], 'y1': pts[0][1], 'x2': pts[1][0], 'y2': pts[1][1]}
        if not filled:
            return 'polyline', {'points': ' '.join('%s,%s' % (num(p[0]), num(p[1])) for p in pts)}
    return None


def clip_halfplane(pts, f, t0):
    """Part of polygon pts where f(p) >= t0 (Sutherland-Hodgman, one edge)."""
    out = []
    for k in range(len(pts)):
        a, b = pts[k - 1], pts[k]
        fa, fb = f(a) - t0, f(b) - t0
        if fb >= 0:
            if fa < 0:
                u = fa / (fa - fb)
                out.append((a[0] + u * (b[0] - a[0]), a[1] + u * (b[1] - a[1])))
            out.append(b)
        elif fa >= 0:
            u = fa / (fa - fb)
            out.append((a[0] + u * (b[0] - a[0]), a[1] + u * (b[1] - a[1])))
    return out


def ramp(stops, t):
    """Color of a piecewise-linear gradient (stops: [(offset, '#rrggbb', opacity)]) at t."""
    t = min(max(t, stops[0][0]), stops[-1][0])
    for (o1, c1, _), (o2, c2, _) in zip(stops, stops[1:]):
        if o1 <= t <= o2:
            u = (t - o1) / (o2 - o1) if o2 > o1 else 0.0
            a = [int(c1[j:j + 2], 16) for j in (1, 3, 5)]
            b = [int(c2[j:j + 2], 16) for j in (1, 3, 5)]
            return '#%02X%02X%02X' % tuple(int(round(a[j] + u * (b[j] - a[j]))) for j in range(3))
    return stops[-1][1]


# ----------------------------------------------------------------------------- text
def font_style(fontname, ch):
    """PDF font -> (kind, weight, style); kind 'text' or 'outline'."""
    f = fontname.split('+')[-1]
    if f.startswith('CMSY') or f.startswith('CMEX') or (f.startswith('CM') and ch in '.·⋅'):
        return 'outline', None, None
    weight = 'bold' if ('Medi' in f or 'Bold' in f or f.startswith('CMBX') or f.startswith('CMMIB')) else 'normal'
    style = 'italic' if ('Ital' in f or f.startswith('CMMI') or f.startswith('CMTI')) else 'normal'
    return 'text', weight, style


def pdf_chars(pdf):
    page = fitz.open(pdf)[0]
    raw = page.get_text('rawdict', flags=fitz.TEXT_INHIBIT_SPACES | fitz.TEXT_PRESERVE_LIGATURES)
    chars = []
    for b in raw['blocks']:
        for line in b.get('lines', []):
            cs, sn = line['dir']
            angle = math.degrees(math.atan2(sn, cs))
            ca, sa = abs(cs), abs(sn)
            for sp in line['spans']:
                for ch in sp['chars']:
                    if ch['c'].strip():
                        w = ch['bbox'][2] - ch['bbox'][0]
                        if sa > 1e-6:      # advance from the axis-aligned box of the rotated glyph box
                            hgt = ch['bbox'][3] - ch['bbox'][1]
                            w = (ca * w - sa * hgt) / (ca * ca - sa * sa)
                        chars.append({'c': LIGATURES.get(ch['c'], ch['c']), 'x': ch['origin'][0], 'y': ch['origin'][1],
                                      'adv': w, 'angle': angle if abs(angle) > 1e-3 else 0.0,
                                      'font': sp['font'], 'size': sp['size'], 'color': '#%06X' % sp['color']})
    return chars


def local(r, x, y):
    """Coordinates of (x, y) in the text frame of run r (origin at r's start, x along its baseline)."""
    t = math.radians(r['angle'])
    dx, dy = x - r['x'], y - r['y']
    return dx * math.cos(t) + dy * math.sin(t), -dx * math.sin(t) + dy * math.cos(t)


# ----------------------------------------------------------------------------- page map
def fit_page_map(cairo_pts, chars, tol_steps=(1.0, 0.2, 0.02)):
    """Least-squares affine map (a, b, c, d, e, f) from cairo to PDF coordinates."""
    import numpy as np
    pdf_pts = np.array([(c['x'], c['y']) for c in chars])
    T = ID
    for tol in tol_steps:
        src, dst = [], []
        for p in cairo_pts:
            q = np.array(apply(T, p))
            k = int(np.argmin(np.abs(pdf_pts - q).sum(axis=1)))
            if np.abs(pdf_pts[k] - q).sum() < tol:
                src.append(p)
                dst.append(pdf_pts[k])
        A = np.array([[x, y, 1.0] for x, y in src])
        B = np.array(dst)
        sol = np.linalg.lstsq(A, B, rcond=None)[0]        # 3 x 2
        T = (sol[0, 0], sol[0, 1], sol[1, 0], sol[1, 1], sol[2, 0], sol[2, 1])
    res = max(abs(apply(T, p)[0] - q[0]) + abs(apply(T, p)[1] - q[1]) for p, q in zip(src, dst))
    if len(src) != len(cairo_pts) or res > 0.005:
        raise ValueError('page map: %d/%d glyphs matched, max residual %.4f' % (len(src), len(cairo_pts), res))
    return T


# ----------------------------------------------------------------------------- main conversion
def pdf_to_svg(pdf, out_svg, title=None, outline_text=False, bands=16):
    tmp = tempfile.mkdtemp(prefix='svgx_')
    raw_svg = os.path.join(tmp, 'raw.svg')
    subprocess.run(['pdftocairo', '-svg', pdf, raw_svg], check=True)
    root = ET.parse(raw_svg).getroot()
    W, H = float(root.get('width').rstrip('pt')), float(root.get('height').rstrip('pt'))

    # definitions: glyph outlines, clip paths, gradients
    glyphs, clips, grads = {}, {}, {}
    for el in root.iter():
        tag = el.tag.replace(SVG, '')
        if tag in ('g', 'symbol') and el.get('id', '').startswith('glyph'):
            p = el.find(SVG + 'path')
            glyphs[el.get('id')] = p.get('d') if p is not None else ''
        elif tag == 'clipPath':
            p = el.find(SVG + 'path')
            clips[el.get('id')] = (p.get('d'), parse_transform(p.get('transform')))
        elif tag == 'linearGradient':
            stops = [(float(s.get('offset')), color(s.get('stop-color')), float(s.get('stop-opacity', '1')))
                     for s in el.findall(SVG + 'stop')]
            grads[el.get('id')] = {'x1': float(el.get('x1')), 'y1': float(el.get('y1')),
                                   'x2': float(el.get('x2')), 'y2': float(el.get('y2')),
                                   'm': parse_transform(el.get('gradientTransform')),
                                   'units': el.get('gradientUnits'), 'stops': stops}

    items = []          # ('shape', subs, style, clips) or ('glyph', id, (x, y), m, fill)

    def walk(el, m, style, active_clips):
        for ch in el:
            tag = ch.tag.replace(SVG, '')
            if tag == 'defs':
                continue
            cm = mul(m, parse_transform(ch.get('transform')))
            st = dict(style)
            for k in STYLE_ATTRS:
                if ch.get(k) is not None:
                    st[k] = ch.get(k)
            cl = list(active_clips)
            if ch.get('clip-path'):
                cid = re.search(r'#([^)]+)', ch.get('clip-path')).group(1)
                d, pm = clips[cid]
                cl.append(transform_subs(parse_d(d), mul(cm, pm)))
            if tag == 'g':
                walk(ch, cm, st, cl)
            elif tag == 'path':
                items.append(('shape', transform_subs(parse_d(ch.get('d')), cm), st, cm, cl))
            elif tag == 'use':
                gid = ch.get(XLINK) or ch.get('href')
                pos = (float(ch.get('x', 0)), float(ch.get('y', 0)))
                items.append(('glyph', gid.lstrip('#'), pos, cm, st.get('fill', '#000000')))
            elif tag in ('rect', 'image'):
                raise ValueError('unexpected element ' + tag)

    # pdftocairo fits the page into a slightly smaller box (uniform scale ~0.997 plus a
    # shift).  The exact PDF coordinates are recovered with the affine map that takes
    # the glyph origins of the cairo output to those reported by PyMuPDF.
    chars = pdf_chars(pdf)
    walk(root, ID, {}, [])
    T = fit_page_map([apply(it[3], it[2]) for it in items if it[0] == 'glyph'], chars)
    items.clear()
    walk(root, T, {}, [])

    def match(x, y):
        best, bd = None, 0.01
        for c in chars:
            dd = abs(c['x'] - x) + abs(c['y'] - y)
            if dd < bd:
                best, bd = c, dd
        return best

    out, defs, n_grad = [], [], 0
    pending = []        # consecutive glyph records, flushed as text runs

    def flush():
        if not pending:
            return
        runs = []
        for g in pending:
            if g['kind'] == 'outline':
                runs.append(g)
                continue
            r = runs[-1] if runs else None
            key = (g['weight'], g['style'], round(g['size'], 2), g['fill'], round(g['angle'], 2))
            if r is not None and r['kind'] == 'text' and r['key'] == key:
                lx, ly = local(r, g['x'], g['y'])
                gap = lx - r['lend']
                if abs(ly) < 0.01 and -0.2 < gap < 0.6 * g['size']:
                    if gap > 0.15 * g['size']:
                        r['s'] += ' '
                        r['gaps'].append(gap)
                    r['s'] += g['c']
                    r['lend'] = lx + g['adv']
                    r['end'] = g['end']
                    continue
            runs.append({'kind': 'text', 'key': key, 's': g['c'], 'x': g['x'], 'y': g['y'],
                         'angle': g['angle'], 'lend': g['adv'], 'end': g['end'], 'size': g['size'],
                         'weight': g['weight'], 'style': g['style'], 'fill': g['fill'], 'd': g['d'],
                         'gaps': []})
        # a lone dot (e.g. of \vdots) is kept as its exact outline
        for r in runs:
            if r['kind'] == 'text' and r['s'] in ('.', '\u00b7', '\u22c5'):
                r['kind'] = 'outline'
        # group runs that form one label (same line or stacked lines)
        groups = []
        for r in runs:
            if groups:
                first, last = groups[-1][0], groups[-1][-1]
                if abs(r['angle'] - first['angle']) < 0.05:
                    lx, ly = local(last, r['x'], r['y'])
                    _, ly0 = local(first, r['x'], r['y'])
                    _, lylast = local(first, last['x'], last['y'])
                    ends = [local(first, q['x'], q['y'])[0] for q in groups[-1]] + \
                        [local(first, q['x'], q['y'])[0] + q['lend'] for q in groups[-1]]
                    rx = local(first, r['x'], r['y'])[0]
                    lend = last['lend']
                    same_line = abs(ly) < 0.6 * last['size'] and -0.5 * last['size'] < lx - lend < 1.2 * last['size']
                    stacked = 0 < ly0 - lylast < 1.45 * last['size'] and \
                        rx < max(ends) + 2 and rx + r['lend'] > min(ends) - 2
                    if same_line or stacked:
                        groups[-1].append(r)
                        continue
            groups.append([r])
        for grp in groups:
            body = []
            for r in grp:
                if r['kind'] == 'outline':
                    body.append('<path d="%s" fill="%s"/>' % (r['d'], r['fill']))
                else:
                    a = ['x="%s"' % num(r['x']), 'y="%s"' % num(r['y']),
                         'font-family="%s"' % FAMILY, 'font-size="%s"' % num(r['size'])]
                    if r['weight'] == 'bold':
                        a.append('font-weight="bold"')
                    if r['style'] == 'italic':
                        a.append('font-style="italic"')
                    if r['gaps']:
                        # TeX inter-word space (0.35 em in IEEEtran) minus the 0.25 em space of the font
                        ws = sum(r['gaps']) / len(r['gaps']) - SPACE_EM * r['size']
                        if abs(ws) > 0.01:
                            a.append('word-spacing="%s"' % num(ws))
                    a.append('fill="%s"' % r['fill'])
                    if r['angle']:
                        a.append('transform="rotate(%s %s %s)"' % (num(r['angle']), num(r['x']), num(r['y'])))
                    s = r['s'].replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')
                    body.append('<text %s>%s</text>' % (' '.join(a), s))
            out.append(body[0] if len(body) == 1 else '<g>\n  ' + '\n  '.join(body) + '\n</g>')
        pending.clear()

    for it in items:
        if it[0] == 'glyph':
            _, gid, pos, m, fill = it
            x, y = apply(m, pos)
            c = match(x, y)
            if c is None:
                raise ValueError('glyph %s at (%.2f, %.2f) has no text match' % (gid, x, y))
            kind, weight, style = font_style(c['font'], c['c'])
            if outline_text:
                kind = 'outline'
            g = transform_subs(parse_d(glyphs[gid]), mul(m, (1, 0, 0, 1, pos[0], pos[1])))
            rec = {'kind': kind, 'c': c['c'], 'x': x, 'y': y, 'adv': c['adv'], 'size': c['size'],
                   'weight': weight, 'style': style, 'fill': color(fill), 'd': d_string(g),
                   'angle': c['angle'], 'lend': c['adv'],
                   'end': x + c['adv'] * math.cos(math.radians(c['angle']))}
            pending.append(rec)
            continue
        flush()
        _, subs, st, m, cl = it
        fill = color(st.get('fill', '#000000'))
        if fill and fill.startswith('url('):
            # gradient fill clipped by the shaded region: draw the region itself
            gid = re.search(r'#([^)]+)', fill).group(1)
            region = cl[-1] if cl else subs
            g = grads[gid]
            gm = mul(m, g['m'])
            p1, p2 = apply(gm, (g['x1'], g['y1'])), apply(gm, (g['x2'], g['y2']))
            stops = g['stops']
            # keep the end stops and the stops needed for a piecewise-linear color ramp
            keep = [stops[0]]
            for k in range(1, len(stops) - 1):
                a, b, c2 = keep[-1], stops[k], stops[k + 1]
                t = (b[0] - a[0]) / (c2[0] - a[0]) if c2[0] > a[0] else 0
                ca = [int(a[1][j:j + 2], 16) for j in (1, 3, 5)]
                cb = [int(b[1][j:j + 2], 16) for j in (1, 3, 5)]
                cc = [int(c2[1][j:j + 2], 16) for j in (1, 3, 5)]
                if max(abs(ca[j] + t * (cc[j] - ca[j]) - cb[j]) for j in range(3)) > 1.0:
                    keep.append(b)
            keep.append(stops[-1])
            region_pts = None
            if len(region) == 1 and all(seg[0] == 'L' for seg in region[0][1]):
                region_pts = [region[0][0]] + [seg[1] for seg in region[0][1]]
            if bands and region_pts:
                # gradient as stacked solid bands (portable: no gradient support needed);
                # band k covers t >= t_k and is painted over by band k+1, so no seams appear
                vx, vy = p2[0] - p1[0], p2[1] - p1[1]
                L2 = vx * vx + vy * vy
                tpar = lambda q: ((q[0] - p1[0]) * vx + (q[1] - p1[1]) * vy) / L2
                body = []
                for k in range(bands):
                    tk = k / bands
                    poly = region_pts if k == 0 else clip_halfplane(region_pts, tpar, tk)
                    if len(poly) < 3:
                        continue
                    col = ramp(keep, (k + 0.5) / bands)
                    body.append('<polygon points="%s" fill="%s"/>'
                                % (' '.join('%s,%s' % (num(q[0]), num(q[1])) for q in poly), col))
                out.append('<g>\n  ' + '\n  '.join(body) + '\n</g>')
                continue
            n_grad += 1
            gname = 'grad%d' % n_grad
            defs.append('<linearGradient id="%s" gradientUnits="userSpaceOnUse" x1="%s" y1="%s" x2="%s" y2="%s">\n%s\n</linearGradient>'
                        % (gname, num(p1[0]), num(p1[1]), num(p2[0]), num(p2[1]),
                           '\n'.join('  <stop offset="%s" stop-color="%s"/>' % (num(o), c2) for o, c2, _ in keep)))
            out.append('<path d="%s" fill="url(#%s)"/>' % (d_string(region), gname))
            continue
        # clip paths of other shapes must not cut anything (cairo bounding-box clips)
        sw = float(st.get('stroke-width', '1')) * scale_of(m) if st.get('stroke', 'none') != 'none' else 0.0
        bx = bbox(subs_points(subs))
        for c in cl:
            cx = bbox(subs_points(c))
            if not (bx[0] - sw / 2 >= cx[0] - 0.05 and bx[1] - sw / 2 >= cx[1] - 0.05 and
                    bx[2] + sw / 2 <= cx[2] + 0.05 and bx[3] + sw / 2 <= cx[3] + 0.05):
                # the clip is effective only at the page border; keep the drawing inside the page
                if not (cx[0] <= 0.5 or cx[1] <= 0.5 or cx[2] >= W - 0.5 or cx[3] >= H - 0.5):
                    raise ValueError('clip path cuts a shape at %s' % (bx,))
        a = {}
        a['fill'] = fill if fill is not None else '#000000'
        if a['fill'] != 'none':
            if st.get('fill-rule') == 'evenodd':
                a['fill-rule'] = 'evenodd'
            if float(st.get('fill-opacity', '1')) != 1:
                a['fill-opacity'] = st['fill-opacity']
        stroke = color(st.get('stroke', 'none'))
        if stroke != 'none':
            a['stroke'] = stroke
            a['stroke-width'] = num(float(st.get('stroke-width', '1')) * scale_of(m))
            for k, dflt in (('stroke-linecap', 'butt'), ('stroke-linejoin', 'miter')):
                if st.get(k, dflt) != dflt:
                    a[k] = st[k]
            if st.get('stroke-linejoin', 'miter') == 'miter' and st.get('stroke-miterlimit', '4') != '4':
                a['stroke-miterlimit'] = st['stroke-miterlimit']
            if st.get('stroke-dasharray', 'none') != 'none':
                a['stroke-dasharray'] = ' '.join(num(float(v) * scale_of(m))
                                                 for v in re.split(r'[\s,]+', st['stroke-dasharray'].strip()))
                if st.get('stroke-dashoffset'):
                    a['stroke-dashoffset'] = num(float(st['stroke-dashoffset']) * scale_of(m))
            if float(st.get('stroke-opacity', '1')) != 1:
                a['stroke-opacity'] = st['stroke-opacity']
        prim = as_primitive(subs, a['fill'] != 'none')
        if prim is None:
            tag, geo = 'path', {'d': d_string(subs)}
        else:
            tag, geo = prim
            if tag in ('line', 'polyline'):
                a['fill'] = 'none'
        prev = out[-1] if out else None
        if isinstance(prev, dict) and prev['tag'] == tag and prev['a'].get('stroke') is None \
                and a['fill'] == 'none' and 'stroke' in a and prev['a']['fill'] != 'none' \
                and all(abs(prev['geo'][k] - v) < 0.01 if isinstance(v, float) else prev['geo'][k] == v
                        for k, v in geo.items()) and set(prev['geo']) == set(geo):
            # a filled shape followed by its outline (cairo splits them): one shape with both
            a.pop('fill')
            prev['a'].update(a)
            continue
        out.append({'tag': tag, 'geo': geo, 'a': a})
    flush()
    for k, o in enumerate(out):
        if isinstance(o, dict):
            attrs = ' '.join('%s="%s"' % (kk, num(v) if isinstance(v, float) else v) for kk, v in o['geo'].items())
            attrs += ' ' + ' '.join('%s="%s"' % kv for kv in o['a'].items())
            out[k] = '<%s %s/>' % (o['tag'], attrs)

    head = ['<?xml version="1.0" encoding="UTF-8" standalone="no"?>',
            '<svg xmlns="http://www.w3.org/2000/svg" version="1.1" width="%spt" height="%spt" viewBox="0 0 %s %s">'
            % (num(W), num(H), num(W), num(H))]
    if title:
        head.append('<title>%s</title>' % title)
    head.append('<desc>Editable reconstruction of %s (geometry from the PDF; text in %s).</desc>'
                % (os.path.basename(pdf), FAMILY))
    if defs:
        head.append('<defs>\n' + '\n'.join(defs) + '\n</defs>')
    open(out_svg, 'w', encoding='utf-8').write('\n'.join(head + out + ['</svg>', '']))
    return out_svg


if __name__ == '__main__':
    import sys
    pdf_to_svg(sys.argv[1], sys.argv[2])
