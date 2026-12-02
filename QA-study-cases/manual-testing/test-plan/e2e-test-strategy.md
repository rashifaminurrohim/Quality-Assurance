
# E2E Test Strategy

## 1. Purpose

Dokumen ini menjelaskan strategi pengujian end-to-end untuk mengevaluasi alur pinjaman pada Lumen Loan Management System.

Strategi disusun dengan mengacu pada proses bisnis pembiayaan Adira Finance yang tersedia secara publik, tetapi pengujian dilakukan sepenuhnya pada Lumen sebagai SUT terpisah.

Fokus utama adalah memastikan integritas alur pengajuan, perhitungan pinjaman, persetujuan, pencairan, pencatatan pembayaran, dan penutupan pinjaman.

## 2. Testing Objectives

1. Memastikan proses pengajuan pinjaman berjalan sesuai perilaku aplikasi.
2. Memvalidasi akurasi perhitungan bunga dan total pembayaran.
3. Memastikan transisi status pinjaman sesuai tahapan proses.
4. Memastikan pencairan hanya dapat dilakukan pada pinjaman yang memenuhi kondisi aplikasi.
5. Memvalidasi pencatatan pembayaran dan outstanding balance.
6. Memastikan pinjaman ditutup ketika kewajiban telah lunas.
7. Mengidentifikasi, mendokumentasikan, dan memvalidasi defect yang ditemukan.

## 3. Testing Approach

Pengujian menggunakan pendekatan manual dan risk-based testing.

| Testing Approach         | Application                                                    |
| ------------------------ | -------------------------------------------------------------- |
| Functional Testing       | Memvalidasi fungsi setiap tahapan pinjaman                     |
| End-to-End Testing       | Memvalidasi alur dari registrasi hingga loan closure           |
| Negative Testing         | Memeriksa penolakan input dan proses yang tidak valid          |
| Boundary Value Analysis  | Memeriksa batas nominal, tenor, dan nilai pembayaran           |
| State Transition Testing | Memvalidasi perubahan status application dan loan              |
| Calculation Testing      | Memverifikasi bunga, total pembayaran, dan outstanding balance |
| Regression Testing       | Memastikan fungsi terkait tetap berjalan setelah perbaikan     |

Teknik pengujian dipilih berdasarkan karakteristik setiap fitur dan risiko kegagalannya.

## 4. Risk-Based Prioritization

Prioritas ditentukan berdasarkan dampak kegagalan terhadap proses pinjaman dan integritas data keuangan.

| Priority | Area                   | Testing Focus                                                 |
| -------- | ---------------------- | ------------------------------------------------------------- |
| Critical | Loan Calculation       | Akurasi bunga dan total kewajiban                             |
| Critical | Disbursement           | Validasi kelayakan pencairan dan transisi status              |
| Critical | Payment & Loan Closure | Akurasi pembayaran, outstanding balance, dan status penutupan |
| High     | Application Submission | Kelengkapan data dan status pengajuan                         |
| High     | Sanction               | Keputusan approval/rejection dan transisi status              |
| Medium   | Eligibility            | Validasi usia, pendapatan, dan pekerjaan                      |
| Medium   | Document Upload        | Validasi format dan ukuran dokumen                            |
| Low      | Borrower Registration  | Pembuatan akun dan validasi registrasi                        |

Critical dan High menjadi prioritas utama dalam perancangan test case dan pelaksanaan pengujian.

## 5. End-to-End Flow

Alur utama yang menjadi dasar pengujian:

`Borrower Registration → Eligibility → Document Upload → Loan Application → Sanction → Disbursement → Collection → Loan Closure`

Setiap tahapan akan diuji berdasarkan precondition, input, expected result, dan keterkaitan dengan tahapan berikutnya.

Skenario alternatif juga akan disusun untuk kondisi seperti eligibility gagal, pengajuan ditolak, pencairan tidak valid, dan pembayaran tidak valid.

## 6. Test Levels and Coverage

| Test Level / Coverage | Focus                                             |
| --------------------- | ------------------------------------------------- |
| Functional            | Perilaku masing-masing fitur                      |
| Integration           | Interaksi antarproses dalam siklus pinjaman       |
| End-to-End            | Keutuhan alur pinjaman dari awal hingga akhir     |
| Regression            | Dampak perubahan terhadap fungsi yang sudah diuji |

Pengujian keamanan mendalam, performance testing, dan integrasi eksternal tidak termasuk dalam checkpoint ini.

## 7. Defect Management Strategy

Setiap defect yang ditemukan saat formal execution akan:

1. Dicatat dengan ID unik.
2. Dilengkapi judul, deskripsi, precondition, steps to reproduce, expected result, dan actual result.
3. Diberikan severity dan priority berdasarkan dampak.
4. Memiliki evidence yang relevan.
5. Dilacak hingga status penyelesaian.
6. Divalidasi kembali melalui retesting.
7. Diikuti regression testing pada area yang terdampak jika diperlukan.

Jira akan digunakan sebagai acuan workflow defect management. Jika menggunakan tracker alternatif, dokumentasi harus menjelaskan bahwa workflow tersebut merupakan simulasi Jira.

Tidak ada defect yang akan dibuat tanpa temuan aktual.

## 8. Test Deliverables

| Deliverable         | Purpose                                     |
| ------------------- | ------------------------------------------- |
| E2E Test Plan       | Rencana pelaksanaan pengujian               |
| Test Scenarios      | Daftar kondisi bisnis yang perlu diuji      |
| Test Cases          | Langkah pengujian dan expected result       |
| RTM                 | Traceability requirement terhadap test case |
| Execution Record    | Hasil aktual setiap test case               |
| Evidence            | Bukti pelaksanaan pengujian                 |
| Defect Report       | Dokumentasi defect aktual                   |
| Test Summary Report | Ringkasan hasil pengujian                   |

## 9. Assumptions and Constraints

- Pengujian dilakukan pada Lumen versi dan environment lokal yang telah disiapkan.
- Data pengujian bersifat sintetis.
- Expected behavior mengacu pada implementasi dan aturan yang tersedia di Lumen.
- Aturan Lumen tidak dianggap sebagai kebijakan kredit Adira Finance.
- Tidak ada transaksi bank atau payment gateway aktual.
- UAT dan field testing hanya akan direpresentasikan sebagai simulasi independen.
- Hasil pengujian tidak dapat digeneralisasikan ke sistem internal Adira Finance.
