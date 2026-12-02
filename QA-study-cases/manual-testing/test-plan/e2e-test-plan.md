
# E2E Test Plan

## 1. Test Plan Overview

| Item               | Description                       |
| ------------------ | --------------------------------- |
| Project            | Loan Financing E2E QA Portfolio   |
| System Under Test  | Lumen Loan Management System      |
| Business Reference | Adira Finance — Kredit Motor     |
| Test Type          | Manual Functional and E2E Testing |
| Test Environment   | Local Development                 |
| Test Execution     | Planned                           |
| Test Data          | Synthetic QA Data                 |

## 2. Test Objectives

Pengujian direncanakan untuk memvalidasi:

- Registrasi borrower dan eligibility.
- Pengunggahan dokumen pendukung.
- Perhitungan pokok pinjaman, bunga, dan total pembayaran.
- Pengajuan dan keputusan persetujuan pinjaman.
- Transisi status saat pencairan.
- Pencatatan pembayaran dan perubahan outstanding balance.
- Penutupan pinjaman setelah seluruh kewajiban dibayar.

## 3. Test Scope

### In-Scope

1. Borrower Registration
2. Eligibility
3. Document Upload
4. Loan Calculation
5. Application Submission
6. Sanction / Approval / Rejection
7. Disbursement
8. Collection
9. Loan Closure

### Out-of-Scope

- Katalog dan pemilihan kendaraan.
- Perhitungan DP dan angsuran sesuai kebijakan Adira.
- Survei lapangan aktual.
- Integrasi sistem internal Adira.
- Transfer bank dan payment gateway aktual.
- Security penetration testing.
- Performance testing.

## 4. Test Execution Approach

Pengujian dilakukan secara bertahap.

| Phase | Activity              | Output                           |
| ----- | --------------------- | -------------------------------- |
| 1     | Test scenario design  | Test scenario list               |
| 2     | Test case design      | Test cases with expected results |
| 3     | Requirement mapping   | RTM                              |
| 4     | Test data preparation | Synthetic test data              |
| 5     | Test execution        | Execution records and evidence   |
| 6     | Defect reporting      | Defect records                   |
| 7     | Retesting             | Retest results                   |
| 8     | Regression testing    | Regression results               |
| 9     | Test closure          | Test summary report              |

Test execution baru dimulai setelah skenario, test case, expected result, dan data pengujian tersedia.

## 5. Priority-Based Execution Plan

| Priority | Area                   | Planned Coverage                                                             |
| -------- | ---------------------- | ---------------------------------------------------------------------------- |
| Critical | Loan Calculation       | Formula, valid values, invalid values, and boundary conditions               |
| Critical | Disbursement           | Valid and invalid disbursement conditions, status transition                 |
| Critical | Payment & Loan Closure | Partial payment, full payment, excessive payment, and balance reconciliation |
| High     | Application Submission | Required fields, valid submission, and invalid submission                    |
| High     | Sanction               | Approval, rejection, and invalid status transition                           |
| Medium   | Eligibility            | Valid and invalid borrower information                                       |
| Medium   | Document Upload        | Supported formats, file size, and invalid upload                             |
| Low      | Borrower Registration  | Valid and invalid registration                                               |

Urutan aktual pelaksanaan dapat disesuaikan berdasarkan dependensi antarproses. Skenario E2E membutuhkan data dan tahapan sebelumnya untuk dapat mencapai proses berikutnya.

## 6. Test Environment

| Component        | Configuration                |
| ---------------- | ---------------------------- |
| Application      | Lumen Loan Management System |
| Frontend         | Local development            |
| Backend          | Local development            |
| Database         | Local demo MongoDB           |
| Browser          | Google Chrome                |
| Test Data        | Synthetic                    |
| Execution Method | Manual                       |

Environment harus berada dalam kondisi berjalan dan data pengujian dapat diakses sebelum execution dimulai.

## 7. Test Data Preparation

Data pengujian akan mencakup:

- Borrower dengan data valid.
- Borrower dengan data tidak memenuhi eligibility.
- Dokumen PDF, JPG, dan PNG untuk pengujian upload.
- Nilai loan amount dan tenure valid maupun tidak valid.
- Data pembayaran parsial dan pelunasan.
- Referensi transaksi pembayaran yang berbeda untuk setiap pembayaran.

Data aktual akan ditetapkan pada tahap test case design. Seluruh data harus bersifat sintetis.

## 8. Entry Criteria

Formal test execution dapat dimulai ketika:

1. SUT dapat dijalankan dan diakses.
2. Fitur yang akan diuji tersedia.
3. Test scenarios telah disusun dan ditinjau.
4. Test cases memiliki precondition, steps, dan expected result.
5. RTM telah menghubungkan requirement dengan test case yang relevan.
6. Test data yang diperlukan tersedia.
7. Environment pengujian siap digunakan.

## 9. Exit Criteria

Pengujian dapat dinyatakan selesai untuk satu siklus apabila:

1. Seluruh test case dalam scope siklus tersebut telah dieksekusi atau memiliki alasan penundaan yang terdokumentasi.
2. Hasil PASS, FAIL, dan BLOCKED telah dicatat.
3. Defect yang ditemukan telah didokumentasikan.
4. Retesting telah dilakukan untuk perbaikan yang tersedia.
5. Regression testing telah dilakukan pada area terdampak sesuai kebutuhan.
6. Requirement coverage dan test execution summary telah diperbarui.
7. Risiko dan keterbatasan yang belum terselesaikan telah dilaporkan.

Exit criteria tidak mensyaratkan semua defect harus sudah diperbaiki. Defect yang masih terbuka harus dicantumkan dalam laporan akhir.

## 10. Schedule and Dependencies

Jadwal menggunakan urutan aktivitas, bukan tanggal kalender tetap.

| Sequence | Activity                 | Dependency                             |
| -------- | ------------------------ | -------------------------------------- |
| 1        | Test Scenario Design     | Scope and strategy finalized           |
| 2        | Test Case Design         | Test scenarios available               |
| 3        | RTM Preparation          | Requirements and test cases available  |
| 4        | Test Data Preparation    | Test cases finalized                   |
| 5        | Formal Test Execution    | Entry criteria fulfilled               |
| 6        | Defect Management        | Defects identified during execution    |
| 7        | Retesting and Regression | Fixes available                        |
| 8        | Test Summary             | Execution and defect records available |

## 11. Roles and Responsibilities

| Role                            | Responsibility                                                    |
| ------------------------------- | ----------------------------------------------------------------- |
| QA Tester                       | Test design, execution, evidence collection, and defect reporting |
| Developer                       | Investigate and fix reported defects                              |
| Business User (Simulated)       | Provide simulated business feedback during UAT activities         |
| IT Business Analyst (Simulated) | Review requirement coverage and RTM status                        |

Seluruh peran di atas merupakan representasi workflow portfolio, bukan personel aktual Adira Finance.

## 12. Test Deliverables

- E2E Test Strategy
- E2E Test Plan
- Test Scenarios
- Test Cases
- Requirement Traceability Matrix
- Test Execution Records
- Test Evidence
- Defect Reports
- Retesting and Regression Records
- Test Summary Report

## 13. Risks and Mitigation

| Risk                                                   | Mitigation                                                          |
| ------------------------------------------------------ | ------------------------------------------------------------------- |
| SUT behavior differs from Adira business process       | Document mapping gaps and avoid assuming business equivalence       |
| Test data becomes inconsistent between workflow stages | Maintain controlled synthetic test data                             |
| Local application or database becomes unavailable      | Verify environment before execution and preserve setup instructions |
| Defect cannot be reproduced                            | Record exact steps, inputs, and environment                         |
| Scope expands beyond SUT capability                    | Refer to documented in-scope and out-of-scope boundaries            |

## 14. Current Status

Test strategy and plan have been documented. Test scenario design, test case preparation, RTM, and formal execution remain separate activities and have not yet been completed.
