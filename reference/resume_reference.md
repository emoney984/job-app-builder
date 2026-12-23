# Resume Generation — Reference

> Resume-specific rules. Read by `/make-resume` and `/edit-resume`.
> Companion files: `cl_reference.md` (CL rules), `critical_rules.md` (compact re-read).
> Shared rules (provenance, anti-fabrication, LaTeX notation): `CLAUDE.md`

---

## QUICK BUDGET CARD (read this FIRST)

```
RESUME (1-page, resume.cls):  22 rendered bullet lines | Skills 3-5 dash lines | 3 positions
                              typical fill: 11 x 2L, or 10 x 2L + 2 x 1L
Cover letter:                 1 page (250-300 words)
Full package:                 Resume + CL = 2 pages
```

**If your bullet count doesn't match the budget above, STOP and fix before generating.**

---

## Section-by-Section Specs

### Resume (resume.cls) — the only format

1. **Summary** (bundle Section 2): 2-3 sentences, exactly 3 body lines. ~300-340 rendered
   chars. Orphan: last line >= 78 chars. Costs 4 bullet lines — keep it only if it says
   something the bullets cannot.
   - **Headline Tagline:** 80-95 rendered chars, exactly 1 line.
2. **Core Skills** (bundle Section 4 + skills_taxonomy.md): Format C — 3 groups, default
   2-2-1 (5 dash lines). Each dash = exactly 1 rendered line. Bold penalty:
   119 - (0.5 x bold_chars). **5 dash lines are free; beyond that each 2 lines costs a bullet.**
3. **Professional Experience** (experience files + achievement_reframing_guide.md): Write
   bullets FRESH per Experience Bullet Writing Protocol (below). Max 2 rendered lines per
   bullet. **22 rendered lines total across all positions**, split by JD relevance
   (typically 5-6 / 3-4 / 1-2). Run char_count.py after each position.
   - resume.cls: Args 3+4 on SAME italic line
   - **After all positions: verify the running total is 22 rendered lines**
4. **Education & Certifications**: combined block. Education FIXED from template;
   certification ORDER generated per JD relevance (credentials.md). Mark lapsed certs as
   lapsed; never list "in progress" as held. Delete the cert line if the user holds none.
5. **Work authorization notice**: include only where the JD's country expects it. Costs
   1 bullet line. Delete otherwise.

---

## Character Limits (HARD STOPS — ZERO TOLERANCE)

**MANDATORY: Count rendered characters for EVERY bullet BEFORE writing it.** Do not write a bullet and check afterward — pre-calculate the count. If a bullet exceeds the limit, rewrite it BEFORE moving to the next bullet. This is not a post-generation check; it is a per-bullet gate.

**How to count rendered characters:**
Strip all LaTeX markup before counting: `\textbf{X}` -> X, `\textit{X}` -> X, `$\sim$` -> 1 char, `\%` -> 1 char, `\$` -> 1 char, `\&` -> 1 char, `$<$` -> 1 char, `--` -> 1 char (en-dash), `\underline{X}` -> X, `\href{url}{text}` -> text only.
Count: all remaining characters including spaces.

**Resume (10pt, textwidth=7.5in):**

| Target Lines | Rendered Char Range | HARD MAX | Orphan Threshold |
|-------|---------------|---------|------------------|
| 1 line | 105-111 chars | 117 | -- |
| 2 lines | 189-205 chars | 218 | Last line >= 78 chars |

### Variant Naming

| Variant | Document | Lines | Target Range | HARD MAX | Orphan | Word Target |
|---------|----------|-------|-------------|----------|--------|-------------|
| 1L | 1-page resume | 1 | 105-111 | 117 | -- | ~13 words |
| 2L | 1-page resume | 2 | 189-205 | 218 | >= 78 | ~23-25 words |

> **Word targets** are approximate first-draft heuristics for prose bullets (~7.9 chars/word). After drafting, always verify with precise char count. Skills dashes: NO word proxy -- use iterative char count only (technical tool lists average ~11 chars/word).

### Bold Width Penalty (COMPILE-VERIFIED)

Bold characters render wider than normal text. Adjust effective char limits accordingly.

**Resume (10pt):** Effective limit = 119 - (0.5 x bold_char_count)
- 0 bold: safe up to 119 chars/line
- 2-4 bold tools (~10-25 bold chars): 107-112 effective --> use 105-111 as default
- 5+ bold tools (~28+ bold chars): ~105 effective --> tighten to 99-105

- 0 bold: safe up to 91 chars/line (HARD MAX 93)
- 2-3 bold tools (~10-18 bold chars): 85-88 effective --> use 83-88 as default
- 5+ bold tools (~28+ bold chars): 83-85 effective --> tighten to 80-85

Practical rule: count bold characters, subtract half from the base limit.

**Per-bullet enforcement protocol:**
1. Write the bullet text (LaTeX source)
2. Strip all markup mentally → count rendered chars
3. If count > HARD MAX → rewrite immediately (do NOT proceed)
4. If multi-line and last line < orphan threshold → rewrite to fill or shorten
5. **Aim for the middle of the range**, not the max. A bullet at 220 rendered chars (resume 2L) is risky — target ~200.

**Orphan rule:** For any multi-line bullet, the last rendered line must fill at least 70% of the line width. If it doesn't, rewrite to either fill the line or shorten to one fewer line.

### Char Verification Protocol (EVERY written element)

For each element you write from scratch or modify (summary, skills dash, tagline, any edited bullet):

1. **DRAFT** -- Use word-count target as initial guess (prose only, NOT skills dashes)
2. **STRIP** -- Remove LaTeX markup (\textbf{}, \ce{}, $..$) to get rendered text
3. **COUNT** -- Count rendered characters precisely. In Claude Code, use the helper: `python3 helpers/char_count.py "bullet text"` or verify a full .tex file: `python3 helpers/char_count.py "$DATA/applications/<FolderName>/file.tex"`
4. **CHECK** -- Compare against target range (use tighter targets from Variant Naming table, not HARD MAX)
5. **FIX** -- If OVER and attempts < 3: rewrite/trim, go to step 2
6. **FLAG** -- If OVER after 3 attempts: add `% OVER LIMIT: [N] chars, target [M]` LaTeX comment, move on
7. **PASS** -- If within range: move to next element

**RULE: Never move to the next section with a violation in the current one. Fix first, then proceed.**

---

## Page Fill Budgets

**1-Page Resume (resume.cls, 10pt) — CALIBRATED:**

The budget below was measured by compiling, not estimated. Re-measure if you change
the template's FIXED sections.

| Section | Cost |
|---------|------|
| Header (name, links, contact, location, tagline) | FIXED |
| Summary (3 body lines) | 4 bullet lines |
| Core Skills (3-5 skilldash lines) | free |
| Core Skills (each 2 dash lines beyond 5) | 1 bullet |
| Each position header | ~2 bullet lines |
| Education & Certifications (combined block) | FIXED |

**Variable bullet budget: 22 rendered lines.** Typically 11 x 2L, or 10 x 2L + 2 x 1L.

**Default configuration** (what the template ships with):
- Summary: 3 lines
- Core Skills: 3 groups, 5 dash lines total (2-2-1)
- Experience: 3 positions, 22 rendered bullet lines split ~5-6 / 3-4 / 1-2
- Education & Certifications: combined, 3 lines

**Adjustments:**
- Drop the Summary: +4 bullet lines
- 4th position block: -2 bullet lines (prefer a condensed "Earlier Roles" line, -1)
- Work authorization block: -1 bullet line
- Skills at 13 lines (the default in the upstream kit's 2-page CV): -8 bullet lines. Do not do this.

### Space optimization — fill the page, then stop

The page should be **full but not cramped**. Target 0-2 lines of slack at the bottom.

- **More than 2 lines of slack:** you are under-selling. Promote an unused achievement.
- **Zero slack and still cutting:** correct. Cut the least JD-relevant bullet.
- **Negative slack:** never solve this by shrinking margins, reducing font size, or
  violating the char floors. Those make the page look desperate, and a recruiter
  reads that before they read a word of content.

**The relevance principle:** if it does not fit, it was not relevant enough. A one-page
resume is a forcing function for editorial judgment, not a compression problem. Content
cut for space should be content you would struggle to defend as JD-relevant anyway.
If you are cutting something genuinely strong, the bullet plan was wrong upstream — go
back to Phase 1 and rebalance rather than mangling good content to fit.

**Position header rule:** The position title + date must fit on ONE line. If the title is too long, shorten the title so the date doesn't wrap to a second line. Wrapped dates waste a full vertical line and break visual alignment. Test by compiling — if the date wraps, trim the title.

**Top-of-page rule:** The FIRST bullet of the FIRST position is the most-read line on the document. It must be a 2L carrying a real metric and your strongest JD-relevant claim. Never lead with a 1L — it reads as thin.

**Budget workflow:** The line budget is pre-calculated from your template. Do NOT recalculate. Use the bullet counts above directly. After generation, verify that total bullet rendered lines = 45 (count each bullet's rendered lines and sum).

---

## Experience Bullet Writing Protocol (Experience-File-First)

**DO NOT use pre-written bullets.** Write every bullet FRESH from experience files, reframed for the target JD.

**Required files:** Experience files (all) + achievement_reframing_guide.md + bundle Section 1 (Priority Matrix) + bundle Section 3 (Reframing Map)

**Protocol:**
1. Look up the bullet variant (1L / 2L) and the 22-line page budget
2. Allocate bullet count per position by JD relevance
3. For each position, consult bundle's **Priority Matrix** (Section 1) to rank achievements
4. For each achievement, consult **Achievement Reframing Guide** for role-type-specific framing directives
5. Write the bullet FRESH using target-domain vocabulary from bundle's **Reframing Map** (Section 3)
6. Verify char count per-bullet BEFORE moving to the next bullet
7. After all bullets written: run the **First-Pass Reframing Checklist** (in achievement_reframing_guide.md)

**Reframing during writing (NOT after):** Every bullet should use target-domain vocabulary from the start. Do not write in academic language and then "translate" -- write in target language directly using the Reframing Map. This is the single highest-ROI step: reframing alone moves scores from ~60 to ~85.

**Hybrid JDs (two role types):** Use primary role type's Priority Matrix for achievement ranking. Use secondary role type's Reframing Map for 1-2 bullets that bridge to the secondary domain.

---

## Position Title Format

**Resume -- FLIPPED format (JD theme as bold title, role as subtitle):**
Bold line = JD-customized domain theme (the single most powerful JD customization lever).
Italic subtitle = formal role + institution.

| Position | Bold Line (JD-customizable) | Subtitle |
|----------|-----------------------------|----------|
| Position 1 | [Theme, e.g., "First-Principles Discovery & ML-Accelerated Simulation"] | [Your Role], [Institution] |
| Position 2 | [Theme] ([Notable Award if applicable]) | [Your Role], [Institution] |
| Position 3 | [Theme] ([Fellowship if applicable]) | [Your Role], [Institution 1] & [Institution 2] |
| Internship | [Theme — FIXED] | [Your Role], [Company] | FLIPPED but FIXED |

**If content spills to an extra page (orphan lines):** Fix by shortening VARIABLE content only (summary, skills dashes, experience bullets). Count rendered characters to ensure bullets actually fit their target line count (2L or 3L). A bullet that is "2L" in the budget but renders as 3L due to character overflow is the most common cause of page spill. Before declaring any output done, compile with pdflatex and verify the page count is exactly 1.

**When updating an existing .tex output (not generating from scratch):** Only modify VARIABLE content — summary text, skills group names/dashes, experience bullet text, sub-theme names. Never touch FIXED sections, vspaces, geometry, or cls overrides, even if a critique flags them as improvable. If a critique targets a FIXED section, note it for the next full regeneration instead.

---

## Post-Generation Verification

Run this checklist after compile gate passes, before critique. Also used as Part 7 of critique_framework.md.

Before presenting final output, verify:

- [ ] All mechanical checks pass (chars, orphans, page fill, no submitted, sequences, variants)
- [ ] Em-dash count: max 2 per document (resume or CL). Fellowships items use `. ` not `---`.
- [ ] No -ing analysis endings on bullets ("...advancing the field", "...contributing to Y"). Restructure to end with a concrete result or metric.
- [ ] All content checks pass (ATS, terms, inflation, provenance, pubs, cover letter)
- [ ] All narrative checks pass (scan test, per-position flow, cross-position arc)
- [ ] Company/institution name spelled correctly throughout
- [ ] .tex file has complete preamble (will compile standalone)
- [ ] Date format consistent (Mon YYYY -- Mon YYYY)

---

## Role-Type Decision Tree

| If JD mentions... | Primary profile | Secondary (hybrid) |
|-------------------|----------------|-------------------|
| _[your domain keywords]_ | _[your role type]_ | _[secondary or --]_ |
| _Example: Workday, HCM, absence, payroll integration_ | _Business Analyst (HR Technology)_ | _Workday Functional Consultant_ |
| _Example: PMO, RAID, steering committee, delivery lead_ | _Project / Delivery Manager_ | _Business Analyst (HR Technology)_ |
| _Example: business process framework, tenant, configuration_ | _Workday Functional Consultant_ | _--_ |

**Hybrid resumes:** When a JD spans two role types, merge the two profiles. Primary sets priority matrix; secondary contributes supplementary bullets and keywords.

Customize the decision tree above with your own role types, tools, and domains in `$DATA/config.md`.

---

## Gap Assessment & Bridge Mappings

For each identified gap, assess:
- **Gap description:** What the JD asks for
- **Bridge framing (if available):** Use "methodology transferable to X" or "equivalent experience with Y" -- NEVER "experienced with X" unless directly demonstrated
- **Bridge confidence:** HIGH / MEDIUM / LOW
- **User decision:** Omit or bridge? (User decides per gap)

**Example bridge mappings** (customize for your own tools/methods):
- Tool A → "Custom solvers (Tool B/Tool C; computational methodology transferable to Tool A)" [HIGH]
- Framework A → "Deep learning framework expertise (Framework B; directly transferable to Framework A)" [HIGH]
- Simulation Package A → "Molecular dynamics expertise (Package B; transferable to Package A)" [HIGH]
- Language A → "Scientific computing (Language B, Language C; transferable to Language A)" [MEDIUM]

---

## Content Density Rules

| Format | Bullets | Certifications | Awards |
|--------|---------|---------------|--------|
| 1-page resume | 11 x 2L (22 lines) | All relevant, 1 line | 1-2 |

---

## Files to Upload (by format)

**Files for generation:**
1. `bundle_[role_type].md` — Role-specific generation content (Sections 1-5)
2. `achievement_reframing_guide.md` — Role-type framing directives for all achievements
3. `skills_taxonomy.md` — Full skills inventory for Format C generation
4. `credentials.md` — Certification and engagement portfolio data
5. `resume.cls` — Document class file
6. `resume_template.tex` — Structural template (contains FIXED sections)
7. Experience files from `$DATA/kb/experience/`

**Role type to bundle mapping:**
Bundles live in `$DATA/kb/bundles/`. Map each JD role type to its corresponding bundle file (e.g., `bundle_[role_type].md`).

---

## Consulting Bullet Shape

A research bullet leads with a method. A consulting bullet leads with a decision or an outcome.
Use this order unless the bundle says otherwise:

**[Verb within credit ceiling] + [what] + [scope that proves scale] + [outcome with sourced metric]**

Scope is what separates a credible consulting bullet from a vague one. Prefer concrete scale
markers a reader can picture: entities, countries, sites, users, interfaces, headcount, budget,
duration. "Across 9 country entities" earns more trust than "enterprise-wide".

**Verb ceiling is non-negotiable.** Check the credit level in the experience file before choosing
a verb. See `$DATA/config.md` for the ceiling table. A bullet that upgrades `workstream` to "Led the
programme" is a Tier 1 critique failure, not a stylistic preference.

**Client naming.** Render every client at its recorded naming level. Where a client is
`descriptor` or `blind`, the descriptor still has to carry scale — "a Fortune 500 insurer"
works, "a client" does not.

**Metric honesty.** Programme-level figures must be visibly attributed to the programme.
"Contributed to a programme that cut..." is weaker prose and stronger evidence. Take the
weaker prose.

**Avoid** the three habits that make consulting resumes interchangeable:
1. Responsibility lists with no outcome ("Responsible for stakeholder management")
2. Methodology name-drops with no application ("Utilised Agile methodologies")
3. Unattributed savings figures, which every reviewer discounts to zero
