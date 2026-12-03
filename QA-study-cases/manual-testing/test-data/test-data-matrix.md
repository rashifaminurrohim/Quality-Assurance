# Test Data Matrix — Lumen Loan Management System

## 1. Purpose

Dokumen ini mendefinisikan synthetic test data untuk pelaksanaan 18 test case pada Lumen Loan Management System.

Seluruh identitas dan data finansial dalam dokumen ini bersifat fiktif dan hanya digunakan untuk pengujian lokal.

## 2. Test Data Rules

- Gunakan email unik untuk setiap test run, kecuali test case yang memang menguji duplicate email.
- Gunakan data fiktif, bukan identitas atau dokumen pribadi orang sungguhan.
- Gunakan PAN dengan pola sintetis yang diterima aplikasi, bukan PAN milik individu.
- Gunakan file salary slip yang secara jelas diberi label `SAMPLE`.
- Catat Application ID yang dihasilkan aplikasi saat test execution.
- Jangan menggunakan ulang data yang status aplikasinya sudah berubah jika test membutuhkan kondisi awal yang berbeda.
- Test data yang mengubah status loan harus menggunakan borrower/application terpisah agar hasil test tidak saling memengaruhi.

## 3. Borrower Test Data

| Data ID   | Purpose                        | Name                      | Email                     | DOB        | Monthly Salary | Employment    |
| --------- | ------------------------------ | ------------------------- | ------------------------- | ---------- | -------------: | ------------- |
| TD-BR-001 | Valid registration & lifecycle | QA Borrower One           | qa.borrower01@example.com | 1995-06-15 |       ₹50,000 | Salaried      |
| TD-BR-002 | Duplicate email                | QA Borrower Duplicate     | qa.borrower01@example.com | 1994-03-10 |       ₹40,000 | Salaried      |
| TD-BR-003 | Valid eligibility              | QA Borrower Eligible      | qa.borrower03@example.com | 1995-08-20 |       ₹50,000 | Salaried      |
| TD-BR-004 | Self-employed eligibility      | QA Borrower Self Employed | qa.borrower04@example.com | 1990-04-12 |       ₹35,000 | Self-Employed |
| TD-BR-005 | Ineligible employment          | QA Borrower Unemployed    | qa.borrower05@example.com | 1992-09-18 |       ₹30,000 | Unemployed    |

**Shared synthetic identity fields**

- Password: `Borrower@123`
- PAN pattern: `ABCDE1234F` (synthetic format only)
- Address: `101 QA Test Street, Test City`
- Phone: use a test-only number accepted by the local application.

Email addresses above use the reserved `example.com` domain and are not intended for real communication.

## 4. Eligibility Boundary Data

TC-004 menguji batas usia dan penghasilan berdasarkan aturan yang tercantum dalam dokumentasi Lumen.

| Data ID   | Age at execution date | Monthly Salary | Employment | Expected Result |
| --------- | --------------------: | -------------: | ---------- | --------------- |
| TD-EL-001 |                    22 |       ₹30,000 | Salaried   | Ineligible      |
| TD-EL-002 |                    23 |       ₹30,000 | Salaried   | Eligible        |
| TD-EL-003 |                    50 |       ₹30,000 | Salaried   | Eligible        |
| TD-EL-004 |                    51 |       ₹30,000 | Salaried   | Ineligible      |
| TD-EL-005 |                    30 |       ₹24,999 | Salaried   | Ineligible      |
| TD-EL-006 |                    30 |       ₹25,000 | Salaried   | Eligible        |

**DOB preparation rule:** tentukan tanggal lahir relatif terhadap tanggal eksekusi. Untuk menguji usia tepat 22, 23, 50, atau 51 tahun, sesuaikan DOB agar usia pada tanggal eksekusi benar-benar sesuai. Perhatikan apakah aplikasi menghitung usia berdasarkan tanggal ulang tahun atau hanya selisih tahun.

## 5. Document Upload Test Data

| Data ID     | File                          | Format |               Size | Purpose                        |
| ----------- | ----------------------------- | ------ | -----------------: | ------------------------------ |
| TD-FILE-001 | `salary-slip-valid.pdf`     | PDF    |        Below 5 MiB | Supported format positive test |
| TD-FILE-002 | `salary-slip-valid.jpg`     | JPG    |        Below 5 MiB | Supported format               |
| TD-FILE-003 | `salary-slip-valid.png`     | PNG    |        Below 5 MiB | Supported format               |
| TD-FILE-004 | `salary-slip-invalid.txt`   | TXT    |        Below 5 MiB | Unsupported format             |
| TD-FILE-005 | `salary-slip-exact-5mb.pdf` | PDF    |      Exactly 5 MiB | Maximum size boundary          |
| TD-FILE-006 | `salary-slip-over-5mb.pdf`  | PDF    | Greater than 5 MiB | File size rejection            |

All supported-format fixtures must contain fictional sample content and be clearly marked `SAMPLE — NOT A REAL SALARY SLIP`.

For file-size testing, record the actual file size in bytes before execution. Do not rely only on the rounded size displayed by File Explorer.

## 6. Loan Calculation Test Data

| Data ID     | Principal | Annual Interest Rate |   Tenure | Expected Interest | Expected Total |
| ----------- | --------: | -------------------: | -------: | ----------------: | -------------: |
| TD-LOAN-001 | ₹150,000 |                  12% | 180 days |        ₹8,876.71 |   ₹158,876.71 |

Calculation reference:

`Simple Interest = (Principal × Rate × Tenure in days) / (365 × 100)`

Boundary data for TC-008:

| Data ID     | Principal | Purpose                |
| ----------- | --------: | ---------------------- |
| TD-LOAN-002 |  ₹50,000 | Minimum allowed amount |
| TD-LOAN-003 | ₹500,000 | Maximum allowed amount |
| TD-LOAN-004 |  ₹49,999 | Below minimum          |
| TD-LOAN-005 | ₹500,001 | Above maximum          |

Boundary data for TC-009:

| Data ID    |   Tenure | Purpose                |
| ---------- | -------: | ---------------------- |
| TD-TEN-001 |  30 days | Minimum allowed tenure |
| TD-TEN-002 | 365 days | Maximum allowed tenure |
| TD-TEN-003 |  29 days | Below minimum          |
| TD-TEN-004 | 366 days | Above maximum          |
| TD-TEN-005 | 180 days | Typical valid tenure   |

The expected calculation must be compared with the value displayed or stored by the application. Record any rounding difference as an observation before deciding whether it is a defect.

## 7. Application Lifecycle Data

Use separate applications for approval and rejection paths.

| Data ID    | Borrower                   | Principal |   Tenure | Intended Path                                     |
| ---------- | -------------------------- | --------: | -------: | ------------------------------------------------- |
| TD-APP-001 | TD-BR-001                  | ₹150,000 | 180 days | Apply → Sanction → Disburse → Payment → Close |
| TD-APP-002 | Separate eligible borrower | ₹100,000 |  90 days | Apply → Reject                                   |
| TD-APP-003 | Separate eligible borrower |  ₹75,000 |  60 days | Apply → Sanction → Disburse                     |

Application IDs are generated by the SUT and must be recorded during execution. Do not predefine or fabricate them.

## 8. Payment Test Data

Use TD-APP-001 for the main payment lifecycle. Confirm its actual outstanding balance before submitting each payment.

| Data ID    |                          Payment Amount | UTR                 | Purpose                                                |
| ---------- | --------------------------------------: | ------------------- | ------------------------------------------------------ |
| TD-PAY-001 |                                ₹50,000 | QA-UTR-20261203-001 | Partial payment                                        |
| TD-PAY-002 |                            ₹108,876.71 | QA-UTR-20261203-002 | Remaining balance payment, only if outstanding matches |
| TD-PAY-003 |                                     ₹0 | QA-UTR-20261203-003 | Invalid zero payment                                   |
| TD-PAY-004 |                                    -₹1 | QA-UTR-20261203-004 | Invalid negative payment                               |
| TD-PAY-005 | Amount greater than current outstanding | QA-UTR-20261203-005 | Overpayment rejection                                  |
| TD-PAY-006 |  Valid amount using an already-used UTR | QA-UTR-20261203-001 | Duplicate UTR                                          |

If the application calculates a different outstanding amount, use the actual outstanding value to derive the final payment. Record the calculation and actual value used.

## 9. Test Data to Test Case Mapping

| Test Case                           | Test Data                                  |
| ----------------------------------- | ------------------------------------------ |
| TC-001 — Valid registration        | TD-BR-001                                  |
| TC-002 — Duplicate email           | TD-BR-001, TD-BR-002                       |
| TC-003 — Valid eligibility         | TD-BR-003, TD-BR-004                       |
| TC-004 — Eligibility boundary      | TD-EL-001 to TD-EL-006                     |
| TC-005 — Unsupported upload format | TD-FILE-004                                |
| TC-006 — File size boundary        | TD-FILE-005, TD-FILE-006                   |
| TC-007 — Loan calculation          | TD-LOAN-001                                |
| TC-008 — Principal boundary        | TD-LOAN-002 to TD-LOAN-005                 |
| TC-009 — Tenure boundary           | TD-TEN-001 to TD-TEN-005                   |
| TC-010 — Application submission    | TD-APP-001                                 |
| TC-011 — Sanction approval         | TD-APP-001 or TD-APP-003                   |
| TC-012 — Sanction rejection        | TD-APP-002                                 |
| TC-013 — Disbursement              | Approved application                       |
| TC-014 — Partial payment           | TD-PAY-001                                 |
| TC-015 — Invalid payment           | TD-PAY-003 to TD-PAY-005                   |
| TC-016 — Duplicate UTR             | TD-PAY-001, TD-PAY-006                     |
| TC-017 — Full payment and closure  | TD-PAY-002, adjusted to actual outstanding |
| TC-018 — Supported upload format   | TD-FILE-001, TD-FILE-002, TD-FILE-003      |

## 10. Execution Readiness Checklist

- [ ] Test data has been prepared.
- [ ] Supported-format sample files are available.
- [ ] Unsupported-format sample file is available.
- [ ] Exact 5 MiB and over-5 MiB files have been verified.
- [ ] Eligibility DOB values have been calculated for the execution date.
- [ ] Separate borrower/application records are available for independent lifecycle paths.
- [ ] Payment amounts and UTR values are unique, except in the duplicate UTR test.
- [ ] Local SUT and database are running.
- [ ] Actual Application IDs and generated values will be recorded during execution.

## 11. Important Notes

1. This matrix is a test data design artifact, not evidence of test execution.
2. Expected results are based on the documented Lumen application rules and must be verified against actual application behavior.
3. The application may enforce additional validation not described in its README. Record such behavior rather than assuming it.
4. Do not use real customer data, real financial documents, or real payment credentials.
5. Test data and execution results must remain separate: preparing data does not make a test case PASS.
