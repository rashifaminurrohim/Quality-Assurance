# QA Portfolio — Loan Financing E2E

Portfolio pengujian manual untuk mengevaluasi alur pengajuan hingga pelunasan pinjaman pada aplikasi **Lumen Loan Management System**.

## Tujuan

Menunjukkan kemampuan dalam:
- memahami proses bisnis pembiayaan;
- menyusun E2E test plan dan risk-based testing;
- merancang serta menjalankan manual test;
- menjaga keterlacakan requirement melalui RTM;
- mencatat dan memvalidasi defect;
- menyusun UAT plan berbasis simulasi.

## Konteks dan batasan

- **Business reference:** proses pembiayaan kendaraan Adira Finance yang tersedia untuk publik.
- **System Under Test (SUT):** Lumen Loan Management System, aplikasi open-source yang dijalankan secara lokal.
- Lumen **bukan** sistem milik atau sistem internal Adira Finance.
- Pengujian dilakukan secara mandiri dengan data sintetis. UAT bersama business user, integrasi bank, dan payment gateway nyata tidak diklaim.

## Alur E2E

`Registration → Eligibility → Document Upload → Application → Sanction → Disbursement → Collection → Loan Closure`

| Tahap | Status |
|---|---|
| Borrower registration | Selesai — PASS |
| Personal details & eligibility | Selesai — PASS |
| Salary slip upload | Selesai — PASS |
| Loan configuration & submission | Selesai — PASS |
| Sanction / approval | Selesai — PASS |
| Disbursement | Selesai — PASS |
| Collection & loan closure | Selesai — PASS |

Status di atas berlaku untuk **satu positive E2E scenario** dengan Loan ID `LM-8996217C`, bukan keseluruhan cakupan pengujian.

## Repository

| Lokasi | Isi |
|---|---|
| `docs/` | Konteks proyek, proses bisnis, dan test scope |
| `manual-testing/` | Test plan, test cases, execution, dan RTM |
| `defect-management/` | Pendekatan dan catatan defect |
| `uat/` | UAT plan dan simulasi |
| `evidence/` | Bukti eksekusi dan defect |
| `applications/` | Source code aplikasi SUT |

## Progress

Lihat [`PROJECT_TRACKER.md`](PROJECT_TRACKER.md) untuk status dan pekerjaan berikutnya.

## Tools

- Lumen Loan Management System
- Browser dan developer tools
- Git
- Dokumentasi Markdown

Detail tools tambahan dicatat hanya jika benar-benar digunakan.
