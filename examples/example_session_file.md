# Session: Ashgrove Group Senior Business Analyst, HR Technology (Workday) (FICTIONAL EXAMPLE)

> A worked example of the session file `/make-resume` writes in Phase 0-1 and keeps updating through
> `/make-cl`, `/critique` and `/edit-resume`. Candidate, employers, clients and Ashgrove Group are invented.
> The finished outputs are `output/e2e_ashgrove_seniorba_resume.tex` and `output/e2e_ashgrove_seniorba_cover_letter.tex`.

## JD Info
- **File:** $DATA/jds/ashgrove_senior_ba_hrtech.txt (copy in `examples/example_jd.txt`)
- **Role:** Senior Business Analyst, HR Technology (Workday), Req ID AG-2026-117
- **Company:** Ashgrove Group (multi-brand consumer goods, 22,000 employees, North America and Europe)
- **Bundle:** `bundle_ba_hrtech.md` (copy in `examples/bundles/example_bundle.md`)
- **Format:** 1-page resume (resume.cls) + 1-page cover letter
- **Salary/Details:** $105k-$130k, Chicago hybrid (3 days in office)

## JD Analysis
### Requirements
| # | Requirement | Match | Evidence |
|---|-------------|-------|----------|
| 1 | 5+ years BA on HR tech or ERP implementations | Direct | 7+ years: Northgate (NetSuite), Fennmoor (Workday, case management) |
| 2 | Hands-on Workday HCM, Core HCM required | Direct | RET-4: Core HCM and Absence workstream, 14-country go-live |
| 3 | Requirements elicitation, fit-gap, process mapping | Direct | RET-1 (fit-gap), PUB-3 (workshops), HLT-1 (process maps) |
| 4 | UAT planning and execution, defect triage | Direct | RET-2 (Absence UAT), RET-3 (defect triage) |
| 5 | Offshore or partner delivery teams | Direct | RET-2: 3 matrixed offshore testers |
| 6 | Stakeholder management with HR and finance leaders | Bridge (medium) | Business sign-off on UAT; NGF-1 worked with finance. No named HR-leader stakeholder in the KB |
| 7 | Jira and Confluence | Direct | PUB-2 (Jira template) |
| P1 | Workday certification | Direct | Workday Core HCM (2022) |
| P2 | CBAP | Direct | CBAP (IIBA, 2023) |
| P3 | Multi-country rollout | Direct | RET-4: 14 countries |
| P4 | SQL for data validation | Direct | PUB-4 (SQL reconciliation), NGF-2 (SQL reports) |
| P5 | Scrum or Kanban | Direct | PSM I; skills line only, no bullet |

### ATS Keywords
- **Domain:** Workday HCM, Core HCM, Absence, Benefits, Compensation, payroll integration, HR technology
- **Methods:** requirements elicitation, fit-gap analysis, BPMN, RACI, UAT, defect triage, cutover readiness, hypercare
- **Tools:** Jira, Confluence, SQL
- **Soft Skills:** stakeholder management, steering group reporting, business readiness, training inputs

### Gap Assessment
- **Direct:** Workday Core HCM and Absence, fit-gap, UAT, offshore coordination, multi-country, CBAP, Workday cert
- **Bridge:** HR-leader stakeholder management (medium: UAT business sign-off, not a named HR director); steering reporting (PUB-1 runs a steering pack, but on a public-sector programme)
- **Gap:** Benefits and Compensation modules (peer workstreams on the retailer programme, never Morgan's). Do not imply them. Hypercare: no evidence in the KB

## Company Context
- **Mission:** Run HR systems for a multi-brand group from one Workday tenant
- **This role:** Lead BA for an 18-month roadmap: Benefits and Compensation onto Workday, absence harmonised across 9 countries. Success = requirements that survive UAT and payroll interfaces that work at go-live
- **Culture:** In-house team working with a configuration team and integration partners; hybrid
- **"Why them" angle:** The absence harmonisation is the same problem RET-3 solved: country absence rules that payroll providers read differently

## Framing Strategy
- **Lead narrative:** Owns a functional slice from fit-gap through UAT to go-live, and is clear about where the slice ends
- **Reframing map:** "workstream" → "Core HCM and Absence"; "triage" → "defect triage"; "steering pack" → "steering committee reporting"
- **Emphasize:** fit-gap closed by configuration (the JD says "configuration over customisation"), Absence UAT, payroll defects
- **Downplay:** the insurer engagement (process redesign, not HR tech); public-sector PMO
- **CL hooks:** Benefits/Compensation move + 9-country absence harmonisation; RET-3 as the bridge
- **User directives:** none

## Critique Context (captured in Phase 0, used in /critique)
- **Reviewer persona:** HRIS or People Technology manager who has run a Workday deployment. Knows that "took Workday live" is a programme claim and checks whose slice was whose
- **Competitive landscape:** In-house Workday analysts with Benefits module experience. Morgan's edge is UAT and payroll-defect work; the gap is Benefits/Compensation
- **Domain vocabulary:** business process framework, tenant, EIB, Studio integrations, absence plans, time-off plans, leave of absence

## Cover Letter Plan
- **Institution type:** Industry
- **Paragraph count:** 4 paragraphs, 250-300 words
- **P1 hook:** the 18-month Benefits/Compensation roadmap and 9-country absence harmonisation, from the JD
- **P2-P3 evidence:** P2 = RET-1, RET-2, RET-3 (retailer, descriptor). P3 = PUB-3, PUB-2 (public sector, blind)
- **Domain pivot:** none, same domain
- **Jargon level:** Technical (reader runs Workday)
- **"Why them" hook:** country absence rules vs payroll interfaces (RET-3)
- **RE: line:** `RE: Senior Business Analyst, HR Technology (Workday), Req ID AG-2026-117`, inside `\opening{}`, above the salutation

## Bullet Plan

### Position 1: Senior Consultant, Fennmoor Partners (5 bullets, 9 rendered lines)
| # | ID | Achievement | Variant | Lines | Rationale |
|---|-----|------------|---------|-------|-----------|
| 1 | RET-1 | Fit-gap, 312 requirements, 41 gaps by configuration | 2L | 2 | JD responsibility 2, word for word |
| 2 | RET-2 | Absence UAT, 420 scripts, offshore testers | 2L | 2 | Required qualifications 4 and 5 |
| 3 | RET-3 | Payroll defects 46 → 5 with integration lead | 2L | 2 | JD: "partner with the payroll integration lead". Credit co-led → "Partnered with" |
| 4 | RET-4 | Core HCM and Absence workstream, 14 countries | 2L | 2 | Core HCM required + multi-country. Credit workstream → "Delivered the … workstream of a programme" |
| 5 | HLT-1 | 27 claims-intake processes; client-reported 18% | 1L | 1 | Process mapping. Planned 2L, cut to 1L at the compile gate (see Edit 1) |

### Position 2: Consultant, Fennmoor Partners (4 bullets, 8 rendered lines)
| # | ID | Achievement | Variant | Lines | Rationale |
|---|-----|------------|---------|-------|-----------|
| 1 | PUB-3 | 18 workshops, 260 user stories, traceability | 2L | 2 | Requirements elicitation |
| 2 | PUB-4 | 3 mock conversions, SQL reconciliation, 64 defects | 2L | 2 | Preferred: SQL for data validation |
| 3 | PUB-1 | Co-led PMO stand-up, RAID, steering pack | 2L | 2 | Steering reporting. Credit co-led → "Co-led" |
| 4 | PUB-2 | Jira requirements template, 4 teams | 2L | 2 | Jira (required) |

### Position 3: Business Analyst, Northgate Freight (2 bullets, 4 rendered lines)
| # | ID | Achievement | Variant | Lines | Rationale |
|---|-----|------------|---------|-------|-----------|
| 1 | NGF-1 | NetSuite invoice matching, ~30% fewer exceptions | 2L | 2 | ERP + finance stakeholders. Estimate → "approximately" |
| 2 | NGF-2 | SQL reports for weekly operations review | 2L | 2 | SQL, reporting |

**Budget:** 11 variable bullets, 21 rendered lines (10 x 2L + 1 x 1L) vs target 22. One line short: see Edit 1.

## Output Files
- Resume: `examples/output/e2e_ashgrove_seniorba_resume.tex` (PDF: `examples/example_resume.pdf`)
- Cover Letter: `examples/output/e2e_ashgrove_seniorba_cover_letter.tex` (PDF: `examples/example_cover_letter.pdf`)
- Critique: not included in the example

## Critique Summary
- **Score:** not run for the example
- **Key findings:** --
- **Tier 1 fixes:** --

## Edit History
### Edit 1 (2026-12-23): compile gate
- Changes: the planned 11 x 2L page compiled to 2 pages. The summary had wrapped to a 4th line and the certifications line to a 2nd; both were trimmed, and the page still spilled the Education block. HLT-1, the least relevant bullet for an HR-technology JD, went from 2L to 1L.
- Source: auto-detected (pdflatex page count, `pdftotext -layout`)
- Verification: 1 page, 0 overfull, every bullet's second line checked for orphans

### Edit 2 (2026-12-23): cover letter fingerprint pass
- Changes: "three years at Fennmoor" corrected to five (Jul 2021 start); a stock "stand or fall" construction removed; the close softened from a certainty to "is likely to"
- Source: humanizer + fingerprint checklist
- Verification: 265 words, 0 em dashes, 1 page

## Status
- Phase 0: DONE
- Phase 1: DONE (11 bullets confirmed)
- Phase 2 Resume:
  - Summary: DONE
  - Skills: DONE
  - Position 1 (5 bullets): DONE
  - Position 2 (4 bullets): DONE
  - Position 3 (2 bullets): DONE
  - Compile: DONE
- Cover Letter: DONE
- Critique: PENDING
- **Next:** /critique $DATA/applications/Ashgrove_SeniorBA/session_ashgrove_seniorba.md
