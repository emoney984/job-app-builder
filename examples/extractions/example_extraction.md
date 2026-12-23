# Workday HCM Global Implementation for a Specialty Retailer (FICTIONAL EXAMPLE)

> Output of `/setup-extract` for one **engagement**. The candidate, firm and client are invented.
> The real file would live in `$DATA/knowledge_base/extractions/`, named after the descriptor
> (e.g. `retailer_2023_workday_hcm.md`), never after the real client.

## Metadata
- **Client:** [real client name: local file only]
- **Naming level:** descriptor
- **Public rendering:** "a Fortune 500 specialty retailer"
- **Sector:** Retail | **Size:** Fortune 500; ~38,000 employees in scope (client-reported)
- **Your title:** Senior Consultant, Technology Consulting (Fennmoor Partners)
- **Your role:** Functional workstream lead, Core HCM and Absence; UAT lead for Absence
- **Dates:** Jun 2023 – Mar 2025
- **Engagement type:** Implementation (legacy HRIS to Workday HCM)
- **Methodology:** Workday deployment methodology (plan, architect, configure and prototype, test, deploy), with two-week sprints during configure

## Scope & Systems
- **Platforms/systems:** Workday HCM (Core HCM, Absence, Time Tracking); legacy HRIS decommissioned
- **Modules/functional areas:** Core HCM, Absence (Absence was Morgan's); Time Tracking and Compensation were peer workstreams
- **Geographies / entities / sites:** 14 countries at go-live
- **Users affected:** ~38,000 employees (client-reported)
- **Integrations:** 3 payroll providers via Workday Studio integrations (integration workstream, not Morgan's)
- **Budget / duration:** not disclosed; 22 months

## Team & Stakeholders
- **Total programme team:** ~45 across client, Fennmoor and an offshore testing partner
- **Your direct reports:** **2** (Fennmoor analysts). **Plus 3 matrixed** offshore testers during UAT (not reports)
- **Your reporting line:** Fennmoor engagement manager; client HR Technology director as workstream sponsor
- **Stakeholder level engaged:** client CHRO's direct reports (regional HR VPs) in design authority
- **Vendors/partners:** offshore testing partner; payroll providers

## Deliverables
- Fit-gap analysis across 9 HR sub-processes, 312 requirements; 41 gaps closed by configuration
- Absence policy configuration workbook for 14 countries (designed with regional HR leads)
- UAT strategy and 420-script test pack for Absence, run over 3 cycles
- Cutover checklist for the Absence data load

## Outcomes
1. **41 of 312 requirements' gaps closed through configuration rather than custom build** — 41 / 312
   - Credit: workstream
   - Metric source: measured (requirements log)
   - Attribution: Morgan's workstream
2. **Absence UAT signed off by the business before the go/no-go gate** — 420 scripts, 3 cycles
   - Credit: led
   - Metric source: measured
   - Attribution: Morgan's workstream
3. **Open sev-1/sev-2 payroll-integration defects cut from 46 to 5 before go/no-go** — 46 → 5
   - Credit: co-led (with the integration lead)
   - Metric source: measured (defect tracker)
   - Attribution: shared with the integration workstream
4. **Workday HCM live in 14 countries for ~38,000 employees**
   - Credit: workstream (Morgan's slice: Core HCM and Absence)
   - Metric source: programme-level, client-reported headcount
   - Attribution: whole programme. Never Morgan's alone

## Complications & Recovery
- **Situation:** four weeks before go/no-go, 46 sev-1/2 defects were open on the payroll interfaces, most of them caused by absence data the payroll providers read differently.
- **Your action:** ran a daily joint triage with the integration lead, re-tested Absence-side fixes within 24 hours, and moved 6 country-specific absence rules into a post-go-live wave with the sponsor's sign-off.
- **Result:** 5 open at go/no-go, none sev-1. Credit: co-led.

## Skills Demonstrated
- **Functional:** fit-gap analysis, absence policy design, business process configuration (Workday), requirements management
- **Delivery:** UAT strategy and execution, defect triage, cutover planning, scope phasing with sponsor sign-off
- **Stakeholder:** design-authority workshops with regional HR VPs, offshore partner coordination
- **Technical:** Workday HCM (functional configuration, not integrations), Jira, Excel; **no Workday Studio**
- **ATS keywords:** Workday HCM, Core HCM, Absence, fit-gap, UAT, defect triage, requirements, multi-country rollout, offshore, Jira

## Provenance Notes
- **Confidentiality:** descriptor only. Never the HQ city, never the legacy HRIS vendor, never the payroll providers' names
- **Safe to claim unhedged:** Absence UAT (led), the fit-gap and its counts (workstream), the 2 direct reports
- **Needs hedging:** defect reduction ("Partnered with the integration lead"), the go-live ("Delivered the Core HCM and Absence workstream of a programme that…")
- **Do NOT claim:** the go-live as personal; "led a team of 5" (3 were matrixed); integration build; Compensation or Time Tracking

## Resume Bullet Seeds
1. Ran fit-gap analysis across 9 HR sub-processes and 312 requirements for a Fortune 500 specialty retailer's Workday HCM implementation, closing 41 gaps through configuration rather than custom build.
2. Led UAT for the Absence workstream, writing 420 test scripts across 3 cycles and coordinating 2 direct reports and 3 matrixed offshore testers through to business sign-off ahead of the go/no-go gate.
3. Partnered with the integration lead to triage the payroll-integration defect backlog, cutting open severity-1 and severity-2 defects from 46 to 5 in the four weeks before the go/no-go decision.
4. Delivered the Core HCM and Absence workstream of a programme that took Workday HCM live in 14 countries for approximately 38,000 employees.
