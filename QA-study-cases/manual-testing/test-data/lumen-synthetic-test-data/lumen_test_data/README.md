# Lumen Synthetic Test Data Fixtures

All data and documents in this package are fictional and intended only for local QA testing.

## Contents
- `fixtures/documents/`: PDF, JPG, PNG, TXT, and file-size boundary fixtures.
- `data/borrower-test-data.csv`: synthetic borrower records.
- `data/eligibility-boundary-data.csv`: age and salary boundary values.
- `data/loan-test-data.csv`: loan principal, tenure, and calculation data.
- `data/payment-test-data.csv`: payment and UTR test data.

## File size verification
- `salary-slip-exact-5mb.pdf`: exactly 5,242,880 bytes (5 MiB).
- `salary-slip-over-5mb.pdf`: exactly 5,242,881 bytes (5 MiB + 1 byte).

The two size-boundary PDFs are generated from a valid sample PDF with trailing whitespace padding after the PDF EOF marker. Verify that the target application accepts the base PDF before interpreting any size-boundary result.

## Important
- The PAN-like strings are synthetic format examples only, not real identifiers.
- The PDF/JPG/PNG documents are visibly marked as samples.
- Confirm the SUT's actual validation behavior during formal execution.
- No test case is considered PASS merely because these fixtures were created.
