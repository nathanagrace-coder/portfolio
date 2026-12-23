# DESIGN.md: Nathan Grace portfolio

## Direction
**A modern scouting report.** Navy ink on white with one accent, seam red. Condensed sports headings over a clean sans body.
**Exclusions:** no gradient washes, no identical shadowed cards, no ALL-CAPS eyebrow labels, no emoji, no numbered 01/02/03 markers.
The only bold element is the hero: the name set huge, crossed by a stitched seam that draws in once.

## Decision contract
- **Register:** Experience (portfolio) and Read (case studies).
- **Outcome:** a recruiter can see who Nathan is, what he wants (2027 co-op) and how to email him within one screen; an analyst can verify every number (method, sample, CSV).
- **Trade-off:** we accept a quieter page outside the hero to get credibility and readability.
- **Human control:** every contact path is a plain mailto or LinkedIn link; no forms, no tracking scripts.

## Tokens
| Role | Light | Dark |
|---|---|---|
| Paper | `#FFFFFF` | `#0D1B30` |
| Ink (text, D1 series) | `#102542` | `#E8EDF5` |
| Seam (single accent, NECBL series, focus) | `#B3122B` | `#FF6F80` |
| Muted text | `#4B5A73` | `#A9B5C8` |
| Faint (non-text marks) | `#8592A8` | `#7686A0` |
| Rule / grid | `#D3D9E3` / `#E4E8EF` | `#2C3D58` / `#213149` |

Type: Barlow Condensed 600/700 (headings), Source Sans 3 variable (body), 17px base, scale ≈1.25.
Spacing: 4px base (`--s-1` to `--s-9`). Radius: 3px on buttons and toggles only. No shadows anywhere.

## Components
- **Buttons:** one family; primary is a filled ink button, secondary is outlined. Height 46px. Hover goes to seam red.
- **Fields** (`.fields`): a definition-list grid under a 1.5px ink rule with hairline separators, like a report form. Used for quick facts, case-study meta and contact.
- **Index lists:** ruled rows, not cards.
- **Chart figure:** takeaway headline (h3), subtitle, inline SVG themed by CSS variables, a caption with source and date, CSV/SVG links, and a `<details>` data table.
- **Summary:** a 3px seam-red left rule. It opens each case study.

## Charts
NECBL = seam red, D1 = ink, context = faint. Prefer direct labels to legends. Bars start at zero. Every chart has a headline that states the takeaway.

## Override log
- None.
