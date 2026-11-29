# Test Scenarios — I1 Create Loan Product

**System Under Test:** Mifos X  
**Baseline product:** Motorcycle Financing (MCF)  
**Status:** Draft — all scenarios Not Run

## Requirement Coverage

| Requirement | Area | Focus |
|---|---|---|
| REQ-01 | Product Information | Product name, short name, description |
| REQ-02 | Currency & Principal | Currency and principal limits |
| REQ-03 | Interest & Repayment | Interest, method, tenor, frequency |
| REQ-04 | Charges | Processing charge configuration |
| REQ-05 | Persistence | Saved product configuration |

## Scenarios

| Scenario ID | Requirement | Scenario | Type | Expected Result |
|---|---|---|---|---|
| TS-01 | REQ-01–05 | Create a loan product with valid configured values | Positive | Product is saved and can be identified |
| TS-02 | REQ-01 | Submit the form with a mandatory identification field omitted | Negative | Submission is blocked and a relevant validation is shown |
| TS-03 | REQ-02 | Enter principal at the configured minimum and maximum | Boundary | Both boundary values are accepted |
| TS-04 | REQ-02 | Enter principal below minimum and above maximum | Negative / Boundary | Out-of-range values are rejected |
| TS-05 | REQ-03 | Enter interest rate at the configured minimum and maximum | Boundary | Both boundary values are accepted |
| TS-06 | REQ-03 | Enter interest rate below minimum and above maximum | Negative / Boundary | Out-of-range values are rejected |
| TS-07 | REQ-03 | Enter repayment count at the configured minimum and maximum | Boundary | Both boundary values are accepted |
| TS-08 | REQ-03 | Enter repayment count below minimum and above maximum | Negative / Boundary | Out-of-range values are rejected |
| TS-09 | REQ-04 | Save a product with the configured processing charge | Positive | Charge settings are saved and associated with the product |
| TS-10 | REQ-05 | Reopen the saved baseline product and compare its values | Persistence | Displayed values match the saved baseline |

## Baseline Test Data

| Field | Default | Minimum | Maximum |
|---|---:|---:|---:|
| Principal | 1,000.00 | 100.00 | 5,000.00 |
| Interest rate | 2% / month | 1% | 3% |
| Number of repayments | 12 | 6 | 24 |

Processing charge: 2.00; type `% Loan Amount + Interest`; collected on disbursement. Currency: USD.

## Execution Rules

- Keep the saved Motorcycle Financing (MCF) product unchanged as the baseline.
- Use uniquely named test products when a scenario requires saving a new product.
- For negative tests, submit invalid values only far enough to observe validation; do not save unintended records.
- Confirm mandatory fields and validation behavior in the application before treating the expected result as final.
- Record actual result, status, execution date, and evidence only after running each test.
- If the application does not support a check or the behavior cannot be verified, mark it Blocked / Not Applicable with an explanation.

## Execution Status

All scenarios: **Not Run**. Scenario design is not evidence of successful execution.
