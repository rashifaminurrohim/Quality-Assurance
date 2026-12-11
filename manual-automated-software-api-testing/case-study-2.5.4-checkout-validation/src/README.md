
# Study Case 2.5.4 — Checkout Transaction and Discount Validation

## Overview

This study case implements a simple e-commerce checkout validation
program using Java.

The program validates transaction eligibility for an automatic
10% discount based on the number of items, purchase total, and
payment method.

## Business Rules

A customer receives a 10% discount when all conditions are met:

| Criteria | Requirement |
|---|---|
| Minimum items | 3 items |
| Minimum purchase | Rp500,000 |
| Payment method | ShopeePay |
| Discount | 10% |

All conditions must be satisfied for the discount to be applied.

## Implementation

The program demonstrates the use of:

- Variables to store transaction information.
- A class and main method to structure the Java program.
- Boolean expressions and logical AND (`&&`) for validation.
- Conditional statements (`if`) to apply the discount.
- Arithmetic operations to calculate the final price.

Source code: [`src/CheckoutValidation.java`](src/CheckoutValidation.java)

## Execution Result

Input:
- Number of items: 3
- Purchase total: Rp550,000
- Payment method: ShopeePay

Expected output:

```text
Jumlah Item: 3
Total Belanja: Rp550000.0
Metode Pembayaran: ShopeePay
Diskon: Rp55000.0
Total Setelah Diskon: Rp495000.0
```

## QA Analysis

The following scenarios can be used to evaluate the checkout
validation logic:

| Scenario | Items | Total | Payment | Expected Discount |
|---|---:|---:|---|---|
| All conditions met | 3 | Rp550,000 | ShopeePay | 10% |
| Minimum item not met | 2 | Rp550,000 | ShopeePay | None |
| Minimum purchase not met | 3 | Rp499,000 | ShopeePay | None |
| Invalid payment method | 3 | Rp550,000 | OVO | None |
| Exact purchase boundary | 3 | Rp500,000 | ShopeePay | 10% |

Note: The current implementation uses hardcoded input values
and demonstrates the eligible checkout scenario. The other
scenarios are proposed QA test cases, not executed test results.

## Learning Outcomes

- Understand Java variables, classes, and methods.
- Apply logical operators and conditional statements.
- Understand transaction and discount validation.
- Identify positive, negative, and boundary test scenarios
  from a business rule.
