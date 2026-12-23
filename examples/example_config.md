# Configuration (FICTIONAL EXAMPLE)

> Every skill reads `$DATA/config.md`. This is a worked example for a **fictional** candidate:
> the person, the firms and the clients are invented. Copy the structure, not the content.
> Your real `config.md` lives in your data folder (`$DATA`), never in this repo.

---

## Personal Info

- **Name:** Morgan Ellis
- **Credential suffix:** (none; certifications go on the Certifications line, not after the name)
- **Email:** morgan.ellis@example.com
- **Phone:** +1 (555) 010-2468
- **Location:** Chicago, IL
- **LinkedIn:** https://example.com/linkedin/morgan-ellis
- **Website / portfolio:** (none)

---

## Document Preferences

- **Resume pages:** 1 (hard constraint)
- **Bullet budget:** 22 rendered lines with 3 position headers (calibrated by compiling, not estimated)
- **Resume bullet variant:** 2L default; 1L only to hit the budget exactly
- **Skills config:** 2-2-1 (5 dash lines, 3 groups). 5 lines are free; beyond that each 2 cost a bullet
- **Positions shown:** 3 (Fennmoor Senior Consultant, Fennmoor Consultant, Northgate Freight)

---

## Confidentiality Defaults

**Read before every generation.** Sets how clients may be described in output.

- **Default naming level when unspecified:** `descriptor`
- **Current employer nameable:** Yes (Fennmoor Partners)

| Client / Employer | Naming level | Public rendering | Notes |
|-------------------|--------------|------------------|-------|
| Fennmoor Partners | named | "Fennmoor Partners" | Employer, not client |
| Northgate Freight | named | "Northgate Freight" | Employer, not client |
| Retail client (Workday HCM) | descriptor | "a Fortune 500 specialty retailer" | Carries scale without naming. Never add the HQ city |
| Health insurer (claims intake) | descriptor | "a regional health insurer" | Never the state; with "regional" it would identify the client |
| State agency (case management) | blind | "a large public-sector client" | Government NDA. No agency type, no state, no programme name |

**Rule:** none of these get upgraded to a named client, in the resume or the cover letter.

---

## Provenance Flags

Credit level and metric source for every claim the skills might reach for.

| Item | Credit | Metric source | Correct Framing |
|------|--------|---------------|-----------------|
| Retailer: Core HCM + Absence workstream | workstream | — | "Delivered the Core HCM and Absence workstream of…". Never "led the Workday implementation" |
| Retailer: 14 countries, ~38,000 employees | — | programme-level, client-reported | Always attributed to the programme. "Approximately 38,000" |
| Retailer: 312 requirements, 41 gaps closed by configuration | workstream | measured | State plainly |
| Retailer: Absence UAT, 420 scripts, 3 cycles | led | measured | "Led" permitted for Absence UAT only |
| Retailer: team | led | measured | **2 direct reports + 3 matrixed offshore testers.** Never "led a team of 5" |
| Retailer: defects 46 → 5 | co-led | measured | With the integration lead. "Partnered with…", never "Drove" |
| Insurer: 27 L3 processes mapped | contributor | measured | Produced under an engagement manager |
| Insurer: 18% intake cycle-time cut | contributor | **client-reported, programme-level** | "The client reported…". Never "cut cycle time 18%" as Morgan's own result |
| Public sector: PMO stand-up | co-led | — | With the engagement manager. Never "set up the PMO" alone |
| Public sector: 140-item RAID, 9-member steering committee | co-led | measured | Safe scope figures |
| Practice: Jira requirements template, 4 teams | led | measured | Adoption counted from practice records |
| Northgate: ~30% fewer invoice exceptions | led | **estimate** | Always "approximately"; source is monthly exception reports, not a controlled measure |

**Verb ceiling by credit level:**

| Credit | Permitted verbs | Forbidden |
|--------|----------------|-----------|
| `led` | Led, Owned, Directed, Drove, Designed, Built | — |
| `co-led` | Co-led, Partnered to, Jointly delivered | Led, Owned, Drove |
| `workstream` | Delivered, Managed, Ran, Implemented | Led (of the whole programme) |
| `contributor` | Contributed to, Supported, Produced, Analysed | Led, Owned, Delivered, Drove |

---

## KB Corrections Log

Verified errors to never re-introduce. Add entries as you catch mistakes.

| Correction | Details |
|-----------|---------|
| Defect figure | 46 → 5 is sev-1 **and** sev-2 combined, not sev-1 alone |
| Go-live scope | 14 countries at go-live; the 17-country figure in early decks included a later wave Morgan was not on |

---

## Role Types

Each gets a bundle during `/setup-build-kb`.

| Role Name | Target Employers | Tier | Bundle File |
|-----------|-----------------|------|-------------|
| Business Analyst (HR Technology) | In-house HR / people-technology teams | 1 | `bundle_ba_hrtech.md` |
| Workday Functional Consultant | Workday partners, consultancies | 1 | `bundle_workday_functional.md` |
| Project / Delivery Manager | PMOs, consultancies | 2 | `bundle_delivery_pm.md` |

**Tier guide:** 1 = strongest evidence, full portfolio | 2 = strong with targeted emphasis | 3 = viable with careful framing

---

## Role-Type Decision Tree

| If JD mentions... | Primary profile | Secondary (hybrid) |
|-------------------|----------------|-------------------|
| business analyst, requirements, HRIS, people technology | Business Analyst (HR Technology) | Workday Functional Consultant |
| Workday, HCM configuration, business processes, tenant | Workday Functional Consultant | Business Analyst (HR Technology) |
| PMO, RAID, steering committee, delivery lead | Project / Delivery Manager | Business Analyst (HR Technology) |

---

## FIXED Sections

Copied verbatim every time; never modified during generation.

- Header block (name, contact, links)
- Education
- Certifications list (the **order** is generated per JD; the list is fixed)

## Education (FIXED)

- **Lakeshore State University** — B.S. Information Systems, 2015–2019

## Certifications (FIXED list, GENERATED order)

| Credential | Body | Year | Status |
|-----------|------|------|--------|
| Certified Business Analysis Professional (CBAP) | IIBA | 2023 | Active |
| Workday Core HCM certification | Workday | 2022 | Active |
| Professional Scrum Master I (PSM I) | Scrum.org | 2021 | Active (no expiry) |
| PMI Agile Certified Practitioner (PMI-ACP) | PMI | 2020 | **Lapsed 2023**: list as lapsed or omit, never as held |

---

## Output Rules

- **Resume package:** 1-page resume + 1-page cover letter
- **Output .tex files ONLY**: the user compiles locally
