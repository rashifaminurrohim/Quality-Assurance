# Test Cases

## 1. Test Case Information

| Item              | Description                  |
| ----------------- | ---------------------------- |
| System Under Test | Lumen Loan Management System |
| Test Type         | Manual Functional Testing    |
| Test Data         | Synthetic                    |
| Execution Status  | Not Executed                 |

## 2. Test Cases

### TC-001 — Borrower Registration

| Field           | Description                                                                               |
| --------------- | ----------------------------------------------------------------------------------------- |
| Scenario        | TS-001                                                                                    |
| Requirement     | LUM-REQ-001                                                                               |
| Priority        | Low                                                                                       |
| Type            | Positive                                                                                  |
| Precondition    | Borrower belum memiliki akun                                                              |
| Test Steps      | 1. Buka halaman registrasi. 2. Isi seluruh field dengan data valid. 3. Submit registrasi. |
| Expected Result | Akun berhasil dibuat dan borrower dapat masuk ke portal.                                  |

### TC-002 — Duplicate Email Registration

| Field           | Description                                                                              |
| --------------- | ---------------------------------------------------------------------------------------- |
| Scenario        | TS-001                                                                                   |
| Requirement     | LUM-REQ-001                                                                              |
| Priority        | Low                                                                                      |
| Type            | Negative                                                                                 |
| Precondition    | Email sudah terdaftar                                                                    |
| Test Steps      | 1. Buka halaman registrasi. 2. Gunakan email yang sudah terdaftar. 3. Submit registrasi. |
| Expected Result | Registrasi ditolak dan sistem menampilkan informasi yang sesuai.                         |

### TC-003 — Eligibility with Valid Data

| Field           | Description                                                                                                                                                    |
| --------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Scenario        | TS-002                                                                                                                                                         |
| Requirement     | LUM-REQ-002                                                                                                                                                    |
| Priority        | Medium                                                                                                                                                         |
| Type            | Positive                                                                                                                                                       |
| Precondition    | Borrower sudah login                                                                                                                                           |
| Test Steps      | 1. Isi data personal yang valid. 2. Gunakan usia 23–50 tahun, pendapatan minimal ₹25.000, dan employment status Salaried atau Self-Employed. 3. Simpan data. |
| Expected Result | Eligibility checks passed dan data berhasil disimpan.                                                                                                          |

### TC-004 — Eligibility Boundary Validation

| Field           | Description                                                                                                   |
| --------------- | ------------------------------------------------------------------------------------------------------------- |
| Scenario        | TS-002                                                                                                        |
| Requirement     | LUM-REQ-002                                                                                                   |
| Priority        | Medium                                                                                                        |
| Type            | Boundary                                                                                                      |
| Precondition    | Borrower sudah login                                                                                          |
| Test Steps      | 1. Uji usia 22, 23, 50, dan 51 tahun. 2. Uji pendapatan ₹24.999 dan ₹25.000. 3. Simpan setiap variasi data. |
| Expected Result | Usia 23 dan 50 tahun serta pendapatan ₹25.000 memenuhi batas; nilai di luar batas ditolak.                   |

### TC-005 — Unsupported Salary Slip Format

| Field           | Description                                                                                        |
| --------------- | -------------------------------------------------------------------------------------------------- |
| Scenario        | TS-003                                                                                             |
| Requirement     | LUM-REQ-003                                                                                        |
| Priority        | Medium                                                                                             |
| Type            | Negative                                                                                           |
| Precondition    | Borrower telah melewati eligibility                                                                |
| Test Steps      | 1. Buka fitur upload salary slip. 2. Pilih file dengan format yang tidak didukung. 3. Upload file. |
| Expected Result | File ditolak dan pesan validasi ditampilkan.                                                       |

### TC-006 — Salary Slip Size Boundary

| Field           | Description                                                                                  |
| --------------- | -------------------------------------------------------------------------------------------- |
| Scenario        | TS-003                                                                                       |
| Requirement     | LUM-REQ-003                                                                                  |
| Priority        | Medium                                                                                       |
| Type            | Boundary                                                                                     |
| Precondition    | Borrower telah melewati eligibility                                                          |
| Test Steps      | 1. Upload file valid berukuran maksimal 5 MiB. 2. Ulangi dengan file lebih besar dari 5 MiB. |
| Expected Result | File sampai dengan 5 MiB diterima; file di atas 5 MiB ditolak.                               |

### TC-007 — Loan Calculation Verification

| Field           | Description                                                                                        |
| --------------- | -------------------------------------------------------------------------------------------------- |
| Scenario        | TS-004                                                                                             |
| Requirement     | LUM-REQ-004                                                                                        |
| Priority        | Critical                                                                                           |
| Type            | Positive                                                                                           |
| Precondition    | Borrower telah memenuhi eligibility dan dokumen tersedia                                           |
| Test Steps      | 1. Masukkan principal ₹150.000. 2. Masukkan tenor 180 hari. 3. Periksa bunga dan total repayment. |
| Expected Result | Bunga ₹8.876,71 dan total repayment ₹158.876,71 berdasarkan simple interest 12% p.a.             |

### TC-008 — Loan Amount Boundary

| Field           | Description                                                                                      |
| --------------- | ------------------------------------------------------------------------------------------------ |
| Scenario        | TS-004                                                                                           |
| Requirement     | LUM-REQ-004                                                                                      |
| Priority        | Critical                                                                                         |
| Type            | Boundary                                                                                         |
| Precondition    | Borrower siap mengonfigurasi pinjaman                                                            |
| Test Steps      | 1. Uji principal ₹50.000. 2. Uji ₹500.000. 3. Uji nilai di bawah minimum dan di atas maksimum. |
| Expected Result | Nilai dalam rentang ₹50.000–₹500.000 diterima; nilai di luar rentang ditolak.                 |

### TC-009 — Tenure Boundary

| Field           | Description                                                                                                    |
| --------------- | -------------------------------------------------------------------------------------------------------------- |
| Scenario        | TS-004                                                                                                         |
| Requirement     | LUM-REQ-004                                                                                                    |
| Priority        | Critical                                                                                                       |
| Type            | Boundary                                                                                                       |
| Precondition    | Borrower siap mengonfigurasi pinjaman                                                                          |
| Test Steps      | 1. Uji tenor 30 hari. 2. Uji 365 hari. 3. Uji tenor di luar rentang dan nilai pecahan jika input memungkinkan. |
| Expected Result | Tenor berupa bilangan hari dalam rentang 30–365 diterima; nilai di luar ketentuan ditolak.                    |

### TC-010 — Application Submission

| Field           | Description                                                                            |
| --------------- | -------------------------------------------------------------------------------------- |
| Scenario        | TS-005                                                                                 |
| Requirement     | LUM-REQ-005                                                                            |
| Priority        | High                                                                                   |
| Type            | Positive                                                                               |
| Precondition    | Data personal dan salary slip telah tersedia                                           |
| Test Steps      | 1. Pilih principal dan tenor valid. 2. Periksa ringkasan pinjaman. 3. Submit aplikasi. |
| Expected Result | Aplikasi berhasil dikirim, memiliki application reference, dan berstatus Applied.      |

### TC-011 — Sanction Approval

| Field           | Description                                                                       |
| --------------- | --------------------------------------------------------------------------------- |
| Scenario        | TS-006                                                                            |
| Requirement     | LUM-REQ-006                                                                       |
| Priority        | High                                                                              |
| Type            | Positive                                                                          |
| Precondition    | Aplikasi berstatus Applied                                                        |
| Test Steps      | 1. Login sebagai Sanction. 2. Buka aplikasi. 3. Review data. 4. Approve aplikasi. |
| Expected Result | Aplikasi berubah menjadi Sanctioned dan siap untuk proses disbursement.           |

### TC-012 — Sanction Rejection

| Field           | Description                                                                    |
| --------------- | ------------------------------------------------------------------------------ |
| Scenario        | TS-006                                                                         |
| Requirement     | LUM-REQ-006                                                                    |
| Priority        | High                                                                           |
| Type            | Negative                                                                       |
| Precondition    | Aplikasi berstatus Applied                                                     |
| Test Steps      | 1. Login sebagai Sanction. 2. Buka aplikasi. 3. Pilih rejection.               |
| Expected Result | Aplikasi berubah menjadi Rejected dan tidak dapat dilanjutkan ke disbursement. |

### TC-013 — Disbursement after Sanction

| Field           | Description                                                                                 |
| --------------- | ------------------------------------------------------------------------------------------- |
| Scenario        | TS-007                                                                                      |
| Requirement     | LUM-REQ-007                                                                                 |
| Priority        | Critical                                                                                    |
| Type            | Positive                                                                                    |
| Precondition    | Pinjaman berstatus Sanctioned                                                               |
| Test Steps      | 1. Login sebagai Disbursement. 2. Buka pinjaman yang disetujui. 3. Konfirmasi disbursement. |
| Expected Result | Status pinjaman berubah menjadi Disbursed.                                                  |

### TC-014 — Payment Recording

| Field           | Description                                                                                                                |
| --------------- | -------------------------------------------------------------------------------------------------------------------------- |
| Scenario        | TS-008                                                                                                                     |
| Requirement     | LUM-REQ-008                                                                                                                |
| Priority        | Critical                                                                                                                   |
| Type            | Positive                                                                                                                   |
| Precondition    | Pinjaman berstatus Disbursed dan memiliki outstanding balance                                                              |
| Test Steps      | 1. Login sebagai Collection. 2. Pilih pinjaman. 3. Masukkan nominal pembayaran parsial dan UTR unik. 4. Simpan pembayaran. |
| Expected Result | Pembayaran tercatat dan outstanding balance berkurang sesuai nominal pembayaran.                                           |

### TC-015 — Invalid Payment Amount

| Field           | Description                                                                                                                   |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| Scenario        | TS-008                                                                                                                        |
| Requirement     | LUM-REQ-008                                                                                                                   |
| Priority        | Critical                                                                                                                      |
| Type            | Negative                                                                                                                      |
| Precondition    | Pinjaman berstatus Disbursed                                                                                                  |
| Test Steps      | 1. Masukkan nominal pembayaran nol atau negatif. 2. Ulangi dengan nominal melebihi outstanding balance. 3. Submit pembayaran. |
| Expected Result | Pembayaran tidak valid ditolak dan outstanding balance tidak berubah.                                                         |

### TC-016 — Duplicate Payment Reference

| Field           | Description                                                                                          |
| --------------- | ---------------------------------------------------------------------------------------------------- |
| Scenario        | TS-008                                                                                               |
| Requirement     | LUM-REQ-008                                                                                          |
| Priority        | Critical                                                                                             |
| Type            | Negative                                                                                             |
| Precondition    | Sebuah UTR sudah pernah digunakan pada pembayaran                                                    |
| Test Steps      | 1. Buat pembayaran baru. 2. Gunakan UTR yang sama dengan transaksi sebelumnya. 3. Submit pembayaran. |
| Expected Result | Pembayaran ditolak karena UTR sudah digunakan.                                                       |

### TC-017 — Full Payment and Loan Closure

| Field           | Description                                                                                                                               |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------------------- |
| Scenario        | TS-009                                                                                                                                    |
| Requirement     | LUM-REQ-009                                                                                                                               |
| Priority        | Critical                                                                                                                                  |
| Type            | Positive                                                                                                                                  |
| Precondition    | Pinjaman berstatus Disbursed dan outstanding balance diketahui                                                                            |
| Test Steps      | 1. Masukkan pembayaran sebesar outstanding balance. 2. Gunakan UTR unik. 3. Submit pembayaran. 4. Periksa status dan outstanding balance. |
| Expected Result | Outstanding balance menjadi nol dan status pinjaman berubah menjadi Closed.                                                               |

### TC-018 — Supported Salary Slip Upload

| Attribute        | Description                                                                                                                                                                                                                                                                 |
| ---------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Test Case ID     | TC-018                                                                                                                                                                                                                                                                      |
| Test Scenario ID | TS-003                                                                                                                                                                                                                                                                      |
| Requirement ID   | LUM-REQ-003                                                                                                                                                                                                                                                                 |
| Priority         | Medium                                                                                                                                                                                                                                                                      |
| Test Type        | Positive                                                                                                                                                                                                                                                                    |
| Test Data        | TD-FILE-001, TD-FILE-002, TD-FILE-003                                                                                                                                                                                                                                       |
| Preconditions    | Borrower is registered and has access to the loan application form                                                                                                                                                                                                          |
| Status           | Not Executed                                                                                                                                                                                                                                                                |
| Test Steps       | 1. Log in as a registered borrower. 2. Navigate to the loan application form. 3. Upload a valid PDF salary slip below 5 MiB. 4. Verify the upload result. 5. Repeat the upload using a valid JPG file below 5 MiB. 6. Repeat the upload using a valid PNG file below 5 MiB. |
| Expected Result  | - PDF, JPG, and PNG files are accepted by the application.<br />- The application displays a successful upload confirmation.<br />- The uploaded document is associated with the borrower's application.                                                                  |

## 3. Execution Record

Seluruh test case di atas berstatus **Not Executed**.

| Test Case        | Actual Result     | Status       | Evidence      |
| ---------------- | ----------------- | ------------ | ------------- |
| TC-001 to TC-017 | Pending execution | Not Executed | Not Available |

Hasil aktual, status PASS/FAIL/BLOCKED, dan evidence akan diisi saat formal test execution.
