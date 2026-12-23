---
description: Extract structured information from a consulting engagement, project, or role into knowledge base extractions
user-invocable: true
---

# /setup-extract

**User input:** `$ARGUMENTS`

Parse `$ARGUMENTS`:
- A file path (CV, project closure report, SOW, case study, performance review, LinkedIn export) → read it, then interview
- Free text describing an engagement → use as the starting material, then interview
- Multiple paths separated by spaces → batch mode (process each sequentially)
- Empty → interview from scratch: "Tell me about one engagement — client or employer, your role, roughly when, and what it delivered."

**The unit of extraction is one ENGAGEMENT** — a client project, an internal programme, or a
distinct phase of a long-running role. Not one job. A three-year role covering four major
programmes is four extractions, and they get grouped back under one position later.

---

## Startup

1. Read `$DATA/STATUS.md` — check KB Corrections Log for known issues
2. Read `$DATA/config.md` — load Personal Info, Confidentiality Defaults, Provenance Flags
3. Read `$DATA/knowledge_base/extractions/_INVENTORY.md` — see what's already extracted, avoid duplicates

If the engagement is already in the inventory:
- Show the existing extraction path
- Ask: "This engagement is already extracted. Re-extract (overwrite) or skip?"
- Wait for user response before proceeding

---

## Phase 1: Establish the Engagement

If a source file was supplied, read it and pull out whatever it already answers.
Then fill the gaps from the user. Do NOT ask what the document already told you.

**Collect:**
1. Client or employer, and whether the client can be named (see Phase 2)
2. Sector and rough organisation size
3. Your job title AND your actual role on the engagement — these are often different
4. Dates (start/end, or "ongoing")
5. Engagement type — implementation, migration, rollout, process redesign, audit,
   package selection, support/AMS, PMO stand-up, integration, decommission
6. Platform / systems / modules in scope
7. Delivery methodology — waterfall, agile, SAFe, hybrid
8. Team shape — total team size, how many reported to you, onshore/offshore split, your reporting line
9. Stakeholder level you personally dealt with — end user, team lead, department head,
   director, C-suite, steering committee, external vendor

Progress: "Reading [source]... [Client], [role], [dates]"

---

## Phase 2: Confidentiality Screen

**Run this BEFORE asking about outcomes.** It sets the language for everything after.

Determine the naming level for this engagement:

| Level | Use when | Renders as |
|-------|----------|-----------|
| `named` | Public case study, logo on your firm's website, or client has agreed | "Coca-Cola Bottling" |
| `descriptor` | NDA covers the name but not the shape of the work | "a Fortune 500 beverage manufacturer" |
| `blind` | Tight NDA, government, or defence | "a large public-sector client" |

Also flag anything that must NEVER appear in output: unannounced M&A, headcount reductions,
regulatory findings, internal cost figures the client treats as confidential, named individuals.

Ask directly:
1. "Can I name this client on your resume, or should it be a descriptor?"
2. "Is there anything about this engagement that's commercially sensitive or under NDA?"

Default to the stricter option when the answer is unclear. Record the level in the extraction —
downstream skills will not upgrade it.

---

## Phase 3: Establish Credit and Scope

This is the part that stops the resume overclaiming. Consulting delivery is shared by
default, so ownership must be established explicitly rather than assumed.

**Ask for each significant piece of work:**
1. "What did you personally own end-to-end, versus contribute to?"
2. "Who else was on it — were you leading, co-leading, or executing someone else's plan?"
3. "Did you own the client relationship for this, or did a partner/director?"
4. "Was anyone reporting to you? How many, and were they yours or matrixed?"

**Ask about every number the user offers:**
5. "Where does that figure come from — did you measure it, did the client's PMO report it,
   or is it an estimate?"
6. "Was that outcome attributable to your workstream, or to the programme overall?"

### Credit levels

| Level | Meaning | Permitted verbs |
|-------|---------|----------------|
| `led` | You owned it end-to-end, decisions were yours | Led, Owned, Directed, Drove, Designed, Built |
| `co-led` | Shared ownership with a named peer | Co-led, Partnered to, Jointly delivered |
| `workstream` | You owned a defined slice of a larger programme | Delivered, Managed, Ran, Implemented (scoped to the slice) |
| `contributor` | You executed within someone else's design | Contributed to, Supported, Produced, Analysed |

### Metric provenance

| Source | Framing rule |
|--------|-------------|
| `measured` | State plainly. "Cut invoice cycle time 40%." |
| `client-reported` | State plainly, but never as a personal measurement |
| `programme-level` | MUST be attributed to the programme, never to the user alone |
| `estimate` | Hedge: "approximately", "on the order of" — or drop the number |
| `unverifiable` | Drop the number. Describe scope instead. |

### >>>>>> MANDATORY STOP — DO NOT PROCEED <<<<<<
Present your understanding of the engagement, the confidentiality level, and the credit
split as you understand it. Ask the questions above.
**You MUST wait for the user's explicit text response before continuing.**

---

## Phase 4: Write Extraction

Create the extraction file at `$DATA/knowledge_base/extractions/<client_or_descriptor>_<year>_<2-3_word_descriptor>.md`

**Naming convention:** lowercase with underscores. Use the descriptor, not the real client
name, if the confidentiality level is `descriptor` or `blind` — the filename shows up in
directory listings and screen shares.
- Examples: `globalbev_2024_s4hana_rollout.md`, `natl_insurer_2023_pmo_standup.md`

**Extraction format:**

```markdown
# [Engagement Name — descriptive, not the client's internal project codename]

## Metadata
- **Client:** [real name — this file is local only]
- **Naming level:** named | descriptor | blind
- **Public rendering:** [exactly how this client may be described in output]
- **Sector:** [industry] | **Size:** [revenue / headcount / user count]
- **Your title:** [formal job title]
- **Your role:** [what you actually did on this engagement]
- **Dates:** [start] – [end]
- **Engagement type:** [implementation / migration / redesign / ...]
- **Methodology:** [waterfall / agile / SAFe / hybrid]

## Scope & Systems
- **Platforms/systems:** [SAP S/4HANA, Workday, ServiceNow, Salesforce, ...]
- **Modules/functional areas:** [FI/CO, OTC, P2P, HCM, ...]
- **Geographies / entities / sites:** [number and named regions]
- **Users affected:** [count]
- **Integrations:** [systems touched]
- **Budget / duration:** [only if the user may disclose it]

## Team & Stakeholders
- **Total programme team:** [N]
- **Your direct reports:** [N — specify direct vs matrixed]
- **Your reporting line:** [who you reported to, their level]
- **Stakeholder level engaged:** [highest level you personally dealt with]
- **Vendors/partners:** [SI, software vendor, offshore partner]

## Deliverables
[What artefacts you personally produced. This is the evidence base for BA/PM skill claims.]
- [e.g., "Fit-gap analysis across 6 OTC sub-processes, 140 requirements"]
- [e.g., "Target operating model for post-merger finance function"]
- [e.g., "UAT strategy and 300-script test pack"]

## Outcomes
[Number each. Record credit and metric provenance for EVERY entry — no exceptions.]
1. **[Outcome]** — [number if any]
   - Credit: [led | co-led | workstream | contributor]
   - Metric source: [measured | client-reported | programme-level | estimate | unverifiable]
   - Attribution: [your workstream | whole programme]
2. [...]

## Complications & Recovery
[Consulting-specific and highly persuasive. Scope creep handled, a red project recovered,
a stalled decision unblocked, a vendor dispute resolved, a failed go-live rescued.]
- **Situation:** [what went wrong]
- **Your action:** [what you specifically did]
- **Result:** [outcome, with credit level]

## Skills Demonstrated
- **Functional:** [process areas, module config, requirements, process design]
- **Delivery:** [planning, RAID, budget, governance, resource management]
- **Stakeholder:** [workshop facilitation, exec reporting, conflict resolution, change mgmt]
- **Technical:** [tools — Jira, Blueworks, SQL, Visio, Power BI — be honest about depth]
- **ATS keywords:** [terms a recruiter or ATS would scan for]

## Provenance Notes
- **Confidentiality:** [naming level + anything that must never appear]
- **Safe to claim unhedged:** [what the user genuinely owned]
- **Needs hedging:** [shared work — and the verb to use instead]
- **Do NOT claim:** [other people's outcomes, programme figures as personal, sensitive detail]

## Resume Bullet Seeds
[3-5 draft bullets in STAR format. Seeds, not final text.]
[Verb MUST match the credit level table. Numbers MUST match metric provenance.]
[Client MUST be rendered at the recorded naming level.]
1. [Verb] + [what was done] + [scope] + [outcome]
2. [...]
```

Save the file. Show the user the complete extraction.

Progress: "Writing extraction for [engagement]... [N] outcomes, [M] bullet seeds"

---

## Phase 5: Update Inventory

Read and update `$DATA/knowledge_base/extractions/_INVENTORY.md`. Add a row:

```
| [filename] | [engagement] | [naming level] | [your role] | [credit high-water mark] | [systems] | [date extracted] |
```

Present the updated inventory entry to the user.

---

## Phase 6: Next Steps

After extraction is complete, present:

1. **Extraction summary:** [N] outcomes, [M] deliverables, [K] bullet seeds
2. **Provenance flags:** confidentiality level, anything needing hedged verbs
3. **Coverage check:** which of your target role types this engagement gives evidence for
4. **Suggested next action:**
   - More engagements: "Run `/setup-extract` for the next one"
   - Enough coverage: "Run `/setup-build-kb` to synthesise into experience files and bundles"

**Coverage guidance:** aim for 6-10 extractions spanning your last 3-4 roles. Each target
role type in `$DATA/config.md` needs at least 3 engagements with strong evidence, or its bundle
will be thin.

### >>>>>> MANDATORY STOP <<<<<<
Present extraction summary. Wait for user feedback or next engagement.
**You MUST wait for the user's explicit text response before continuing.**

---

## Batch Mode

If `$ARGUMENTS` contains multiple file paths or describes several engagements:
1. Process each through Phases 1-5 sequentially
2. Run the Phase 2 confidentiality screen for ALL engagements at once (grouped)
3. Ask Phase 3 credit questions for ALL engagements at once, before writing any extraction
4. After all extractions: present combined inventory update and coverage summary
5. Single STOP at the end (not per engagement)
