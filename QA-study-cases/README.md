
# Motorcycle Financing — Software Quality Assurance Project

A practical Software Quality Assurance (SQA) portfolio project focused on testing a loan management system through a simulated motorcycle financing business scenario.

This project demonstrates the QA process across requirement analysis, test planning, test design, manual testing, API testing, UI automation, defect reporting, and test reporting using **Mifos X** as the System Under Test (SUT).

## Project Overview

Financial institutions rely on loan management systems to manage financing products, customer information, loan applications, disbursements, and repayments.

This project uses a motorcycle financing scenario inspired by Indonesian multifinance businesses to evaluate how Mifos X supports a simplified financing workflow.

Mifos X is a general-purpose loan management platform. The project focuses on its existing loan management capabilities and does not assume that it natively supports vehicle-specific operations such as dealer management, vehicle inspections, or BPKB verification.

The project uses simulated business data and configurations for testing purposes. It is not an implementation of an actual financial institution's business rules.

## Objectives

- Apply a structured Software Testing Life Cycle (STLC) to a realistic business scenario.
- Translate business requirements into test scenarios and test cases.
- Evaluate functional behavior through manual and automated testing.
- Validate API behavior and data consistency where supported by the environment.
- Identify, document, and retest software defects.
- Produce clear test evidence and test execution reports.

## System Under Test

| Item              | Description                                              |
| ----------------- | -------------------------------------------------------- |
| Application       | Mifos X                                                  |
| Application Type  | Loan Management System                                   |
| Business Scenario | Motorcycle Financing                                     |
| Testing Approach  | Manual and Automated Testing                             |
| Test Scope        | Functional, API, UI, and selected non-functional testing |

## Business Workflow

The project follows a simplified motorcycle financing lifecycle:

1. **Create Loan Product** — configure financing terms and conditions.
2. **Create Client** — register a customer.
3. **Loan Application** — submit a financing application.
4. **Loan Approval** — review and approve the application.
5. **Loan Disbursement** — disburse the approved loan.
6. **Repayment** — process repayment transactions.
7. **Loan Closure** — complete the loan lifecycle.

Each feature is tested individually before performing end-to-end testing across the supported workflow.

## Testing Approach

The project follows a feature-based testing approach. Each iteration focuses on one feature and progresses through the relevant QA activities.

| Testing Activity     | Purpose                                                                              |
| -------------------- | ------------------------------------------------------------------------------------ |
| Requirement Analysis | Understand business needs, system behavior, and acceptance criteria                  |
| Test Planning        | Define scope, priorities, risks, and testing approach                                |
| Test Design          | Develop test scenarios, test cases, and test data                                    |
| Manual Testing       | Execute test cases through the application interface                                 |
| API Testing          | Validate API requests, responses, and behavior where accessible                      |
| UI Automation        | Automate selected stable and repeatable UI test cases                                |
| Data Validation      | Verify data consistency through supported application or database access             |
| Defect Management    | Document defects, retest fixes, and perform regression testing                       |
| Test Reporting       | Summarize execution results, coverage, and outstanding risks                         |
| UAT                  | Evaluate business acceptance criteria through actual or simulated acceptance testing |

Testing activities are performed only where supported by the application and available environment. Unsupported or inaccessible areas are documented as limitations rather than reported as completed tests.

## Iteration Plan

| Iteration | Feature             | Status      |
| --------- | ------------------- | ----------- |
| I1        | Create Loan Product | In Progress |
| I2        | Create Client       | Planned     |
| I3        | Loan Application    | Planned     |
| I4        | Loan Approval       | Planned     |
| I5        | Loan Disbursement   | Planned     |
| I6        | Repayment           | Planned     |
| I7        | Loan Closure        | Planned     |
| I8        | End-to-End Workflow | Planned     |

## Repository Structure

```text
QA-study-cases/
├── docs/
│   ├── requirements/
│   ├── test-scenarios/
│   ├── business-context.md
│   └── test-environment.md
│
├── manual-testing/
│   ├── test-cases/
│   ├── execution-results/
│   ├── evidence/
│   └── bug-reports/
│
├── automation-testing/
│   ├── api-testing/
│   ├── ui-testing/
│   ├── test-data/
│   └── reports/
│
├── performance-testing/
│   ├── scripts/
│   └── reports/
│
├── Motorcycle_Financing.json
├── PROJECT_TRACKER.md
└── README.md
```

## Test Environment and Limitations

The project uses a Mifos X demo environment. Exact application version, environment details, API access, and database access are documented as they are verified.

Testing results and evidence are recorded only after actual execution. No test is marked as passed based solely on configuration or documentation.

Business terms such as interest rates and processing charges are simulated test data and should not be interpreted as actual financing offers.

## Project Progress

Current focus: **Iteration 1 — Create Loan Product**

- Baseline loan product configured and saved.
- Initial requirement analysis drafted.
- Initial test scenarios drafted.
- Detailed test cases and formal execution pending.

For detailed progress, see [PROJECT_TRACKER.md](PROJECT_TRACKER.md).

## Disclaimer

This is an independent QA portfolio project using Mifos X for educational and demonstration purposes. It is not affiliated with Mifos, Adira Finance, or any financial institution.
