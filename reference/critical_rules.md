# Critical Rules — Compact Re-Read

> Quick reference for Phase 2 generation. Full rules in `resume_reference.md`.

## Character Limits

**Resume (10pt, textwidth=7.5in):**

| Target Lines | Rendered Char Range | HARD MAX | Orphan Threshold |
|-------|---------------|---------|------------------|
| 1 line | 105-111 chars | 117 | -- |
| 2 lines | 189-205 chars | 218 | Last line >= 78 chars |

### Variant Naming

| Variant | Lines | Target Range | HARD MAX | Orphan | Word Target |
|---------|-------|-------------|----------|--------|-------------|
| 1L | 1 | 105-111 | 117 | -- | ~13 words |
| 2L | 2 | 189-205 | 218 | >= 78 | ~23-25 words |

## Bold Width Penalty

Effective limit = 119 - (0.5 x bold_char_count)

## Orphan Rule

A 2L bullet's last rendered line must fill >= 70% of line width: **>= 78 chars**.
A 2L bullet whose second line holds four words looks like a mistake. Trim to 1L instead.

## THE PAGE BUDGET — 22 rendered bullet lines

**Calibrated by compiling, not estimated.** One page holds **22 rendered bullet lines**
given a 3-line Summary, 3-5 skilldash lines, 3 position headers, and a combined
Education & Certifications block.

| Configuration | Bullet lines available |
|---------------|----------------------|
| Default (summary + 3-5 skill lines + 3 positions) | **22** |
| Drop the Summary | 26 |
| 6-8 skill lines | 20-18 |
| 10 skill lines | 16 |
| 13 skill lines (the upstream kit's 2-page CV default) | 14 |
| Each additional position header | -2 |

**Skills are free up to 5 dash lines.** Past that, every 2 dash lines costs 1 bullet.
Never exceed 5 without consciously paying for it in bullets.

**Typical fill:** 11 x 2L, or 10 x 2L + 2 x 1L.

**Allocation across positions:** by JD relevance, NOT by recency or tenure.
Typical split is 5-6 / 3-4 / 1-2. A position that does not speak to this JD earns
one bullet or gets folded into a condensed "Earlier Roles" line.

### The cut rule

If content does not fit, **do not shrink margins, do not drop below the char floors,
and do not spill to page 2.** Cut the least JD-relevant bullet.

Content that does not fit is content that was not relevant enough to this JD. A bullet
that survives the cut only by making everything else cramped was never earning its space.
Cut it and the page gets better, not worse.

Order of cuts when over budget:
1. The lowest JD-relevance bullet in the least relevant position
2. A 2L that can honestly become 1L without losing its metric
3. A skilldash line (if above 5)
4. The Summary (buys 4 lines — but only if the bullets already carry the positioning)

Order of additions when under budget (slack > 2 lines):
1. Promote the strongest unused MEDIUM-priority achievement to 2L
2. Expand a 1L to 2L where a real metric was cut for space
3. Add a 4th skilldash line
Never pad. White space beats filler.

## FIXED Sections — NEVER Modify

All FIXED sections (education, certifications, honors/awards, header block) are set in the template.
NEVER change: \vspace values, \geometry settings, .cls formatting, header layout.
Only modify VARIABLE sections: Summary, Core Skills, Experience bullets/headers.

## Provenance Flags

See `$DATA/config.md` for your project-specific provenance flags. Common patterns:

| Credit level | Rule |
|--------------|------|
| `led` | Full-ownership verbs permitted: Led, Owned, Directed, Drove, Designed, Built |
| `co-led` | Co-led / Partnered to / Jointly delivered. Never Led, Owned, Drove |
| `workstream` | Delivered / Managed / Ran, scoped to the slice. Never "Led the programme" |
| `contributor` | Contributed to / Supported / Produced / Analysed. Never Led, Owned, Delivered |

| Metric source | Rule |
|---------------|------|
| `measured` | State plainly |
| `client-reported` | State plainly, never as your own measurement |
| `programme-level` | Attribute to the programme, NEVER to the user alone |
| `estimate` | Hedge ("approximately") or drop the number |
| `unverifiable` | Drop the number. Describe scope instead |

| Naming level | Rule |
|--------------|------|
| `named` | Client may be named |
| `descriptor` | Use the recorded public rendering, e.g. "a Fortune 500 insurer" |
| `blind` | Sector-only, e.g. "a large public-sector client" |

**Never upgrade a naming level to make a bullet stronger.**

## LaTeX Notation Quick-Ref

| Item | Correct LaTeX | Wrong | Rendered |
|------|--------------|-------|----------|
| Percent | `40\%` | `40%` (starts a comment!) | 40% |
| Currency | `\$4M` | `$4M` (opens math mode!) | $4M |
| Ampersand | `Johnson \& Johnson` | `Johnson & Johnson` | Johnson & Johnson |
| En dash (ranges) | `2021--2024` | `2021-2024` | 2021–2024 |
| Approximately | `$\sim$64` | `~64` (LaTeX non-breaking space!) | ~64 |

CRITICAL: ~ in LaTeX = non-breaking space. Use $\sim$ for "approximately."

## KB Corrections

See `$DATA/STATUS.md` for your project-specific KB corrections log. Always check before generation to avoid re-introducing known errors.

## Budget Reminder

**22 rendered bullet lines. One page. No exceptions.**
Typical fill: 11 x 2L, or 10 x 2L + 2 x 1L. Split across 3 positions by JD relevance (~5-6 / 3-4 / 1-2).

**Top-of-page rule:** the first bullet of the first position is the most-read line on the
document. It must be a 2L carrying a real metric. Never lead with a 1L.

**Over budget?** Cut the least JD-relevant bullet. Never shrink margins, reduce font size,
or spill to page 2. If it does not fit, it was not relevant enough.
