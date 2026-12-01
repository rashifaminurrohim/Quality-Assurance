# Test Scope

## In scope

- Registrasi dan akses borrower.
- Pengisian data personal dan pemeriksaan eligibility.
- Upload dokumen pendukung.
- Konfigurasi dan pengajuan pinjaman.
- Review dan sanction oleh role terkait.
- Pencatatan disbursement.
- Pencatatan pembayaran, outstanding balance, dan loan closure.
- Validasi status dan riwayat proses.

## Out of scope

- Sistem internal Adira Finance.
- Integrasi bank atau transfer dana nyata.
- Payment gateway dan verifikasi transaksi eksternal.
- Validasi kebijakan kredit internal Adira yang tidak tersedia untuk publik.
- UAT dengan business user Adira.
- Pengujian produksi.

## Pendekatan

Pengujian dilakukan pada Lumen secara lokal. Requirement yang berasal dari kemampuan Lumen harus dibedakan dari kebutuhan bisnis yang disimpulkan dari referensi publik. Setiap asumsi harus diberi label dan divalidasi sebelum dijadikan expected result.
