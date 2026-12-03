# Test Scenarios

## 1. Tujuan

Mendefinisikan skenario pengujian untuk siklus pinjaman Lumen berdasarkan hasil eksplorasi dan aturan aplikasi yang didokumentasikan.

## 2. Test Scenario List

| Scenario ID | Area             | Test Scenario                                                | Priority |
| ----------- | ---------------- | ------------------------------------------------------------ | -------- |
| TS-001      | Registration     | Registrasi borrower dengan data valid dan tidak valid        | Low      |
| TS-002      | Eligibility      | Validasi usia, pendapatan, dan employment status             | Medium   |
| TS-003      | Document Upload  | Upload dokumen dengan format dan ukuran berbeda              | Medium   |
| TS-004      | Loan Calculation | Validasi nominal pinjaman, tenor, bunga, dan total repayment | Critical |
| TS-005      | Application      | Submit aplikasi dengan data lengkap dan tidak lengkap        | High     |
| TS-006      | Sanction         | Approval dan rejection terhadap aplikasi                     | High     |
| TS-007      | Disbursement     | Pencairan pinjaman yang memenuhi dan tidak memenuhi kondisi  | Critical |
| TS-008      | Collection       | Pencatatan pembayaran parsial dan pembayaran tidak valid     | Critical |
| TS-009      | Loan Closure     | Penutupan pinjaman setelah pembayaran lunas                  | Critical |

## 3. Scenario Details

### TS-001 — Borrower Registration

- Registrasi dengan data valid.
- Registrasi dengan email yang tidak valid.
- Registrasi menggunakan email yang sudah terdaftar.

### TS-002 — Eligibility

- Borrower memenuhi seluruh kriteria eligibility.
- Usia di bawah atau di atas batas.
- Pendapatan di bawah minimum.
- Employment status tidak memenuhi ketentuan.

### TS-003 — Document Upload

- Upload PDF, JPG, atau PNG yang valid.
- Upload file dengan format tidak didukung.
- Upload file melebihi batas ukuran.

### TS-004 — Loan Calculation

- Perhitungan menggunakan nilai pinjaman dan tenor valid.
- Pengujian batas minimum dan maksimum pinjaman.
- Pengujian batas minimum dan maksimum tenor.
- Validasi formula bunga dan total repayment.

### TS-005 — Application Submission

- Submit aplikasi dengan data lengkap.
- Submit aplikasi dengan data wajib yang belum lengkap.
- Memastikan aplikasi yang dikirim memiliki application reference dan status awal yang sesuai.

### TS-006 — Sanction

- Approval aplikasi yang sedang menunggu review.
- Rejection aplikasi.
- Memastikan perubahan status sesuai keputusan sanction.

### TS-007 — Disbursement

- Disbursement terhadap pinjaman yang telah disetujui.
- Disbursement terhadap pinjaman yang belum memenuhi status.
- Memastikan status berubah sesuai hasil disbursement.

### TS-008 — Collection

- Mencatat pembayaran parsial.
- Mencatat pembayaran sebesar outstanding balance.
- Menolak pembayaran nol atau negatif.
- Menolak pembayaran melebihi outstanding balance.
- Menolak referensi transaksi yang duplikat.

### TS-009 — Loan Closure

- Memastikan pinjaman berstatus closed setelah seluruh kewajiban dibayar.
- Memastikan pinjaman belum closed ketika masih memiliki outstanding balance.

## 4. Notes

- Skenario disusun untuk pengujian manual.
- Expected behavior akan dirinci dalam test cases.
- Aturan dan batas nilai mengikuti dokumentasi Lumen dan perlu dikonfirmasi saat formal execution.
- Skenario belum dieksekusi.
