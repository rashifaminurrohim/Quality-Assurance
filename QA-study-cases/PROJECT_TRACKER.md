# Project Tracker

## Project Information

| Item               | Description                     |
| ------------------ | ------------------------------- |
| Project            | Loan Financing E2E QA Portfolio |
| Business Reference | Adira Finance — Kredit Motor   |
| System Under Test  | Lumen Loan Management System    |
| Testing Approach   | Manual Testing                  |
| Environment        | Local Development               |

## Workstream Progress

| Workstream                  | Status      | Notes                                                              |
| --------------------------- | ----------- | ------------------------------------------------------------------ |
| Repository Foundation       | Completed   | Struktur dan dokumentasi awal                                      |
| SUT Setup & Exploration     | Completed   | Aplikasi berhasil dijalankan dan dieksplorasi                      |
| Business Process Analysis   | Completed   | Proses referensi dan pemetaan SUT                                  |
| Test Scope Definition       | Completed   | In-scope dan out-of-scope                                          |
| E2E Test Strategy & Plan    | Completed   | Strategi dan rencana pengujian                                     |
| Test Scenario Design        | Completed   | 9 test scenarios                                                   |
| Test Case Design            | Completed   | 18 test cases                                                      |
| RTM Design                  | Completed   | 9 requirements terpetakan                                          |
| Test Data Preparation       | In Progress | Test data matrix disusun; fixture perlu disiapkan dan diverifikasi |
| Positive Test Execution     | Not Started | Belum ada formal test execution                                    |
| Negative & Boundary Testing | Not Started | Menunggu positive execution dan persiapan data                     |
| Defect Management           | Not Started | Menunggu temuan aktual                                             |
| Retesting & Regression      | Not Started | Menunggu defect dan perbaikan                                      |
| UAT Simulation              | Not Started | Persiapan simulasi UAT                                             |
| Field Testing Simulation    | Not Started | Simulasi pendampingan pengguna                                     |
| Final Test Report           | Not Started | Laporan akhir pengujian                                            |

## Test Design Summary

| Metric                              | Result |
| ----------------------------------- | -----: |
| Defined Requirements                |      9 |
| Test Scenarios                      |      9 |
| Test Cases                          |     18 |
| Requirements with Test Case Mapping |      9 |
| Design Coverage                     |   100% |
| Executed Test Cases                 |      0 |
| Execution Coverage                  |     0% |

Design coverage menunjukkan keterhubungan antara requirement yang didefinisikan dengan test case. Execution coverage masih 0% karena belum ada formal test execution yang dicatat.

## Exploration Record

Satu positive E2E walkthrough telah dilakukan pada Lumen untuk memahami alur aplikasi.

| Stage                          | Exploration Observation                                                              |
| ------------------------------ | ------------------------------------------------------------------------------------ |
| Borrower Registration          | Account created successfully                                                         |
| Personal Details & Eligibility | Data berhasil disimpan dan eligibility checks passed                                 |
| Salary Slip Upload             | Dokumen berhasil diunggah                                                            |
| Loan Application               | Application berhasil dikirim                                                         |
| Sanction                       | Application berhasil disetujui                                                       |
| Disbursement                   | Status pinjaman berhasil berubah menjadi disbursed                                   |
| Collection & Loan Closure      | Pembayaran berhasil dicatat hingga outstanding balance menjadi nol dan status closed |

Application reference: `LM-8996217C`

Exploration ini merupakan proses pemahaman aplikasi, bukan hasil formal test execution.

## Observed Loan Data

| Item              |        Value |
| ----------------- | -----------: |
| Principal         |    ₹150,000 |
| Tenure            |     180 days |
| Interest Rate     |     12% p.a. |
| Simple Interest   |   ₹8,876.71 |
| Total Repayment   | ₹158,876.71 |
| First Payment     |     ₹50,000 |
| Final Payment     | ₹108,876.71 |
| Final Outstanding |          ₹0 |

Data di atas merupakan hasil observasi pada satu data pengujian sintetis.

## Test Data Preparation

Test data dirancang untuk mendukung 18 test cases yang telah dibuat.

Cakupan data:

- Borrower registration dan duplicate email.
- Eligibility validation dan boundary values.
- Salary slip dengan format PDF, JPG, PNG, dan format tidak didukung.
- File size boundary pada 5 MiB.
- Loan principal dan tenure boundary.
- Loan calculation.
- Application approval dan rejection.
- Partial payment, full payment, invalid payment, dan duplicate UTR.

Dokumen utama: [`manual-testing/test-data/test-data-matrix.md`](manual-testing/test-data/test-data-matrix.md).

Status persiapan tetap In Progress sampai seluruh fixture tersedia dan telah diverifikasi.

## Working Rules

1. Pisahkan hasil eksplorasi dari formal test execution.
2. Setiap test case harus memiliki test steps dan expected result sebelum dieksekusi.
3. Status PASS atau FAIL hanya diberikan berdasarkan hasil eksekusi test case.
4. Evidence dikumpulkan saat formal test execution.
5. Jangan membuat defect tanpa temuan aktual.
6. Bedakan aturan aplikasi Lumen dengan kebijakan pembiayaan Adira Finance.
7. UAT dan field testing harus diberi label simulasi.
8. Jangan mengklaim pengujian integrasi bank atau payment gateway aktual.
9. Gunakan data sintetis untuk seluruh aktivitas pengujian.
10. Catat actual result dan evidence reference untuk setiap test case yang dieksekusi.

## Next Checkpoint

**Test Data Preparation — Fixture Verification**

Planned outputs:

- Synthetic borrower data.
- Eligibility boundary data.
- Valid and invalid document fixtures.
- Verified file sizes.
- Loan calculation data.
- Application lifecycle data.
- Payment and UTR data.
- Test data readiness confirmation.

Setelah persiapan data selesai, tahap berikutnya adalah **Positive Test Execution**.
