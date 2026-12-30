# Enterprise HR & Payroll Engine — Requirements & Calculation Logic Spec

> **Category:** System & Business Analysis (CBAP® / BPMN 2.0 / SQL / UAT)  
> **Summary:** Detailed payroll rules engine specification: attendance/shift inputs, statutory deductions, overtime tiers, approval workflows, and bank disbursement files.

## Architecture & Process Flow (BPMN 2.0 / State Flow)

```mermaid
flowchart TD
  A["Time & Attendance Cutoff"] --> B["Leave & Overtime Validation"]
  B --> C["Gross-to-Net Tax & Social Insurance Engine"]
  C --> D["Finance & HR Dual-Approval Gate"]
  D --> E["WPS / Bank File Export & Payslip Portal"]
```

## Repository Structure
- `docs/BRD_FRD_Specification.md` — Business & functional requirements, stakeholder scope, NFRs, and acceptance criteria
- `docs/RTM_Traceability_Matrix.csv` — Requirement-to-UAT test case traceability matrix
- `sql/schema.sql` — Relational data model & integrity constraints

## Key Requirements Snapshot

| Req ID | Requirement | Priority | UAT Reference |
|---|---|---|---|
| `PAY-FR-01` | Lock finalized payroll run against retroactive attendance edits post-approval | Critical | `UAT-PY-01` |
| `PAY-FR-02` | Provide line-item formula traceability on every employee payslip | High | `UAT-PY-03` |

---

**Author:** Mohamed Shams Marghany, CBAP®  
**Focus:** Senior System & Business Analyst | Software Project Manager | Solution Architect | BI & Data Engineering  
**Contact:** shamseye@gmail.com | [LinkedIn](https://www.linkedin.com/in/mohamed-shams-pm/)
