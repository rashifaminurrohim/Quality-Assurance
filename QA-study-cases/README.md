# Motorcycle Financing QA Project

A practical Quality Assurance portfolio project focused on testing a motorcycle-financing workflow using **Mifos X** as the System Under Test (SUT).

The project demonstrates how QA activities can be applied across a financial-services workflow, from loan-product configuration to loan closure. The business context is inspired by the motorcycle-financing activities of Indonesian multifinance companies such as Adira Finance. Mifos X is used as a generic loan-management system; this project does not claim that Mifos X natively implements every vehicle-financing-specific process.

## Project Objectives

- Understand and translate a financing workflow into testable requirements.
- Design and execute functional test scenarios and test cases.
- Perform manual testing and exploratory testing.
- Test available APIs and validate request/response behavior.
- Automate stable, repeatable UI and API scenarios where technically feasible.
- Validate business data through supported application interfaces.
- Assess performance only in an environment and under conditions that are safe and permitted.
- Record defects, evidence, execution results, limitations, and recommendations.

## System Under Test

| Item | Description |
|---|---|
| Application | Mifos X |
| System type | Generic loan-management system |
| Business scenario | Motorcycle financing simulation |
| Environment | Mifos demo environment; exact URL and version to be recorded |
| Test data | Dummy data only |
| Project purpose | Learning and QA portfolio |

The demo environment's exact URL, version/build, API base URL, account permissions, and available database access have not yet been confirmed in this repository. These details will be recorded in [`docs/test-environment.md`](docs/test-environment.md) after verification.

## Business Context and End-to-End Workflow

The test scenario represents a simplified motorcycle-financing lifecycle:

1. Configure a loan product.
2. Register a client.
3. Submit a loan application.
4. Approve the loan application.
5. Disburse the loan.
6. Process installment repayments.
7. Close the loan.

The current loan-product configuration is a **QA simulation**, not a statement of Adira Finance's actual product terms, rates, fees, or operational policy. For example, the configured currency is USD because IDR was not available in the selected demo environment, and the nominal interest rate of 2% per month is test data.

See [`docs/business-context.md`](docs/business-context.md) for the scope and assumptions.

## Scope of Testing

Testing is organized by feature iteration. Each feature is completed to an evidence-based quality gate before moving to the next feature.

| Test activity | Planned coverage |
|---|---|
| Requirement analysis | Feature behavior, business rules, assumptions, and acceptance criteria |
| Manual testing | Positive, negative, boundary, and validation scenarios |
| UAT | Business-oriented scenarios and acceptance outcomes |
| API testing | Available endpoints, status codes, response data, and error handling |
| Data validation | Data consistency through supported UI/API access; database checks only if authorized access exists |
| UI automation | Stable and repeatable high-value UI scenarios |
| Integration testing | Interactions across the loan lifecycle where observable |
| Performance testing | Controlled checks only; no load against a public demo without explicit permission |
| Defect management | Reproduction steps, severity, evidence, retest, and regression |
| Reporting | Execution summary, limitations, and final portfolio review |

Not every test type will necessarily be applicable or technically available for every feature. Unsupported or inaccessible activities will be recorded as **Blocked** or **Not Applicable**, with a reason. Results and defects must never be fabricated.

## Tools and Technologies

Tools will be selected and recorded as they are actually used. The planned toolset includes:

| Area | Candidate tools |
|---|---|
| Documentation and tracking | Markdown |
| API testing | Postman; automation tool to be selected after API access is verified |
| UI testing | Selenium WebDriver or Playwright, subject to application compatibility |
| Performance testing | k6, only against an approved controlled environment |
| Version control | Git and GitHub |
| Evidence | Screenshots, request/response captures, logs, and test reports |

A candidate tool is not considered used or completed until there is an implementation or execution artifact.

## Repository Structure

```text
QA-study-cases/
├── README.md
├── PROJECT_TRACKER.md
├── Motorcycle_Financing.json
├── docs/
│   ├── business-context.md
│   ├── test-strategy.md
│   └── test-environment.md
├── manual-testing/
│   ├── test-cases/
│   ├── bug-reports/
│   ├── evidence/
│   └── reports/
├── automation-testing/
│   ├── api-testing/
│   │   ├── collections/
│   │   ├── scripts/
│   │   └── reports/
│   ├── ui-testing/
│   │   ├── scripts/
│   │   └── reports/
│   └── test-data/
└── performance-testing/
    ├── scripts/
    └── reports/
```

This is the target structure. Existing folders can be retained where they already serve the same purpose. Empty directories may require a placeholder file (for example, `.gitkeep`) to be tracked by Git.

## Current Progress

The Mifos X loan product named **Motorcycle Financing** has been configured in the demo environment. This is a setup milestone only; formal test design and execution for the Create Loan Product feature have not yet been completed.

See [`PROJECT_TRACKER.md`](PROJECT_TRACKER.md) for the current status and next actions.

## Known Limitations and Integrity Rules

- Mifos X is a generic loan-management system, not a dedicated vehicle-financing platform.
- The selected demo did not offer IDR when the product was configured; USD is used for simulation.
- The configured 2% monthly nominal interest rate and 2% processing charge are test values, not verified real-world Adira terms.
- The demo URL, version, API access, and database access must be verified and documented.
- SQL/database validation must not be claimed unless authorized database access is available.
- Load or stress testing must not be run against a public demo without explicit permission.
- Only dummy data may be used. Credentials, tokens, and other secrets must not be committed.
- Test status must reflect actual execution and evidence. A configured feature is not automatically a passed test.

## Project Status

**Work in progress — Create Loan Product configuration completed; formal testing pending.**
