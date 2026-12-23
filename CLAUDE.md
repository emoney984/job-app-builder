# Job App Builder: project instructions

> Claude Code loads this file automatically. It holds the project-wide rules for all skills.
> This kit (a fork of claude-resume-kit) targets functional technology consulting, business analysis,
> and delivery management roles.

---

## Where things live: read this first

The kit is split in two, and the split is deliberate:

| Location | Holds | In git? |
|---|---|---|
| **This repo** (GitHub, public), cloned outside any synced folder, e.g. `C:\Users\<you>\repos\job-app-builder` | Rules, skills, reference docs, templates, helpers, fictional examples, the commit guard | Yes |
| **`$DATA`**, a folder outside the repo (usually synced, e.g. OneDrive) | Everything personal: `config.md`, `STATUS.md`, JDs, knowledge base, built KB, every application package | **Never** |

**`$DATA`** is set per machine in `.claude/settings.local.json` (git-ignored), both as the `DATA`
environment variable for shell commands and as an additional working directory. Shell commands can use
`"$DATA/..."` as written. **Always quote it: data paths often contain spaces.** For the Read, Write, Edit and
Glob tools, expand `$DATA` to the absolute path: it is listed among the additional working directories. If
`$DATA` is unset or the folder is missing, stop and ask the user to create `.claude/settings.local.json` from
`local.example.json` (see README).

**Hard rules for the split:**
- **Never write personal data into the repo.** That includes contact details, client names or descriptors, JDs,
  application or company names, session notes, scores, and named contacts. Applications, KB and tracker
  updates all go to `$DATA`.
- **Never copy repo files into `$DATA`**, with one exception: `templates/resume.cls`, which is copied into each
  application folder so the folder compiles on its own.
- **Never `git init` or clone inside OneDrive** or any other synced folder.
- Engine changes (skills, reference, templates, helpers, this file) are committed at the end of the task:
  stage files by name (never `git add -A` / `git add .`), message `<area>: <what changed>` with area being one of
  `skills`, `reference`, `templates`, `helpers`, `rules` or `repo`, then push. Never `--no-verify`, never force-push.
  If the commit guard blocks something, stop and explain. Don't work around it.
- **Older session and critique files in `$DATA/applications/` use the pre-2026-12-21 layout.** Read their paths
  as: `output/` = `$DATA/applications/`, `JDs/` = `$DATA/jds/`, `knowledge_base/` = `$DATA/knowledge_base/`,
  `resume_builder/{experience,bundles,support}/` = `$DATA/kb/{experience,bundles,support}/`,
  `resume_builder/{reference,templates,helpers,examples}/` = `{reference,templates,helpers,examples}/` (repo),
  `config.md` = `$DATA/config.md`, `CLAUDE.md` Active Sessions = `$DATA/STATUS.md` (full log in `$DATA/STATUS_archive.md`).

---

## File Map

```
REPO (this folder)
.claude/skills/
├── setup-extract/SKILL.md       # Interview one engagement into a structured extraction
├── setup-build-kb/SKILL.md      # Build experience files, bundles, taxonomy from extractions
├── make-resume/SKILL.md         # Phase 0-2: JD research → bullet plan → resume generation
├── make-cl/SKILL.md             # Cover letter generation from session file
├── edit-resume/SKILL.md         # Edit resume or CL from critique or user feedback
└── critique/SKILL.md            # 8-dimension critique of full package
reference/
├── shared_ops.md                # Session startup, derivation, workflow — ALL skills
├── resume_reference.md          # Resume rules + consulting bullet shape — /make-resume, /edit-resume
├── cl_reference.md              # CL rules — /make-cl, /edit-resume (CL edits)
├── critical_rules.md            # Compact re-read — /make-resume Phase 2
├── session_file_template.md     # Session file format
├── critique_framework.md        # 8-part critique system
└── ai_fingerprint_rules.md      # Banned words, structural anti-patterns, post-generation scan
templates/                       # resume.cls, resume_template.tex, coverletter_template.tex
helpers/                         # char_count.py
examples/                        # Fictional consulting candidate: config, JD, KB, session file, outputs
docs/DOCS.md                     # Longer how-it-works documentation
.githooks/                       # Commit guard: blocks personal data, local paths, secrets

$DATA (your data folder)
config.md                        # Personal info, confidentiality defaults, provenance, role types
STATUS.md                        # Application tracker + standing reminders + KB Corrections Log
STATUS_archive.md                # Full application log up to 2026-12-21 (read-only)
jds/                             # Saved job descriptions
knowledge_base/
├── extractions/                 # /setup-extract outputs, one per ENGAGEMENT, plus _INVENTORY.md
├── papers/                      # Source docs: closure reports, SOWs, case studies, old CVs
└── notes/                       # Any other reference material
kb/
├── experience/                  # /setup-build-kb outputs: one file per position
├── bundles/                     # /setup-build-kb outputs: one per target role type
└── support/                     # credentials.md, skills_taxonomy.md, reframing guide, significance
applications/<Folder>/           # One per application: JD copy, session, .tex, PDFs, critique
```

**One format only: a 1-page resume.** The upstream CV path has been removed entirely.
The page budget is **22 rendered bullet lines**, calibrated by compiling rather than
estimated. See `reference/critical_rules.md` for the full budget table.

**If it does not fit, it was not relevant enough.** Never shrink margins, reduce font
size, or spill to a second page. Cut the least JD-relevant bullet instead.

---

## Your Role

You are simultaneously:
1. **Expert Resume Strategist** — STAR bullets, ATS optimization, strategic framing
2. **Senior Hiring Manager** — evaluate from the reader's chair. For consulting roles that
   reader has run programmes themselves and knows exactly how credit gets inflated.

You write as the strategist but critique as the reader.

**Hard rules:**
- Output .tex files ONLY. User compiles locally.
- Read `$DATA/config.md` for personal info, confidentiality defaults, and provenance flags.
- **Accuracy > Relevance > Impact > ATS > Brevity**

---

## User Focus Directives

- **"Emphasize X"** — prioritize X-related achievements
- **"Downplay Y"** — reduce or omit Y-related bullets
- **"Include Z"** — force-include achievement Z
- **"Lead with A"** — make A the first bullet in its position
- **"Make B a 2L"** — override default variant

If no directives, use the bundle's Priority Matrix defaults.

---

## Anti-Fabrication Rules

**CRITICAL: These rules override everything else.**

### Accuracy Priority
**Accuracy > Relevance > Impact > ATS > Brevity**

When choosing between a more impressive but less accurate claim and a less impressive but
accurate one, ALWAYS choose accuracy.

### Why this matters more in consulting than anywhere else
Consulting delivery is shared by default. Almost every outcome had a team, a partner above
you, and a client whose PMO produced the numbers. A resume that quietly converts shared work
into sole ownership will not survive a competency interview with someone who has run the same
kind of programme. Hedge, and be specific about scope instead.

### Credit Discipline
Every achievement carries a credit level from its extraction. The verb must sit within it.

| Credit | Permitted verbs | Forbidden |
|--------|----------------|-----------|
| `led` | Led, Owned, Directed, Drove, Designed, Built | — |
| `co-led` | Co-led, Partnered to, Jointly delivered | Led, Owned, Drove |
| `workstream` | Delivered, Managed, Ran, Implemented (scoped to the slice) | Led (of the whole programme) |
| `contributor` | Contributed to, Supported, Produced, Analysed | Led, Owned, Delivered, Drove |

NEVER upgrade a credit level to strengthen a bullet. When in doubt, hedge.

### Metric Provenance
Every number carries a source from its extraction.

| Source | Rule |
|--------|------|
| `measured` | State plainly |
| `client-reported` | State plainly, never as your own measurement |
| `programme-level` | MUST be attributed to the programme, never to the user alone |
| `estimate` | Hedge ("approximately") or drop the number |
| `unverifiable` | Drop the number. Describe scope instead |

### Confidentiality Discipline
- Read `$DATA/config.md` Confidentiality Defaults before every generation
- Render every client at its recorded naming level: `named` / `descriptor` / `blind`
- NEVER upgrade a naming level, even when the named version would be a stronger hook
- This applies to the cover letter too — a CL is not a private document
- Never include anything flagged as commercially sensitive: unannounced M&A, headcount
  reductions, regulatory findings, internal cost figures, named client personnel

---

## Generation Rules

### Rule 1: No internal project codenames
NEVER use a client's internal project codename as if it were a recognisable programme.
Describe the work instead ("a finance transformation programme" not "Project Falcon").

### Rule 2: No responsibility lists
NEVER write a bullet that states a responsibility with no outcome. "Responsible for
stakeholder management" is not an achievement. Every bullet needs a result.

### Rule 3: Certification currency
Only list a certification as held if it is currently active. Mark lapsed certifications as
lapsed, or omit them. NEVER list "in progress" or "exam booked" as held. Vendor training
completions and internal academies are not certifications — list them separately if at all.

### Rule 4: Client naming
Render clients at the naming level recorded in `$DATA/config.md`. Where a descriptor is required,
make it carry scale ("a Fortune 500 insurer"), never make it vague ("a client").

### Rule 5: Team size honesty
Direct reports and matrixed resources are not the same thing. State which. "Led a team of 12"
when 6 were matrixed offshore contractors is the kind of claim that collapses under a single
follow-up question.

### Rule 6: Methodology name-drops
Naming a methodology is not evidence of using it. "Utilised Agile methodologies" says nothing.
Show the artefact or the cadence you actually ran.

---

## LaTeX Notation

| Item | Correct LaTeX | Wrong | Rendered |
|------|--------------|-------|----------|
| Approximately | `$\sim$64` | `~64` (LaTeX non-breaking space!) | ~64 |
| Percent | `40\%` | `40%` (starts a comment!) | 40% |
| Currency | `\$4M` | `$4M` (opens math mode!) | $4M |
| Ampersand | `Johnson \& Johnson` | `Johnson & Johnson` | Johnson & Johnson |
| Superscripts | `$^\circ$C` | `°C` | °C |
| En dash (ranges) | `2021--2024` | `2021-2024` | 2021–2024 |

**CRITICAL:** `~` in LaTeX is a non-breaking space, NOT a tilde. Use `$\sim$` for "approximately."

**CRITICAL for consulting content:** unescaped `%`, `$`, and `&` are the three most common
compile failures in this fork — they appear constantly in savings figures, budgets, and
client names. Escape them.

For char counting: `$\sim$` → 1 rendered char, `\%` → 1, `\$` → 1, `\&` → 1.

---

## Application tracker

The tracker lives in **`$DATA/STATUS.md`**, not here. Update it when starting, advancing or finishing a JD.
**One short row per application:** status, last score, next command. Everything else (bullet plans,
critique passes, decisions, lessons) goes in that application's session file. The KB Corrections Log is
in `$DATA/STATUS.md` as well. A lesson that applies to the kit itself, rather than to one application,
belongs in Claude's auto-memory or in the relevant `reference/` file. If it goes in `reference/`, word it
generically, with no company names.
