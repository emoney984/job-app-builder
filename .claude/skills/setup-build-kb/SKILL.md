---
description: Synthesize completed extractions into the knowledge base files needed for resume generation
user-invocable: true
---

# /setup-build-kb

**User input:** `$ARGUMENTS`

Parse `$ARGUMENTS`:
- Empty → full build (all phases)
- Phase number (e.g., `3`) → resume from that phase
- "experience" / "bundles" / "skills" / "pubs" / "reframing" / "significance" → run only that component
- "status" → show what's built and what's missing

---

## Startup

1. Read `$DATA/STATUS.md` — check KB Corrections Log
2. Read `$DATA/config.md` — load:
   - Personal Info (positions, institutions, dates)
   - Role Types table (defines which bundles to create)
   - Provenance Flags (propagate to all KB files)
   - Document Preferences (bullet variant defaults)
3. Read `$DATA/knowledge_base/extractions/_INVENTORY.md` — verify extractions exist
4. Scan `$DATA/kb/` to see what's already built

**Pre-flight check:**
- If `_INVENTORY.md` is empty or has no entries: "No extractions found. Run `/setup-extract` first." Stop.
- If fewer than 2 extractions: warn "Only [N] engagement extraction(s) found. KB quality improves with more engagements. Continue anyway?"

Progress: "Found [N] engagement extractions across [M] positions. Config has [K] role types defined."

---

## Phase 1: Build Experience Files

**Goal:** Create one experience file per position, containing all achievements organized for resume generation.

**Read:** All extraction files listed in `_INVENTORY.md`

**For each position** (from `$DATA/config.md` or inferred from extraction metadata):

1. Group extractions by the position they belong to (based on dates, employer, or user clarification)
2. Ask the user to confirm grouping if ambiguous: "I've grouped these engagements under [Position]. Correct?"
3. One position may hold many engagements. Keep engagement boundaries visible inside the file —
   the resume may need to name a specific client, or deliberately blur several into one line.

**Experience file format** (`$DATA/kb/experience/experience_<position_key>.md`):

```markdown
# Experience: [Position Title] — [Employer]
## [Date Range]

### Cross-Position Section
[Brief narrative connecting this position's work to the user's broader trajectory]
[CL framing content — how this position fits the career arc]

---

### Achievement [ID]: [Short Title]
**Source:** [extraction filename]
**Engagement:** [public rendering of the client — NEVER the real name if descriptor/blind]
**Naming level:** [named / descriptor / blind]
**User's credit:** [led / co-led / workstream / contributor]
**Metric provenance:** [measured / client-reported / programme-level / estimate]

**Context:** [1-2 sentences — what problem, why it matters]

**Bullet variants:**
- **2L:** [Full 2-line bullet text — STAR format, ~189-205 rendered characters — the default]
- **1L:** [Condensed 1-line version — ~105-111 rendered characters, for hitting the 22-line budget exactly]

**Key skills:** [comma-separated list of skills this achievement demonstrates]
**ATS keywords:** [domain-specific terms an ATS might scan for]
**Permitted verbs:** [from the credit level — copy from the extraction, do not upgrade]
**Reframing notes:** [how to emphasize different aspects for different role types]

---
[Repeat for each achievement]
```

**Achievement IDs are permanent.** When an incremental build moves an achievement to another
engagement or position, give it a new ID under its new home, and **leave a short pointer at the old
ID** ("MOVED to <new ID> (date)" plus one line on why), rather than renumbering or deleting it. Session
files, critiques and older applications cite IDs, and a renumbered or missing ID silently points them at
the wrong achievement. Add a rule that the old and new IDs never appear on one document. Then grep
`$DATA/kb/` for the old ID and update every live reference (reframing guide, taxonomy, bundles,
significance), so only the pointer and its cross-references keep it.

### >>>>>> MANDATORY STOP — DO NOT PROCEED <<<<<<
Present the experience file(s) — show achievement count per position, total bullet variants.
Ask user to review: "Are the groupings correct? Any achievements missing or misattributed?"
**You MUST wait for the user's explicit text response before continuing.**

---

## Phase 2: Build Skills Taxonomy

**Goal:** Create a categorized inventory of all skills from extractions — functional, delivery,
and stakeholder skills carry equal weight to technical tooling for consulting roles.

**Read:** All extraction files (Skills Demonstrated sections) + experience files from Phase 1

**Build** `$DATA/kb/support/skills_taxonomy.md`:

```markdown
# Skills Taxonomy

## Summary Stats
- Total unique skills: [N]
- Engagements evidencing these skills: [N]
- Certifications: [N]
- Top methods: [ranked list]

## Categories

### [Category 1: Functional & Domain — e.g., Order-to-Cash, Record-to-Report, HCM]
| Skill | Proficiency | Evidence | Resume Weight |
|-------|-----------|----------|---------------|
| [skill] | [expert/proficient/familiar] | [engagement IDs] | [HIGH/MED/LOW] |

### [Category 2: Delivery & Methodology — e.g., Agile/SAFe, RAID, budget management, PMO]
[same table format]

### [Category 3: Business Analysis — e.g., requirements elicitation, fit-gap, process modelling]
[same table format]

### [Category 4: Platforms & Systems — e.g., SAP S/4HANA, Workday, ServiceNow]

### [Category 5: Tools — e.g., Jira, Confluence, Visio, Power BI, SQL]

[Typically 5-7 categories. Do NOT let the tools category dominate — for functional consulting
roles the functional and delivery categories carry more weight with a hiring manager.]
```

**Proficiency levels:**
- **Expert:** Led this across multiple engagements; others came to you for it; could run it solo
- **Proficient:** Used substantially on 2+ engagements; comfortable owning it with support
- **Familiar:** Used on one engagement, or contributed within someone else's design

**Honesty gate:** if the user cannot name the engagement that evidences a proficiency level,
downgrade it. "Familiar" on a resume beats "Expert" that collapses in an interview.

Progress: "Built taxonomy — [N] skills across [M] categories"

---

## Phase 3: Build Credentials & Engagement Portfolio

**Goal:** Structured credential and engagement data for resume generation. This replaces the
publication list an academic curriculum vitae would carry.

**Build** `$DATA/kb/support/credentials.md`:

```markdown
# Credentials & Engagement Portfolio

## Summary
- Certifications held: [N] ([N] active, [N] lapsed)
- Engagements: [N] across [M] sectors
- Platforms: [list]
- Largest programme: [budget / team size / user count]
- Highest stakeholder level: [C-suite / steering committee / director]

## Certifications
| Credential | Body | Year | Status | Resume Weight |
|-----------|------|------|--------|---------------|
| [e.g., PMP] | [PMI] | [year] | active / lapsed / in progress | HIGH/MED/LOW |

**Rules:**
- NEVER list a lapsed certification without marking it lapsed
- NEVER list "in progress" as held
- Vendor training completions are not certifications — list separately if at all

## Engagement Portfolio
| # | Engagement | Naming level | Sector | Systems | Your credit | Scale |
|---|-----------|--------------|--------|---------|-------------|-------|
| 1 | [public rendering ONLY] | named/descriptor/blind | [sector] | [platforms] | led/co-led/workstream/contributor | [users/entities/budget] |

**The `Engagement` column MUST use the public rendering from the extraction, never the real
client name.** This file feeds resume output directly.

## Sector Coverage
| Sector | Engagements | Depth |
|--------|------------|-------|
| [sector] | [N] | deep / working / exposure |

## Platform Coverage
| Platform | Engagements | Modules | Depth |
|----------|------------|---------|-------|
| [platform] | [N] | [modules] | expert / proficient / familiar |
```

Progress: "Credentials — [N] certifications, [M] engagements across [K] sectors"

---

## Phase 4: Build Achievement Reframing Guide

**Goal:** Per-achievement significance lines + framing directives for each role type.

**Read:** Experience files + `$DATA/config.md` Role Types

**Build** `$DATA/kb/support/achievement_reframing_guide.md`:

```markdown
# Achievement Reframing Guide

## How to Use
For each achievement, `Significance:` provides a one-line framing cue.
The role-type table shows how to emphasize/de-emphasize for each target audience.

---

### [Achievement ID]: [Title]
**Significance:** [One sentence — why this matters broadly]

| Role Type | Emphasis | Lead Verb | Framing Angle |
|-----------|----------|-----------|---------------|
| [role 1] | HIGH | Developed | [emphasize X aspect] |
| [role 2] | MEDIUM | Applied | [bridge to Y domain] |
| [role 3] | LOW | -- | [omit or condense] |

**Overclaiming warning:** [if applicable — e.g., "Programme-level saving; do not claim as personal"]
**First-pass checklist:** [ ] Verb matches credit level [ ] Numbers match metric provenance [ ] Client rendered at recorded naming level

---
[Repeat for each achievement]
```

### >>>>>> MANDATORY STOP — DO NOT PROCEED <<<<<<
Present the reframing guide summary — show which achievements are HIGH for which role types.
Ask user: "Does this priority mapping look right for your target roles?"
**You MUST wait for the user's explicit text response before continuing.**

---

## Phase 5: Build Bundles

**Goal:** One bundle per role type from `$DATA/config.md`, with 5 sections each.

**Read:** Experience files + Skills Taxonomy + Reframing Guide + `$DATA/config.md` Role Types

**For each role type**, create `$DATA/kb/bundles/bundle_<role_type>.md`:

```markdown
# Bundle: [Role Type Name]

> Target employers: [from $DATA/config.md]
> Tier: [from $DATA/config.md]

---

## S1: Role Profile & Priority Matrix

**Positioning:** [1-2 sentences — how to position the user for this role type]

### Priority Matrix
| Priority | Achievement IDs | Rationale |
|----------|----------------|-----------|
| HIGH | [IDs] | [why these lead for this role type] |
| MEDIUM | [IDs] | [supporting evidence, bridge topics] |
| LOW | [IDs] | [omit unless budget allows or JD specifically asks] |

---

## S2: Summary Guide

**Headline pattern:** [Role-appropriate headline template]
**Building blocks:** [3-5 phrases that should appear in summaries for this role type]
**Avoid:** [terms/framings that don't fit this audience]

---

## S3: Achievement Reframing Map

[For each HIGH/MEDIUM achievement: which angle to use, which metrics to lead with]

| ID | Default Framing | This Role's Framing | Key Metric |
|----|----------------|--------------------|-----------| 
| [ID] | [generic] | [role-specific angle] | [number to highlight] |

---

## S4: Skills Guide

**Bold items (resume):** [3-5 skills or platforms to bold in Core Skills for this role type]
**Must-include skills:** [skills that MUST appear for ATS match]
**Nice-to-have:** [skills to include if budget allows]
**Omit:** [skills irrelevant to this audience]

---

## S5: Cover Letter Guide

**Institution type:** [Industry] (National Lab / Academic are inherited from upstream and unused in this fork)
**Opening hook pattern:** [template for first paragraph opener]
**Key narrative thread:** [what story to tell across paragraphs]
**"Why them" angle:** [what to research about target employer]
**Avoid:** [CL anti-patterns for this role type]
```

Progress: "Building bundle for [role type] — [N] HIGH priority achievements, [M] bold tools"

---

## Phase 6: Build Significance Research Files

**Goal:** Sector and business context for cover letters — NOT for resume bullets.

**For each position**, create `$DATA/kb/support/significance_<position_key>.md`:

```markdown
# Significance Research: [Position]

> Use in cover letters and summaries — NOT in resume bullet text.
> These provide business context that demonstrates the user understands the client's world.

---

### [Achievement ID]: Business Context
**The business problem:** [What was broken, and what did it cost the client?]
**Why it was hard:** [Legacy constraints, political resistance, regulatory pressure, timeline]
**Why this matters in the sector:** [Industry trend, regulatory driver, competitive pressure]
**Differentiation:** [What the user did that a standard delivery approach would not have]

---
[Repeat for each major achievement worth cover-letter depth]

### Sector Overview: [Industry or Platform Ecosystem]
[2-3 paragraphs of sector context that multiple engagements contribute to]
[Useful for cover letter opening hooks and "why this matters" framing]
```

Progress: "Significance research — [N] achievements with business context, [M] sector overviews"

---

## Final: Status Report

After all phases complete (or after the requested subset), present:

### KB Build Status
| Component | File | Status | Items |
|-----------|------|--------|-------|
| Experience files | `experience/*.md` | [DONE/MISSING] | [N achievements] |
| Skills taxonomy | `support/skills_taxonomy.md` | [DONE/MISSING] | [N skills] |
| Credentials | `support/credentials.md` | [DONE/MISSING] | [N certs, M engagements] |
| Reframing guide | `support/achievement_reframing_guide.md` | [DONE/MISSING] | [N entries] |
| Bundles | `bundles/bundle_*.md` | [DONE/MISSING] | [N bundles] |
| Significance | `support/significance_*.md` | [DONE/MISSING] | [N files] |

### Ready for Generation?
- [ ] At least 1 experience file with 5+ achievements
- [ ] Skills taxonomy with 20+ skills across functional, delivery, and technical categories
- [ ] At least 1 bundle matching a target role type
- [ ] Credentials & engagement portfolio complete
- [ ] Reframing guide covers all achievements
- [ ] Significance files for cover letter depth

If all checked: "Knowledge base is ready. Save a JD to `$DATA/jds/` and run `/make-resume $DATA/jds/<filename>.txt`"
If gaps: "[List what's missing and which phase to re-run]"

### >>>>>> MANDATORY STOP <<<<<<
Present status report. Wait for user confirmation.
**You MUST wait for the user's explicit text response before continuing.**
