# Test Strategy — Motorcycle Financing QA

## 1. Purpose

This strategy describes how the Motorcycle Financing QA project will plan, execute, and report testing on Mifos X. Testing is organized by feature iteration, followed by an end-to-end workflow test.

## 2. Test Objectives

- Verify that accessible features behave according to confirmed requirements and application rules.
- Identify functional defects, validation gaps, and inconsistent state transitions.
- Verify API behavior where API access and documentation are available.
- Check data consistency using interfaces the project is authorized to access.
- Automate stable, repeatable, high-value scenarios where feasible.
- Assess performance only in a controlled environment where testing is permitted.
- Produce traceable evidence and honest reports of results and limitations.

## 3. Test Levels and Types

| Test type | Approach |
|---|---|
| Requirement analysis | Explore the feature, identify rules, constraints, assumptions, and acceptance criteria |
| Manual functional testing | Positive, negative, boundary, and field-validation cases |
| Exploratory testing | Time-boxed exploration to discover unexpected behavior |
| UAT | Business-oriented scenarios and acceptance criteria; distinguish from general functional testing |
| API testing | Validate available endpoints, methods, authentication, status codes, response schema, and error handling |
| Data validation | Check saved values and state consistency through supported UI/API interfaces |
| Database validation | Only if authorized database access is explicitly available |
| UI automation | Automate stable, repeatable UI flows after manual behavior is understood |
| Integration testing | Verify interactions and state consistency across the loan lifecycle |
| Performance testing | Controlled testing against an approved environment; no unauthorized load on public demos |
| Regression testing | Re-run relevant tests after a fix or material configuration change |

A test type may be marked `BLOCKED` or `NOT APPLICABLE` when access, environment, or feature behavior does not support it. The reason must be recorded.

## 4. Feature-Based Execution Model

The project will complete one feature iteration at a time:

1. Admin — Create Loan Product
2. Client — Create Client
3. Loan — Loan Application
4. Loan — Approval
5. Loan — Disbursement
6. Repayment — Installment Payment
7. Loan — Closure
8. End-to-End Workflow

Each iteration should include, as applicable:

- Feature and requirement analysis.
- Test scenarios and detailed test cases.
- Manual execution and evidence.
- API checks.
- Data validation.
- Automation of selected stable scenarios.
- Performance assessment or a documented limitation.
- Defect reporting, retest, and regression.
- Feature-level test summary.

The iteration is not complete merely because the feature was explored or configured. Execution results and evidence must be reviewed.

## 5. Test Design

Test cases should use the following fields where applicable:

- Test Case ID
- Requirement / scenario reference
- Title
- Priority
- Preconditions
- Test data
- Steps
- Expected result
- Actual result
- Status
- Evidence reference
- Notes / defect ID

Design techniques may include equivalence partitioning, boundary-value analysis, decision tables, state-transition testing, and negative testing when relevant to the feature.

## 6. Defect Management

A defect report should include:

- Defect ID and concise title.
- Environment and affected feature.
- Preconditions and reproducible steps.
- Expected result and actual result.
- Severity and priority, with rationale.
- Reproducibility.
- Evidence such as screenshot, response, or log.
- Status and retest outcome.

Do not create a defect solely because behavior differs from an unverified assumption. First establish the expected behavior from a confirmed requirement, documented application rule, or reproducible product behavior that warrants investigation.

## 7. Evidence and Reporting

Evidence may include screenshots, sanitized API requests/responses, automation logs, and performance output. Remove credentials, tokens, personal information, and other secrets before committing evidence.

Each feature report should summarize:

- Scope and environment.
- Executed, passed, failed, blocked, and not-applicable cases.
- Defects and retest status.
- Evidence references.
- Limitations and residual risks.
- Recommendation or exit decision.

## 8. Performance Safety

Do not run load or stress tests against a public/shared demo unless explicit permission and a suitable test window are provided. If no approved target exists, document performance testing as blocked or not performed. Do not report simulated or unexecuted performance results as actual measurements.

## 9. Exit Criteria

A feature iteration can be closed when:

- Relevant requirements and assumptions are documented.
- Applicable scenarios and test cases are reviewed.
- Execution status and evidence are recorded.
- Defects are documented and retested where possible.
- Blocked and not-applicable activities have clear reasons.
- A feature-level summary is reviewed.
- The tracker is updated.
