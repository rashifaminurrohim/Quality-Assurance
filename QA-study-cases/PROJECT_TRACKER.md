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

| Workstream                  | Status      | Notes                                         |
| --------------------------- | ----------- | --------------------------------------------- |
| Repository Foundation       | Completed   | Struktur dan dokumentasi awal                 |
| SUT Setup & Exploration     | Completed   | Aplikasi berhasil dijalankan dan dieksplorasi |
| Business Process Analysis   | Completed   | Proses referensi dan pemetaan SUT             |
| Test Scope Definition       | Completed   | In-scope dan out-of-scope                     |
| E2E Test Strategy & Plan    | Completed   | Strategi dan rencana pengujian                |
| Test Scenario Design        | Completed   | 9 test scenarios                              |
| Test Case Design            | Completed   | 17 test cases                                 |
| RTM Design                  | Completed   | 9 requirements terpetakan                     |
| Test Data Preparation       | Not Started | Data untuk formal execution                   |
| Formal Test Execution       | Not Started | Belum ada test case dieksekusi formal         |
| Negative & Boundary Testing | Not Started | Menunggu execution                            |
| Defect Management           | Not Started | Menunggu temuan aktual                        |
| Retesting & Regression      | Not Started | Menunggu defect dan perbaikan                 |
| UAT Simulation              | Not Started | Persiapan simulasi UAT                        |
| Field Testing Simulation    | Not Started | Simulasi pendampingan pengguna                |
| Final Test Report           | Not Started | Laporan akhir pengujian                       |

## Next Checkpoint

**Test Data Preparation & Formal Test Execution**

Planned outputs:

- Test data set
- Test execution records
- Actual results
- Evidence
- PASS / FAIL / BLOCKED status
- Defect records, if any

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

## Working Rules

1. Pisahkan hasil eksplorasi dari formal test execution.
2. Setiap test case harus memiliki test steps dan expected result sebelum dieksekusi.
3. Status PASS atau FAIL hanya diberikan berdasarkan hasil eksekusi test case.
4. Evidence dikumpulkan saat formal test execution.
5. Jangan membuat defect tanpa temuan aktual.
6. Bedakan aturan aplikasi Lumen dengan kebijakan pembiayaan Adira Finance.
7. UAT dan field testing harus diberi label simulasi.
8. Jangan mengklaim pengujian integrasi bank atau payment gateway aktual.

## Next Checkpoint

**Test Scenario, Test Case & RTM Design**

Planned outputs:

- Test scenario list
- Detailed test cases
- Preconditions and test data
- Expected results
- Requirement Traceability Matrix (RTM)

# Project Tracker

**Project:** Loan Financing E2E QA Portfolio
**SUT:** Lumen Loan Management System
**Business reference:** Publicly available Adira Finance vehicle financing process

## Status

| Workstream                  | Status        | Catatan                                                    |
| --------------------------- | ------------- | ---------------------------------------------------------- |
| Repository foundation       | In progress   | README dan struktur awal disiapkan                         |
| SUT setup & exploration     | Selesai       | Aplikasi berjalan lokal                                    |
| Positive E2E execution      | Selesai       | 1 skenario, 7 tahapan, PASS                                |
| Business process & scope    | Belum dimulai | Perlu difinalisasi dari referensi publik dan kemampuan SUT |
| E2E test plan               | Belum dimulai | Termasuk risk-based prioritization                         |
| Test scenarios & test cases | Belum dimulai | Berdasarkan scope yang disetujui                           |
| RTM                         | Belum dimulai | Hubungkan requirement, scenario, dan test case             |
| Negative & boundary testing | Belum dimulai | Belum ada hasil yang boleh diklaim                         |
| Defect management           | Belum dimulai | Catat hanya defect yang benar-benar ditemukan              |
| UAT plan                    | Belum dimulai | Simulasi; bukan UAT bisnis aktual                          |
| Final report                | Belum dimulai | Ringkasan hasil, coverage, risiko, dan batasan             |

## E2E positive scenario yang sudah dijalankan

- **Loan ID:** `LM-8996217C`
- **Borrower:** QA Borrower One (data sintetis)
- **Loan amount:** ₹150,000
- **Tenure:** 180 hari
- **Interest:** 12% p.a.
- **Total repayment:** ₹158,876.71
- **Pembayaran 1:** ₹50,000 — `QA-UTR-20261201-001`
- **Pembayaran 2:** ₹108,876.71 — `QA-UTR-20261201-002`
- **Hasil akhir:** outstanding ₹0; status `CLOSED`

## Aturan pencatatan

1. Status **PASS/FAIL** hanya diberikan setelah hasil aktual diamati.
2. Rencana pengujian tidak dihitung sebagai eksekusi.
3. Defect hanya dicatat jika ada perilaku aktual yang menyimpang dari expected result yang memiliki dasar.
4. Setiap simulasi diberi label simulasi.
5. Jangan menyamakan aturan Lumen dengan kebijakan Adira Finance.
