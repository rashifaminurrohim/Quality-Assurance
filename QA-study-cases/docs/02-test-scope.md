
# Test Scope

## 1. Objective

Pengujian bertujuan mengevaluasi fungsi utama dalam siklus pinjaman Lumen Loan Management System, mulai dari pengajuan hingga pelunasan.

Pengujian menggunakan proses bisnis pembiayaan Adira Finance yang tersedia secara publik sebagai referensi, dengan penyesuaian terhadap kemampuan aktual SUT.

## 2. In-Scope

| Area                  | Fitur yang diuji                                                     |
| --------------------- | -------------------------------------------------------------------- |
| Borrower Registration | Pembuatan akun dan validasi registrasi                               |
| Eligibility           | Validasi data pribadi, usia, pendapatan, dan pekerjaan               |
| Document Upload       | Format dan ukuran dokumen pendukung                                  |
| Loan Calculation      | Pokok pinjaman, tenor, bunga, dan total pembayaran                   |
| Application           | Penyimpanan dan pengiriman pengajuan                                 |
| Sanction              | Review, approval, rejection, dan perubahan status                    |
| Disbursement          | Konfirmasi pencairan dan perubahan status pinjaman                   |
| Collection            | Pencatatan pembayaran dan validasi nominal                           |
| Loan Closure          | Rekonsiliasi pembayaran, outstanding balance, dan penutupan pinjaman |

## 3. Out-of-Scope

Fitur berikut tidak tersedia atau tidak dapat diverifikasi melalui SUT:

- Pemilihan kendaraan dan katalog motor.
- Simulasi DP dan angsuran sesuai kebijakan produk Adira.
- Survei konsumen dan validasi lapangan aktual.
- Integrasi dengan sistem internal Adira Finance.
- Transfer dana melalui bank secara aktual.
- Pemrosesan pembayaran melalui payment gateway.
- UAT dengan business user Adira secara aktual.
- Pengujian keamanan mendalam dan penetration testing.

## 4. Testing Approach

| Approach            | Objective                                                           |
| ------------------- | ------------------------------------------------------------------- |
| Functional Testing  | Memastikan fungsi berjalan sesuai perilaku yang diharapkan          |
| End-to-End Testing  | Memvalidasi alur pinjaman dari registrasi hingga pelunasan          |
| Negative Testing    | Memvalidasi penolakan input atau proses yang tidak valid            |
| Boundary Testing    | Memeriksa batas nilai input dan aturan bisnis                       |
| Integration Testing | Memeriksa interaksi antarbagian dalam alur aplikasi                 |
| Regression Testing  | Memastikan perubahan tidak merusak fungsi yang sebelumnya berjalan  |
| Risk-Based Testing  | Memprioritaskan fungsi berdasarkan dampak dan kemungkinan kegagalan |

Pendekatan tersebut merupakan rencana pengujian. Pelaksanaannya akan dicatat setelah test scenario dan test case disusun.

## 5. Risk-Based Priority

| Priority | Area                   | Risk Consideration                                                                      |
| -------- | ---------------------- | --------------------------------------------------------------------------------------- |
| Critical | Loan Calculation       | Kesalahan bunga atau total pembayaran dapat menyebabkan ketidaksesuaian nilai kewajiban |
| Critical | Disbursement           | Kesalahan status pencairan dapat menyebabkan ketidaksesuaian siklus pinjaman            |
| Critical | Payment & Loan Closure | Kesalahan pencatatan pembayaran dapat menyebabkan outstanding balance tidak akurat      |
| High     | Application Submission | Data pengajuan yang tidak lengkap atau tidak valid dapat memengaruhi proses berikutnya  |
| High     | Sanction               | Keputusan dan transisi status yang salah dapat memengaruhi kelayakan pencairan          |
| Medium   | Eligibility            | Validasi data yang tidak tepat dapat meloloskan atau menolak pengajuan secara keliru    |
| Medium   | Document Upload        | Dokumen yang tidak sesuai dapat menghambat proses verifikasi                            |
| Low      | Borrower Registration  | Gangguan registrasi dapat menghambat akses pengguna ke aplikasi                         |

Prioritas di atas merupakan penilaian risiko awal untuk portfolio ini, bukan klasifikasi risiko resmi Adira Finance.

## 6. Test Environment

| Component      | Configuration                |
| -------------- | ---------------------------- |
| Application    | Lumen Loan Management System |
| Environment    | Local development            |
| Backend        | Node.js                      |
| Frontend       | Next.js                      |
| Database       | Local demo MongoDB           |
| Browser        | Google Chrome                |
| Test Data      | Synthetic QA data            |
| Execution Type | Manual testing               |

Versi dependency dan konfigurasi teknis mengikuti environment lokal yang digunakan saat pengujian.

## 7. Test Data

Seluruh data pengujian menggunakan data sintetis dan tidak merepresentasikan identitas atau transaksi pelanggan nyata.

Data yang direncanakan mencakup:

- Borrower account.
- Personal and employment information.
- Synthetic salary slip.
- Loan amount and tenure.
- Payment amount and transaction reference.

## 8. Current Testing Status

| Testing Activity              | Status      |
| ----------------------------- | ----------- |
| SUT Exploration               | Completed   |
| Positive E2E Flow Exploration | Completed   |
| Formal Test Scenario Design   | Not Started |
| Formal Test Case Design       | Not Started |
| Positive Test Execution       | Not Started |
| Negative Testing              | Not Started |
| Boundary Testing              | Not Started |
| Regression Testing            | Not Started |
| Defect Validation             | Not Started |
| UAT Simulation                | Not Started |

Satu positive E2E walkthrough telah dilakukan selama eksplorasi. Alur tersebut teramati berhasil dari borrower registration hingga loan closure.

Hasil eksplorasi tidak dikategorikan sebagai formal test execution karena predefined test scenarios, test cases, expected results, dan execution evidence belum disiapkan.

## 9. Limitations and Assumptions

- Lumen merupakan aplikasi open-source terpisah, bukan sistem internal Adira Finance.
- Aturan bisnis yang digunakan mengikuti implementasi Lumen, bukan kebijakan kredit Adira.
- Hasil pengujian hanya berlaku untuk environment dan versi aplikasi yang digunakan.
- Disbursement pada Lumen merupakan pencatatan status dana telah dilepas, bukan transfer bank aktual.
- Collection mencatat pembayaran yang dilaporkan, bukan transaksi yang diverifikasi payment gateway.
- UAT dan field testing dalam portfolio, apabila dilakukan, merupakan simulasi independen.
