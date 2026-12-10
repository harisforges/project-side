# 12 — Brand identity (logo, tagline, theme)

Date: 10 Dec 2026 · Status: **CHOSEN BY HARIS (10 Dec 2026)** from the options page (`site/brand-options.html`)

## Decision

| Part | Choice |
|---|---|
| **Logo** | **Comb cat** (option 4): a sleepy cat face whose chin becomes comb teeth, plus the `TAKUSUT` wordmark |
| **Tagline** | **Tak kusut lagi.** / **No more tangles.** (option 1). BM leads on the sticker and in the bios; English goes on the listing image |
| **Theme** | **A · Oat & Ginger** |

Claude had recommended Logo 1 (Smoothed lines). Haris chose Logo 4. That's a sound choice: it is the friendliest mark, it reads as "cat + comb" at a glance, and it works as a bold profile picture. Its trade-off is that it looks more "pet shop" and less premium. The cream-and-ginger theme and the clean type balance that out.

### Palette
| Role | Hex | Use |
|---|---|---|
| Background (Oat) | `#F6F1EA` | Listing images, insert card, banners |
| Text (Ink) | `#2E2A26` | Logo, headings, body text. 12.7:1 on Oat |
| Accent (Ginger) | `#A9552C` | Profile picture background, step numbers, bars. White text on it: 5.2:1. As text on Oat: 4.7:1 |
| Soft fill (Sand) | `#E8DCCB` | Panels, shadows, sticker ring |
| Highlight (Honey) | `#F2B66D` | Small accents only: the nose on dark backgrounds, one badge. Never as text colour |

The old accent `#C9744A` is replaced by `#A9552C`, which is darker so white text on it passes contrast.

### Type
- **Figtree ExtraBold (800):** wordmark and headings. **Figtree Regular/SemiBold:** body text.
- Free Google Font (OFL licence). In Canva, search the font list for "Figtree". If it isn't there, use **Poppins** (SemiBold for headings).
- The wordmark in the logo files is already outlined (shapes, not text), so it prints correctly without the font.

### Logo files (`site/brand/`)
| File | Size | Use |
|---|---|---|
| `takusut-avatar.png` | 1080 × 1080 | TikTok, Instagram, Facebook, TikTok Shop and Shopee profile pictures. Platforms crop it to a circle; the cat stays inside the circle |
| `takusut-logo.png` / `.svg` | 1128 × 400, transparent | Light backgrounds: listing image 1 top-left, insert card, guide page |
| `takusut-logo-dark.png` / `.svg` | 1128 × 400 | Dark backgrounds |
| `takusut-mark.png` / `.svg` | 1000 × 1000, transparent | Cat only: watermark, small spaces |
| `takusut-sticker-5cm.svg` / `.png` | 50 × 50 mm (PNG 1181 px = 600 dpi) | Round box sticker. Send the **SVG** to the printer; PNG as backup |
| `takusut-header.png` / `.svg` | 1500 × 500 | Shopee shop banner, takusut.com/guide header, Facebook cover (crop) |

Rebuild after any tweak: `python3 site/brand/build_logo.py <Figtree-800.ttf> <Figtree-600.ttf>`. Get the fonts from Google Fonts.

### Rules
- Keep clear space around the logo equal to the cat's ear height. Never stretch, rotate, outline or add shadows.
- On photos, place the logo on a plain Oat or Ink patch. Never put it straight on busy fur.
- **No Japanese styling** (kanji, flags, "Japan quality"), per decision 02.
- Never put the logo on products we don't sell. Never copy competitor layouts.

## Why
- **Tagline 1:** the brand name explained, and "kusut" is the word buyers type. Already in the bios and listings, so nothing gets rewritten.
- **Theme A:** cream and ginger are real cat-fur colours. It suits an RM39.90 kit and matches the existing listing briefs.
- **Logo 4:** Haris's call. See above.

## Sources checked
- Contrast ratios: computed with the WCAG 2.x relative-luminance formula, 10 Dec 2026.
- Look-alike check: a visual comparison against the big pet grooming brands (FURminator, Hertzko, Safari, Pecute, Petkit, Catit, Me-O, Yasashii), 10 Dec 2026. **This is not a trademark search.** None of them uses a cat-face-comb mark. A MyIPO figurative-mark search is part of the trademark filing after the Day-45 gate.

## Confidence
**High** for usability. **Medium** for distinctiveness until the figurative MyIPO search is done.

## What would change this decision
- A MyIPO or market search finds a similar cat-comb device mark in class 21 → redraw the mark. Keep the name, the tagline and the theme.
- Printed stickers look muddy at 5 cm → drop the nose and thicken the comb teeth (one edit in `build_logo.py`).

## Haris: exact steps
1. **Profile pictures:** download `site/brand/takusut-avatar.png` from GitHub (open the file → **Download raw file**). Use it as the profile picture on TikTok, Instagram, the Facebook Page, TikTok Shop (Seller Center → Shop settings → Shop logo) and Shopee (Shop Profile → Shop logo).
2. **Shopee banner:** `takusut-header.png` → Shop Decoration → Banner.
3. **Canva:** upload `takusut-logo.png`, `takusut-mark.png` and `takusut-header.png` (Uploads → Upload files). Set the Brand colours `#F6F1EA #2E2A26 #A9552C #E8DCCB #F2B66D` (free plan: keep them in a "Takusut colours" design to copy from).
4. **Sticker print:** send `takusut-sticker-5cm.svg` (or the PNG) to the sticker printer: round, 5 cm, matte white, 500 pcs. Ask for a digital proof before printing.
