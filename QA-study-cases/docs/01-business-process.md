
# Business Process Analysis

## 1. Business Context

Portfolio ini menggunakan proses pengajuan Kredit Motor Baru Adira Finance sebagai referensi proses bisnis publik.

System Under Test (SUT) yang digunakan adalah Lumen Loan Management System, sebuah aplikasi open-source terpisah. Lumen tidak merepresentasikan sistem internal Adira Finance.

Analisis ini bertujuan mengidentifikasi alur bisnis pembiayaan dan memetakan bagian yang dapat diuji menggunakan kemampuan SUT.

## 2. Reference Business Process

Berdasarkan informasi publik Adira Finance, proses pengajuan kredit motor mencakup:

1. **Vehicle Selection** — Konsumen memilih kendaraan dan melihat informasi produk.
2. **Financing Simulation** — Konsumen mengisi lokasi, uang muka (DP), dan tenor untuk memperoleh estimasi angsuran.
3. **Application Submission** — Konsumen mengisi data pengajuan, identitas, alamat, dan informasi pekerjaan.
4. **Application Confirmation** — Konsumen memeriksa dan mengonfirmasi data pengajuan.
5. **Data Verification** — Tim Adira menghubungi konsumen untuk konfirmasi dan validasi.
6. **Customer Survey** — Adira melakukan survei untuk memeriksa kelengkapan dan validitas data.
7. **Credit Approval** — Pengajuan diproses untuk memperoleh keputusan persetujuan kredit.
8. **Vehicle Handover** — Setelah disetujui, proses serah terima kendaraan dilakukan.

## 3. SUT Process

Lumen menyediakan alur pinjaman generik berikut:

1. Borrower Registration
2. Personal Details and Eligibility Check
3. Salary Slip Upload
4. Loan Configuration and Application Submission
5. Sanction / Approval
6. Disbursement
7. Collection and Loan Closure

## 4. Business Process Mapping

| Reference Process        | Lumen Functionality                                  | Mapping   |
| ------------------------ | ---------------------------------------------------- | --------- |
| Vehicle Selection        | Not available                                        | Gap       |
| Financing Simulation     | Loan amount, tenure, and simple-interest calculation | Partial   |
| Application Submission   | Borrower details and loan application                | Partial   |
| Application Confirmation | Application submission                               | Partial   |
| Data Verification        | Sanction review                                      | Partial   |
| Customer Survey          | Not available                                        | Gap       |
| Credit Approval          | Sanction workflow                                    | Available |
| Vehicle Handover         | Not available                                        | Gap       |
| Fund Disbursement        | Disbursement workflow                                | Partial   |
| Installment Collection   | Payment recording and balance update                 | Partial   |

## 5. Scope Interpretation

Testing will focus on the loan lifecycle functionality available in Lumen, particularly:

- Borrower registration and eligibility.
- Document upload.
- Loan amount, tenure, and interest calculation.
- Application submission and approval.
- Disbursement status transition.
- Payment recording and outstanding balance.
- Loan closure.

Vehicle selection, customer survey, actual vehicle handover, real bank transfer, and payment gateway processing are outside the SUT's capabilities and will not be claimed as tested.

## 6. Reference Sources

- Adira Finance — Kredit Motor: https://www.adira.co.id/produk/metalink/kredit-motor
- Adira Finance — FAQ Aplikasi Adiraku: https://www.adira.co.id/informasi_internal/metalink/faq-aplikasi-adiraku

**Note:** This portfolio is an independent QA exercise based on publicly available business information. It is not an official Adira Finance project or an evaluation of Adira's internal systems.
