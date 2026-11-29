# Business Context — Motorcycle Financing

## 1. Purpose

This document defines the business context used to guide the QA portfolio project. The scenario is motorcycle financing, inspired by the general business domain of Indonesian multifinance companies such as Adira Finance.

The project uses Mifos X as a generic loan-management System Under Test (SUT). The scenario is a testing model and must not be interpreted as a representation of Adira Finance's actual internal systems, policies, product terms, or operational procedures.

## 2. System Under Test

Mifos X provides loan-management capabilities that can be used to exercise a financing lifecycle. The project will test only functions that are present and accessible in the selected demo environment.

Vehicle-specific activities such as dealer management, vehicle inspection/survey, vehicle identification, or BPKB verification are outside the confirmed native scope of this Mifos X setup. They must not be represented as implemented features unless separately verified.

## 3. Simplified Business Workflow

1. **Loan Product Configuration** — an administrator configures the loan product's terms, currency, interest, charges, and applicable settings.
2. **Client Registration** — a customer record is created.
3. **Loan Application** — a client applies for a loan using the configured product.
4. **Loan Approval** — an authorized user reviews and approves or rejects the application, according to the available workflow.
5. **Loan Disbursement** — funds are disbursed and the loan account becomes active, subject to the application's behavior.
6. **Repayment** — installment payments are recorded and allocated according to the configured repayment rules.
7. **Loan Closure** — the loan reaches a closed/paid-off state when the application's closure conditions are met.

The exact screens, roles, states, and business rules will be confirmed during exploration and requirement analysis. This workflow is a project-level scenario, not a claim that every step has already been executed.

## 4. Initial Test Product Configuration

The product configured in the demo is named **Motorcycle Financing** with short name `MCF`.

| Configuration               | Current recorded value                                                |
| --------------------------- | --------------------------------------------------------------------- |
| Currency                    | USD                                                                   |
| Decimal places              | 2                                                                     |
| Principal default           | 1,000.00                                                              |
| Principal minimum / maximum | 100.00 / 5,000.00                                                     |
| Number of repayments        | 12                                                                    |
| Repayment minimum / maximum | 6 / 24                                                                |
| Nominal interest rate       | 2% per month                                                          |
| Repayment frequency         | Every 1 month                                                         |
| Amortization                | Equal installments                                                    |
| Interest method             | Declining Balance                                                     |
| Interest calculation period | Same as repayment period                                              |
| Loan schedule type          | Cumulative                                                            |
| Repayment strategy          | Principal, Interest, Penalties, Fees Order                            |
| Processing charge           | 2%; collected on disbursement; UI label: `% Loan Amount + Interest` |
| Accounting                  | None                                                                  |

These values are test configuration data. They are not verified market rates, fees, or official Adira Finance terms. The processing-charge calculation must be verified through actual application behavior during testing.

Some optional settings were left disabled or at their defaults. The complete saved configuration should be checked against the application before test cases treat each value as an established requirement.

## 5. Assumptions and Constraints

- The demo did not offer IDR at the time of configuration; USD is used for simulation.
- The demo's exact URL, version, and API/database access have not yet been recorded.
- Mifos X is treated as a generic loan-management system.
- Only dummy customer and transaction data will be used.
- Business rules not visible in the application or supported by documentation will be recorded as assumptions until verified.
