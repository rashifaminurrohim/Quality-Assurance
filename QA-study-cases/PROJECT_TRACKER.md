# Project Tracker

**Project:** Loan Financing E2E QA Portfolio  
**SUT:** Lumen Loan Management System  
**Business reference:** Publicly available Adira Finance vehicle financing process

## Status

| Workstream | Status | Catatan |
|---|---|---|
| Repository foundation | In progress | README dan struktur awal disiapkan |
| SUT setup & exploration | Selesai | Aplikasi berjalan lokal |
| Positive E2E execution | Selesai | 1 skenario, 7 tahapan, PASS |
| Business process & scope | Belum dimulai | Perlu difinalisasi dari referensi publik dan kemampuan SUT |
| E2E test plan | Belum dimulai | Termasuk risk-based prioritization |
| Test scenarios & test cases | Belum dimulai | Berdasarkan scope yang disetujui |
| RTM | Belum dimulai | Hubungkan requirement, scenario, dan test case |
| Negative & boundary testing | Belum dimulai | Belum ada hasil yang boleh diklaim |
| Defect management | Belum dimulai | Catat hanya defect yang benar-benar ditemukan |
| UAT plan | Belum dimulai | Simulasi; bukan UAT bisnis aktual |
| Final report | Belum dimulai | Ringkasan hasil, coverage, risiko, dan batasan |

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
