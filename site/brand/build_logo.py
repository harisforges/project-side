"""Builds the TAKUSUT logo files (outlined text, no font needed).

Usage: python3 site/brand/build_logo.py <Figtree800.ttf> <Figtree600.ttf>
Fonts: Figtree from Google Fonts (OFL). Output: SVGs in site/brand/.
"""
import sys, pathlib
from fontTools.ttLib import TTFont
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen

OUT = pathlib.Path(__file__).parent
BG, INK, ACC, SOFT, HI, WHITE = '#F6F1EA', '#2E2A26', '#A9552C', '#E8DCCB', '#F2B66D', '#FFFFFF'


def text_path(font_file, text, size, x, y, tracking=0.0, anchor='start'):
    """Return (svg path d, width) for text with baseline at (x, y)."""
    f = TTFont(font_file)
    gs, cmap, upm = f.getGlyphSet(), f.getBestCmap(), f['head'].unitsPerEm
    s = size / upm
    names = [cmap[ord(ch)] for ch in text]
    width = sum(gs[n].width * s for n in names) + tracking * (len(text) - 1)
    cx = x - (width / 2 if anchor == 'middle' else 0)
    parts = []
    for n in names:
        pen = SVGPathPen(gs)
        gs[n].draw(TransformPen(pen, (s, 0, 0, -s, cx, y)))
        parts.append(pen.getCommands())
        cx += gs[n].width * s + tracking
    return ' '.join(parts), width


def mark(ink, acc, eye_cut=True, uid='m'):
    """Comb-cat mark in a 100x100 box. Eyes are cut out (transparent)."""
    teeth = ''.join(f'<rect x="{x}" y="60" width="4" height="22" rx="2"/>' for x in range(20, 77, 8))
    eyes = '<path d="M34 42 q5 -5 10 0 M56 42 q5 -5 10 0" fill="none" stroke="#000" stroke-width="3.5" stroke-linecap="round"/>'
    return (f'<defs><mask id="{uid}" maskUnits="userSpaceOnUse" x="0" y="0" width="100" height="100">'
            f'<rect width="100" height="100" fill="#fff"/>{eyes}</mask></defs>'
            f'<g mask="url(#{uid})" fill="{ink}"><path d="M18 62 V36 L24 12 L42 27 H58 L76 12 L82 36 V62 Z" stroke="{ink}" stroke-width="4" stroke-linejoin="round"/>{teeth}</g>'
            f'<path d="M47 50 h6 l-3 3 z" fill="{acc}"/>')


def svg(w, h, body, extra=''):
    return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w} {h}" width="{w}" height="{h}"{extra}>{body}</svg>\n'


def main(f800, f600):
    word, ww = text_path(f800, 'TAKUSUT', 35, 108, 64, tracking=1)
    W = 108 + ww + 6
    files = {}
    # 1. mark only
    files['takusut-mark.svg'] = svg(100, 100, mark(INK, ACC))
    # 2. horizontal lockup, light and dark
    files['takusut-logo.svg'] = svg(round(W), 100, mark(INK, ACC) + f'<path d="{word}" fill="{INK}"/>')
    files['takusut-logo-dark.svg'] = svg(round(W), 100, f'<rect width="100%" height="100%" fill="{INK}"/>' + mark(BG, HI) + f'<path d="{word}" fill="{BG}"/>')
    # 3. avatar 1:1 (TikTok / IG / Shopee crop it to a circle)
    files['takusut-avatar.svg'] = svg(100, 100, f'<rect width="100" height="100" fill="{ACC}"/><g transform="translate(13 14) scale(.74)">{mark(WHITE, HI)}</g>')
    # 4. 5 cm round sticker (viewBox in mm)
    tw, _ = text_path(f800, 'TAKUSUT', 7.2, 25, 33.5, tracking=0.3, anchor='middle')
    tg, _ = text_path(f600, 'Tak kusut lagi.', 3.4, 25, 39.5, anchor='middle')
    files['takusut-sticker-5cm.svg'] = svg(50, 50, f'<circle cx="25" cy="25" r="25" fill="{WHITE}"/><circle cx="25" cy="25" r="23.2" fill="none" stroke="{SOFT}" stroke-width=".6"/>'
                                           f'<g transform="translate(15.5 6.5) scale(.19)">{mark(INK, ACC)}</g><path d="{tw}" fill="{INK}"/><path d="{tg}" fill="{INK}"/>',
                                           ' data-size="50mm"').replace('width="50" height="50"', 'width="50mm" height="50mm"')
    # 5. header / shop banner 1500x500
    hw, hww = text_path(f800, 'TAKUSUT', 120, 0, 0, tracking=3)
    sub, sw = text_path(f600, 'Tak kusut lagi.  ·  Long-hair cat grooming', 40, 0, 0)
    gx = (1500 - (300 + 40 + hww)) / 2
    files['takusut-header.svg'] = svg(1500, 500, f'<rect width="1500" height="500" fill="{BG}"/><g transform="translate({gx:.1f} 90) scale(3)">{mark(INK, ACC)}</g>'
                                      f'<path transform="translate({gx + 340:.1f} 250)" d="{hw}" fill="{INK}"/><path transform="translate({gx + 344:.1f} 320)" d="{sub}" fill="{ACC}"/>')
    for name, data in files.items():
        (OUT / name).write_text(data)
        print('wrote', name)


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
