# Motorcycle Financing QA — Project Tracker

## Project Objective

Build an evidence-based QA portfolio around one end-to-end motorcycle-financing scenario using Mifos X as the System Under Test (SUT). The project covers requirement analysis, manual testing, UAT, API testing, data validation, automation, integration, performance assessment where permitted, defect management, and reporting.

## Status Legend

- `NOT STARTED` — Work has not started.
- `IN PROGRESS` — Currently being worked on.
- `BLOCKED` — Cannot proceed because of a dependency, access limitation, or unresolved issue.
- `REVIEW` — Work or execution is complete and needs verification.
- `DONE` — Deliverables and evidence have been reviewed.
- `NOT APPLICABLE` — The activity does not apply; record the reason.

## Current Project Status

| Area | Status | Notes |
|---|---|---|
| SUT selection | DONE | Mifos X selected |
| Business scenario | DONE | Motorcycle-financing simulation |
| Loan product setup | DONE | Product configured in demo; this is not a test-pass result |
| Create Loan Product formal testing | IN PROGRESS | Test design and execution evidence pending |
| Client registration onward | NOT STARTED | Wait for Iteration 1 quality gate |
| API/database access verification | NOT STARTED | Must be verified before planning dependent tests |

## Feature Iteration Tracker

| ID | Feature | Status | Exit criteria |
|---|---|---|---|
| I1 | Admin — Create Loan Product | IN PROGRESS | Requirements, scenarios/cases, relevant execution evidence, defects/retest if any, and feature summary reviewed |
| I2 | Client — Create Client | NOT STARTED | Same feature-level quality gate |
| I3 | Loan — Loan Application | NOT STARTED | Same feature-level quality gate |
| I4 | Loan — Approval | NOT STARTED | Same feature-level quality gate |
| I5 | Loan — Disbursement | NOT STARTED | Same feature-level quality gate |
| I6 | Repayment — Installment Payment | NOT STARTED | Same feature-level quality gate |
| I7 | Loan — Closure | NOT STARTED | Same feature-level quality gate |
| I8 | End-to-End Workflow | NOT STARTED | Cross-feature workflow executed and summarized |

## Test Activity Checklist per Feature

Apply the following checklist to each feature. Mark an activity `NOT APPLICABLE` or `BLOCKED` when appropriate and explain why.

- [ ] Analyze feature behavior, requirements, business rules, and assumptions.
- [ ] Define positive, negative, boundary, and validation scenarios as relevant.
- [ ] Write test cases with preconditions, steps, expected results, and test data.
- [ ] Execute applicable manual UI tests and record actual results.
- [ ] Capture readable evidence for executed tests.
- [ ] Assess UAT relevance and define business acceptance scenarios where appropriate.
- [ ] Identify available API operations and execute API tests if access is available.
- [ ] Validate persisted data through supported UI/API access.
- [ ] Perform authorized database checks only if database access is provided.
- [ ] Automate stable, repeatable, high-value scenarios where feasible.
- [ ] Assess performance only in an approved, controlled environment.
- [ ] Record defects with reproducible steps, expected/actual results, severity, and evidence.
- [ ] Retest fixes and perform relevant regression checks.
- [ ] Prepare a feature test summary with Pass/Fail/Blocked/Not Applicable counts and limitations.
- [ ] Review deliverables and evidence before closing the iteration.

## Project Workstreams

| ID | Workstream | Status | Completion criteria |
|---|---|---|---|
| P0 | Project Foundation | IN PROGRESS | SUT, scope, repository docs, environment, and access details verified |
| P1 | Requirement Analysis & Test Planning | NOT STARTED | Requirements, traceability where useful, scenarios, and test cases documented |
| P2 | Manual Testing & Defect Management | NOT STARTED | Relevant tests executed; results, evidence, defects, and retests recorded |
| P3 | UAT | NOT STARTED | Business scenarios, acceptance criteria, execution, and report completed |
| P4 | API Testing | NOT STARTED | API access verified; cases, scripts/collection, results, and report completed |
| P5 | Data Validation | NOT STARTED | Supported data checks completed; access limitations documented |
| P6 | UI Automation | NOT STARTED | Stable UI scenarios automated with execution evidence |
| P7 | Integration Testing | NOT STARTED | Cross-component/workflow scenarios and results documented |
| P8 | Performance Testing | NOT STARTED | Approved controlled test executed, or limitation documented |
| P9 | Final Portfolio Review | NOT STARTED | Documentation, evidence, results, secrets, and repository presentation reviewed |

## Session Log

Add one row at the end of each working session.

| Session | Date | Work completed | Status | Next action |
|---|---|---|---|---|
| 01 | 2026-11-30 | Mifos X selected; Motorcycle Financing product configured in demo | I1 — IN PROGRESS | Verify saved product and begin Create Loan Product requirement analysis |

## Decision Log

| Date | Decision | Reason |
|---|---|---|
| 2026-11-30 | Use Mifos X as the single SUT | Keep the project centered on one loan-management system and one end-to-end business scenario |
| 2026-11-30 | Use motorcycle financing as the business scenario | Provide a coherent multifinance context for the loan lifecycle |
| 2026-11-30 | Treat Mifos X as a generic loan-management system | Avoid claiming vehicle-specific native features that have not been verified |
| 2026-11-30 | Use USD for the initial product configuration | IDR was not available in the selected demo environment |
| 2026-11-30 | Treat configured interest and charge values as test data | They are not verified Adira Finance commercial terms |
| 2026-11-30 | Complete one feature iteration before moving to the next | Produce reviewable evidence and avoid shallow coverage across many features |
| 2026-11-30 | Do not run load tests against a public demo without permission | Avoid disrupting a shared environment |

## Working Rules

1. Work on one feature iteration at a time.
2. Do not mark an item `DONE` without its deliverable and evidence.
3. Distinguish configuration/setup from test execution and test pass status.
4. Do not fabricate requirements, test results, defects, database access, or performance results.
5. Record blockers and limitations explicitly.
6. Update the tracker and session log after each working session.
7. Keep credentials, tokens, and sensitive data out of the repository.
8. Commit completed work in logical units using clear commit messages.

## Current Handoff

- **Current feature:** I1 — Admin: Create Loan Product
- **Current status:** Product configured in Mifos X demo; formal testing is pending.
- **Next action:** Verify the saved product, then analyze its requirements and define test scenarios/cases.
- **Do not proceed to Create Client** until the I1 quality gate is reviewed.
