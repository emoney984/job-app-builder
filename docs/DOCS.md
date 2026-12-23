# Documentation

How Job App Builder works. For setup and the quick overview, see [README.md](../README.md). The rules Claude
follows on every task are in [CLAUDE.md](../CLAUDE.md).

---

## Architecture

The kit is split in two. **The repo** holds rules, skills, reference docs, templates, helpers and the
fictional examples, and it is versioned in git. **The data folder (`$DATA`)** holds everything personal:
`config.md`, the `STATUS.md` tracker, JDs, the knowledge base, the built KB and every application. It lives
outside the repo, ideally in a synced folder for backup, and it never enters git.

```
repo/                                    $DATA/
├── CLAUDE.md        rules (auto-loaded)  ├── config.md        personal config
├── .claude/skills/  6 skills             ├── STATUS.md        application tracker
├── reference/       generation rules     ├── jds/             job descriptions
├── templates/       LaTeX class + tex    ├── knowledge_base/  extractions, source docs, notes
├── helpers/         char_count.py        ├── kb/              experience, bundles, support
├── examples/        fictional example    └── applications/    one folder per application
└── .githooks/       commit guard
```

---

## The knowledge base

Building it is a one-off job, and it is where the accuracy comes from. Each later application only reads it.

### 1. Extractions (`/setup-extract`)

One file per **engagement**, not per job: a consultant with one employer may have six extractions under one
position. `/setup-extract` interviews you about the engagement, or reads a source document first (a closure
report, SOW, case study, performance review or old CV) and then fills the gaps. Each extraction records:

- **Metadata and scope:** client, sector, dates, systems, modules, programme size
- **Team and stakeholders:** direct reports and matrixed resources kept apart, plus who you reported to
- **Outcomes**, each with a **credit level** and a **metric source** (below)
- **Complications and recovery:** what went wrong and what you did about it, which is the best interview material
- **Provenance notes:** which claims are safe, which need hedging, which figures must never be used
- **Bullet seeds:** first drafts for the resume

See [examples/extractions/example_extraction.md](../examples/extractions/example_extraction.md).

### 2. The built KB (`/setup-build-kb`)

`/setup-build-kb` turns extractions into the files generation reads:

| File | What it holds |
|---|---|
| `kb/experience/experience_<position>.md` | One per position. Every achievement with a stable ID (e.g. `RET-1`), its engagement, naming level, credit, metric source, a **2-line** and a **1-line** bullet variant (both character-counted), permitted verbs and reframing notes |
| `kb/bundles/bundle_<role_type>.md` | One per target role type in `config.md`. S1 priority matrix (HIGH / MEDIUM / LOW per achievement), S2 summary guide, S3 reframing map, S4 skills guide, S5 cover letter guide |
| `kb/support/skills_taxonomy.md` | Skills by category, each with a proficiency level and the engagements that evidence it |
| `kb/support/credentials.md` | Certifications (active / lapsed) and the engagement portfolio, with clients at their public rendering only |
| `kb/support/achievement_reframing_guide.md` | Per achievement: a one-line significance, emphasis by role type, overclaiming warnings |
| `kb/support/significance_<position>.md` | Business and sector context for cover letters, never pasted into bullets |

Achievement IDs are permanent. If an achievement moves or is superseded, the old ID stays as a pointer, so
session files that cite it still resolve.

---

## Accuracy rules

These come first in the priority order **Accuracy > Relevance > Impact > ATS > Brevity**. The skills read
them from `config.md` and the KB before every generation, and `/critique` checks them again.

### Credit levels

| Credit | Meaning | Verbs allowed |
|---|---|---|
| `led` | You owned it | Led, Owned, Directed, Designed, Built |
| `co-led` | Shared ownership with a named peer | Co-led, Partnered to, Jointly delivered |
| `workstream` | You ran one slice of a larger programme | Delivered, Managed, Ran (scoped to the slice) |
| `contributor` | You did part of the work inside someone else's lead | Contributed to, Supported, Produced, Analysed |

### Metric sources

| Source | How it appears |
|---|---|
| `measured` | Stated plainly |
| `client-reported` | Stated as the client's figure ("the client reported…") |
| `programme-level` | Attributed to the programme, never to you alone |
| `estimate` | Hedged ("approximately") or dropped |
| `unverifiable` | Dropped; the bullet describes scope instead |

### Client naming levels

`config.md` sets each client to `named`, `descriptor` ("a Fortune 500 specialty retailer") or `blind`
("a large public-sector client"). Generation never moves a client to a more identifying level, and a
descriptor must carry scale rather than say "a client". The same applies to cover letters. Commercially
sensitive details are never used: unannounced deals, headcount cuts, regulatory findings, internal costs,
named client staff.

### KB Corrections Log

When a figure or attribution turns out to be wrong, it goes in the log in `config.md` (and `STATUS.md`). Every
generation reads the log, so a corrected error does not come back.

---

## The page

**One format: a 1-page A4 resume** built with `templates/resume.cls`, plus a 1-page cover letter (`moderncv`).

- **Budget: 22 rendered bullet lines** with a 3-line summary, up to 5 skill lines, 3 position headers and a
  combined Education & Certifications block. That is 11 two-line bullets, or 10 two-line and 2 one-line.
- **Bullets are sized by character count.** A 2-line bullet is 189-205 rendered characters and a 1-line bullet
  105-111. `helpers/char_count.py` checks them.
- **The compile is the final check.** Other elements can wrap without warning: the summary, the tagline, a
  skill line or the certifications line. The skills compile every build and read the PDF with
  `pdftotext -layout` to see which element gained a line. In the shipped example, the planned 22 lines spilled
  onto a second page and one bullet went down to its 1-line variant (see the example session file's Edit 1).
- **If it does not fit, it was not relevant enough.** Margins and font size are never changed. The least
  relevant bullet is cut or shortened.
- **FLIPPED position headers.** The bold line under each position is a JD-specific theme. The formal title and
  employer sit in italics underneath. It is the strongest tailoring lever on the page.

---

## Generating an application

### Session files

Every JD gets a session file, `$DATA/applications/<Folder>/session_<name>.md`, holding the JD analysis
(requirements matched as Direct / Bridge / Gap), ATS keywords, company context, framing strategy, critique
context, the cover letter plan, the bullet plan, the edit history and a status block with the next command.
Every skill reads and updates it, so work survives `/clear` and interruptions. See
[examples/example_session_file.md](../examples/example_session_file.md).

### The sessions

Use a separate Claude Code session (or `/clear`) for each step. The critique in particular needs fresh eyes, not
the context that wrote the resume.

```
/make-resume "$DATA/jds/job.txt"     → research, bullet plan (you confirm), resume .tex, compile check
/clear
/make-cl "<session file>"            → cover letter .tex
/clear
/critique "<session file>"           → critique .md with a score out of 100
/clear
/edit-resume "<session file>"        → apply critique fixes or your own edits
```

### The critique

`/critique` reads the package as the people who will read it:
1. **Domain-specialist lens:** reviewer persona, gap analysis, competitive landscape
2. **Five readers:** ATS, recruiter (10 seconds), HR (30 seconds), hiring manager (2 minutes), technical reviewer (10 minutes)
3. **Eight weighted dimensions**, scored out of 100
4. **Interview likelihood** per reader
5. **Tiered improvements**, ranked by point impact
6. **Interview bridge points:** what each line will be asked about
7. **Cover letter checks:** anti-patterns, tailoring, ATS terms, structure, consistency with the resume
8. **Post-generation verification**, including the AI-fingerprint scan in `reference/ai_fingerprint_rules.md`

---

## Customisation

### `$DATA/config.md`

Start from [examples/example_config.md](../examples/example_config.md).

| Section | What it controls |
|---|---|
| **Personal Info** | Name, contact details and links on every output |
| **Document Preferences** | Page budget, default bullet variants, skills layout |
| **Confidentiality Defaults** | Naming level and public rendering for every client and employer |
| **Provenance Flags** | Credit level, metric source and safe framing for each claim |
| **KB Corrections Log** | Errors never to re-introduce |
| **Role Types** | Target audiences, their tier and their bundle file |
| **Role-Type Decision Tree** | Which JD terms point to which role type |
| **FIXED Sections, Education, Certifications** | Content that never changes per JD; certification order is chosen per JD |
| **Output Rules** | Package format and constraints |

### Templates and reference docs

| File | What you would change |
|---|---|
| `templates/resume.cls`, `*.tex` | Fonts, colours, section order, FIXED content |
| `reference/resume_reference.md` | Bullet shape, page budgets, character limits |
| `reference/critical_rules.md` | The compact rule table re-read during generation |
| `reference/cl_reference.md` | Cover letter structure and word counts |
| `reference/critique_framework.md` | Critique dimensions and weights |
| `reference/ai_fingerprint_rules.md` | Banned words and structural tells |
| `reference/shared_ops.md` | Session start-up, file naming, workflow |
| `.claude/skills/<name>/SKILL.md` | The skills themselves: stop points, research depth, phases |

If you change the template's geometry, re-measure the budgets by compiling. Do not trust the numbers above
after a layout change.

Some reference files still carry the upstream kit's National Lab and Academic cover letter paths. They are
labelled as inherited and are not used by this fork's role types.

---

## FAQ

**Do I need to know LaTeX?**
No. Claude writes the `.tex` files and compiles them. You need a TeX distribution installed so `pdflatex` runs.

**How many engagements should I extract?**
Every engagement you would want to talk about in an interview. Five well-extracted engagements beat twenty thin
ones. The extraction interview asks for credit and provenance on each outcome, so it takes a while: that is the point.

**Can I use it for roles outside consulting?**
Yes. Role types are defined in `config.md`, and each gets its own bundle. The credit and provenance rules are
useful anywhere work is shared.

**What if my engagements are confidential?**
Set each client's naming level in `config.md`. Generation renders them at that level everywhere, and the commit
guard keeps your real client names out of git once you list them in `local.json`.

**How do I add a new engagement later?**
Run `/setup-extract` for it, then `/setup-build-kb` to add it to the KB. Existing session files are not affected.

**Can several people share the kit?**
Each person needs their own clone, data folder, `config.md` and knowledge base. The rules are shared; the content
is personal.

**Which Claude model should I use?**
The most capable one you have. The skills have many steps and gates, and smaller models tend to skip them.
