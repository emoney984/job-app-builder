# Cover Letter Generation — Reference

> CL-specific rules. Read by `/make-cl` and `/edit-resume` (for CL edits).
> Shared rules (provenance, anti-fabrication, LaTeX notation): `CLAUDE.md`

---

## CL Format Rules

- Cover letter with resume: 1 page (250-300 words)
- Full package: Resume + CL = 2 pages

---

## Institution Type Detection

> **Inherited from upstream.** The National Lab and Academic paths come from claude-resume-kit, which
> targeted researchers. This fork's role types are all Industry, so `/make-cl` should only ever detect
> Industry here. The other two paths are kept, unmaintained, for anyone forking back toward research roles.

- **Industry:** Any company (manufacturing, tech, consulting, energy, etc.)
- **National Lab:** DOE labs, national research facilities, government lab fellowships
- **Academic:** University postdoc or faculty positions

---

## INDUSTRY Cover Letter (250-300 words, 4 paragraphs)

Matches the four GENERATE blocks in `templates/coverletter_template.tex`.

**P1 — HOOK:** A specific, verified thing about this employer (programme, platform decision, practice area, client win, published case study) + the position. Open with their work, not a generic opener. Minimize jargon for HR readers.

**P2 — CURRENT ROLE:** The engagement most relevant to this JD, translated to business value. 2-3 quantified claims at most. Mirror JD terms. The verb must sit within the recorded credit level.

**P3 — EARLIER ROLES:** The through-line that makes the trajectory fit this JD. Quantify, but do not restate resume bullets in prose. Keep it shorter than P2. If pivoting domains, frame what the new role enables, not what the old one lacked.

**P4 — CLOSE:** Why this employer specifically, tied back to the P1 hook, + an active call to action. 2-3 sentences.

---

## NATIONAL LAB Cover Letter (350-450 words, 4 paragraphs) (inherited from upstream, unmaintained)

**P1 — HOOK:** Mission alignment + practice/division + position. Reference a specific practice area, named client win, or published case study. Domain vocabulary OK.

**P2 — CURRENT POSITION:** Current work with mission framing. Theory-experiment bridge. HPC scale. Collaborative tone.

**P3 — PRIOR WORK:** Transferable methodology arc. Custom tools → ML infrastructure. International collaboration. Quantify.

**P4 — CLOSING:** Programmatic vision + collaboration offer + seminar availability. Lab vocabulary: "thrust area," "programmatic direction."

---

## ACADEMIC Cover Letter (350-450 postdoc, 450-650 faculty; 4 paragraphs) (inherited from upstream, unmaintained)

**P1 — HOOK:** Connection to a specific transformation programme, platform decision, or stated strategic priority + your identity + position. Name the programme or the executive who announced it.

**P2 — CURRENT RESEARCH:** Current position with field-context framing (use significance files if available). Future direction: 1-2 sentences MANDATORY.

**P3 — PRIOR FOUNDATION:** Transferable methodology + collaboration + mentorship. Faculty: departmental fit narrative.

**P4 — CLOSING:** Forward-looking + name 2-3 faculty for collaboration. Postdoc: "contribute to your research program." Faculty: "build independent research program complementing..."

---

## Universal CL Rules

- Open with a specific reference to their work — avoid generic openers like "I am writing to express my interest"
- Add narrative context the resume cannot — motivation, "why this firm," how you work with clients
- Limit quantified claims to 3-5 per CL
- Credentials woven into body paragraphs, not dumped in closing
- Active call to action in closing — not passive "Thank you for your consideration"
- If pivoting domains: lead with methodology in P1, not apologetic framing
- **A paragraph joins whatever sits in it.** Readers take two engagements in one paragraph as one
  story, even without a linking phrase. When the KB says two engagements must never be linked (one
  could identify the other, or a geographic detail allowed on one is barred on the other), give each
  its own paragraph, or use only one of them in the letter. A resume's separate bullets keep that
  distance; CL prose removes it

---

## Jargon Calibration

- **Industry:** Assume HR reads first. Minimize subfield jargon.
- **National Lab / Academic** (inherited from upstream)**:** Domain expert reads. Use field vocabulary.

---

## Package Reading Rules

- The resume must stand alone — many hiring managers never read the CL
- CL deepens, not introduces — every major CL claim traceable to a resume bullet
- No contradictions between documents
- Resume + CL = 2 pages

---

## CL Hook Verification (MANDATORY)

Before presenting any CL draft to the user, web-search and verify every external reference:
- **Consultancy / SI:** Practice area, named client win, case study → confirm it is publicly disclosed
- **End-user IT org:** Named programme or platform decision → confirm it was publicly announced
- **Industry:** Product name, technology claim, or company news → confirm accuracy

**If verified:** Note source URL in session file Cover Letter Plan.
**If unverified:** Flag as **"UNVERIFIED — please confirm"** in the draft. Never guess client names, programme names, executive names, or dates.

**Your own clients:** the CL is subject to the same Confidentiality Defaults as the resume.
A cover letter is not a private document — it circulates internally. Never name a client above
its recorded level, and never describe an engagement in enough detail to identify a blind client.

---

## CL Anti-Patterns

- No generic opener ("I am writing to express my interest...")
- No defensive framing ("Despite my background in...")
- No credential dump in closing paragraph
- No repeating resume bullets verbatim — CL deepens, doesn't duplicate
- Limit quantified claims to 3-5 per CL
- **Em-dashes in CLs:** Max 2 per document. CLs are prose-heavy and em-dashes compound quickly. Use commas for parenthetical asides, colons for elaborations, periods for new sentences. Paired em-dashes (X --- detail --- Y) should use commas or parentheses instead.
