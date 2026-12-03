
# Requirement Traceability Matrix (RTM)

## 1. Requirement Basis

Requirement berikut diturunkan dari dokumentasi dan aturan fungsional Lumen Loan Management System. Requirement ini bukan requirement resmi Adira Finance.

## 2. Requirement List

| Requirement ID | Requirement Description                                                             | Priority |
| -------------- | ----------------------------------------------------------------------------------- | -------- |
| LUM-REQ-001    | Sistem menyediakan registrasi borrower dan validasi akun                            | Low      |
| LUM-REQ-002    | Sistem memvalidasi usia, pendapatan, dan employment status borrower                 | Medium   |
| LUM-REQ-003    | Sistem memvalidasi format dan ukuran salary slip                                    | Medium   |
| LUM-REQ-004    | Sistem menghitung bunga dan total repayment berdasarkan principal, rate, dan tenure | Critical |
| LUM-REQ-005    | Sistem menerima pengajuan pinjaman dengan data yang diperlukan                      | High     |
| LUM-REQ-006    | Sistem menyediakan proses sanction berupa approval atau rejection                   | High     |
| LUM-REQ-007    | Sistem memproses perubahan status pinjaman saat disbursement                        | Critical |
| LUM-REQ-008    | Sistem mencatat pembayaran dan memperbarui outstanding balance                      | Critical |
| LUM-REQ-009    | Sistem menutup pinjaman setelah seluruh outstanding balance dibayar                 | Critical |

## 3. Traceability Matrix

| Requirement ID | Scenario ID | Test Case ID           | Priority | Execution Status |
| -------------- | ----------- | ---------------------- | -------- | ---------------- |
| LUM-REQ-001    | TS-001      | TC-001, TC-002         | Low      | Not Executed     |
| LUM-REQ-002    | TS-002      | TC-003, TC-004         | Medium   | Not Executed     |
| LUM-REQ-003    | TS-003      | TC-005, TC-006         | Medium   | Not Executed     |
| LUM-REQ-004    | TS-004      | TC-007, TC-008, TC-009 | Critical | Not Executed     |
| LUM-REQ-005    | TS-005      | TC-010                 | High     | Not Executed     |
| LUM-REQ-006    | TS-006      | TC-011, TC-012         | High     | Not Executed     |
| LUM-REQ-007    | TS-007      | TC-013                 | Critical | Not Executed     |
| LUM-REQ-008    | TS-008      | TC-014, TC-015, TC-016 | Critical | Not Executed     |
| LUM-REQ-009    | TS-009      | TC-017                 | Critical | Not Executed     |

## 4. Coverage Summary

| Metric                           | Count |
| -------------------------------- | ----: |
| Total Requirements               |     9 |
| Requirements with Test Scenarios |     9 |
| Requirements with Test Cases     |     9 |
| Total Test Scenarios             |     9 |
| Total Test Cases                 |    17 |
| Executed Test Cases              |     0 |

**Design coverage: 100%** — seluruh requirement yang didefinisikan telah memiliki scenario dan test case.

**Execution coverage: 0%** — belum ada test case yang dieksekusi secara formal.

Coverage ini hanya berlaku untuk requirement yang tercantum dalam dokumen ini, bukan keseluruhan proses bisnis Adira Finance.

## 5. Notes

- Requirement ID menggunakan prefix LUM untuk membedakan requirement SUT dari business reference Adira.
- Test case yang belum dieksekusi tidak boleh diberi status PASS atau FAIL.
- RTM diperbarui jika requirement, scenario, atau test case berubah.
- Requirement yang tidak dapat diuji karena keterbatasan SUT harus dicatat sebagai gap atau out-of-scope.
