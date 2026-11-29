# Requirement Analysis — Create Loan Product

**Project:** Motorcycle Financing QA Project  
**System Under Test:** Mifos X  
**Iteration:** I1 — Create Loan Product  
**Status:** Draft — requires application-level verification  
**Baseline product:** Motorcycle Financing (MCF)

## 1. Purpose

Analyze the loan-product setup capability in Mifos X for a motorcycle-financing QA scenario. The purpose is to establish a traceable basis for test design and execution.

Mifos X is treated as a general loan-management system. This project does not assume that it provides vehicle-specific capabilities such as dealer management, vehicle inspection, or BPKB verification.

## 2. Business Context

A financing provider needs to define a loan product before creating customer loan accounts. The product configuration establishes the financial terms and repayment settings that can be selected when a loan is created.

For this portfolio scenario, the product is named **Motorcycle Financing (MCF)**. Its configured values are simulated QA data, not official terms from Adira Finance or another financing company.

## 3. Requirement Sources and Confidence

| Source / Item | Current understanding | Confidence |
|---|---|---|
| User-provided saved configuration | Baseline product values and selected settings listed in Section 5 | Confirmed as user-provided configuration |
| Mifos X application behavior | Required fields, validation rules, save behavior, and edit behavior | Not yet verified through execution |
| Business policy | Whether the simulated financial terms represent a real provider's policy | Not applicable; values are test data |

## 4. Scope

### In scope
- Product identification: name, short name, and description.
- Currency and principal limits.
- Interest and repayment configuration.
- Processing charge configuration.
- Saving and reviewing the persisted product configuration.

### Out of scope for this iteration
- Creating a client.
- Applying for, approving, or disbursing a loan.
- Calculating an actual repayment schedule for a customer loan.
- Repayment transactions and loan closure.
- Vehicle/dealer-specific workflows not established as native Mifos X capabilities.

These areas may be addressed in later iterations where supported by the application.

## 5. Baseline Configuration

The following values were supplied by the project owner as the saved configuration for Motorcycle Financing (MCF).

| Area | Configured value |
|---|---|
| Product name | Motorcycle Financing |
| Short name | MCF |
| Description | Motorcycle financing product for QA testing |
| Currency | USD / US Dollar |
| Decimal places | 2 |
| Principal | Default 1,000.00; minimum 100.00; maximum 5,000.00 |
| Allow approved/disbursed amount over applied | No |
| Number of repayments | Default 12; minimum 6; maximum 24 |
| Interest rate | Default 2%; minimum 1%; maximum 3%; per month |
| Repayment frequency | Every 1 month |
| Minimum days between disbursement and first repayment | 30 |
| Amortization | Equal installments |
| Interest method | Declining Balance |
| Interest calculation period | Same as repayment period |
| Loan schedule type | Cumulative |
| Repayment strategy | Principal, Interest, Penalties, Fees Order |
| Processing charge | 2.00; % Loan Amount + Interest; collected on disbursement |
| Accounting type | None |

**Important:** The interest rate and processing charge are simulated test values. USD is used because IDR was not available in the demo environment, according to the project context. The exact processing-charge calculation has not yet been verified.

Other configuration options were supplied as disabled or left unassigned. They are not individually treated as separate requirements in this iteration unless exploration shows that they materially affect the target workflow.

## 6. Requirement Areas

### REQ-01 — Product Information
The user must be able to identify the loan product using its product name, short name, and description.

**Acceptance criteria to verify**
- AC-01.1: The product form provides fields for the relevant product-identification information.
- AC-01.2: The application indicates which identification fields are mandatory.
- AC-01.3: A valid product can be saved and identified in the product listing or detail view.

### REQ-02 — Currency and Principal
The product must define a currency and principal range for loans associated with the product.

**Acceptance criteria to verify**
- AC-02.1: The selected currency is displayed consistently after saving.
- AC-02.2: The configured default, minimum, and maximum principal values are retained.
- AC-02.3: Boundary and out-of-range principal values are handled according to application validation rules.

### REQ-03 — Interest and Repayment
The product must define interest and repayment terms.

**Acceptance criteria to verify**
- AC-03.1: The configured interest rate and period are retained after saving.
- AC-03.2: The interest method and repayment frequency are retained after saving.
- AC-03.3: The configured repayment-count limits are retained.
- AC-03.4: Boundary and out-of-range values are handled according to application validation rules.

### REQ-04 — Processing Charge
The product must retain its configured processing-charge settings.

**Acceptance criteria to verify**
- AC-04.1: The charge is associated with the product.
- AC-04.2: The charge type, amount, and collection timing are displayed consistently after saving.
- AC-04.3: The actual charge calculation is verified later in a loan-account/disbursement iteration, if supported and in scope there.

### REQ-05 — Product Persistence
A successfully saved product must remain available with its configured values.

**Acceptance criteria to verify**
- AC-05.1: The product can be found after saving.
- AC-05.2: Reopening the product displays the saved values consistently.
- AC-05.3: No unintended changes to the baseline configuration are observed during testing.

## 7. Open Questions / Items to Verify

The following must be confirmed during application exploration before finalizing test cases:
1. Which product-identification fields are mandatory?
2. Does the UI enforce the configured minimum and maximum values on both client and server sides?
3. What validation message appears for invalid or missing values?
4. Can an existing product be edited, and which roles/permissions are required?
5. Does the product detail view expose all configured charge attributes?
6. Is there a safe way to test invalid submissions without creating unwanted product records?

Do not infer expected validation messages or behavior before observing the application.

## 8. Risks and Constraints

- The product is already saved and must be treated as the baseline; do not overwrite it during negative testing.
- Use uniquely named test products for scenarios that require creating additional records.
- Do not save invalid or unintended test data.
- If a validation rule cannot be verified, record it as unverified or blocked rather than pass.
- Do not claim the configured values are official motorcycle-financing business rules.

## 9. UAT Preparation

UAT is planned, not executed, during this iteration. The acceptance perspective is whether a business user can define and retrieve a loan product with the intended terms.

Potential UAT checks:
- A business user can identify the product clearly.
- The product's currency and principal limits match the agreed simulated scenario.
- Interest and repayment settings match the agreed simulated scenario.
- The processing charge configuration is present and understandable.
- The saved product can be retrieved with consistent values.

For this portfolio, any UAT performed without an actual business stakeholder must be labelled **Simulated UAT**. It must not be represented as formal business sign-off.

## 10. Current Status

RA draft created. Application-specific behavior and acceptance criteria remain subject to verification. No test execution or UAT result is claimed by this document.
