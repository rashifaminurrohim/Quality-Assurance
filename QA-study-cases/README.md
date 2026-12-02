# QA Portfolio — Loan Financing E2E

Portfolio pengujian perangkat lunak yang berfokus pada proses bisnis pembiayaan, end-to-end testing, risk-based testing, dan defect management.

## Project Overview

| Item               | Description                   |
| ------------------ | ----------------------------- |
| Business Reference | Adira Finance — Kredit Motor |
| System Under Test  | Lumen Loan Management System  |
| Testing Type       | Manual QA                     |
| Environment        | Local Development             |
| Project Status     | In Progress                   |

Portfolio ini menggunakan proses pembiayaan Adira Finance yang tersedia secara publik sebagai referensi bisnis. Pengujian dilakukan pada Lumen, aplikasi open-source terpisah yang bukan merupakan sistem internal Adira Finance.

## Project Objectives

Menunjukkan kemampuan dalam:

- Business Process Analysis
- End-to-End Test Strategy and Planning
- Risk-Based Testing
- Manual Testing and Test Case Design
- Requirement Traceability Matrix (RTM)
- Defect Reporting and Tracking
- Retesting and Regression Testing
- UAT and Field Testing Simulation

## Business Process Reference

Referensi proses bisnis mencakup pemilihan kendaraan, simulasi pembiayaan, pengajuan, validasi, survei, persetujuan kredit, dan serah terima kendaraan.

Pemetaan terhadap kemampuan aktual Lumen didokumentasikan dalam [`docs/01-business-process.md`](docs/01-business-process.md).

## System Under Test

Lumen Loan Management System menyediakan alur pinjaman generik:

`Registration → Eligibility → Document Upload → Application → Sanction → Disbursement → Collection → Loan Closure`

SUT digunakan untuk menguji fungsi pengajuan dan siklus pinjaman yang tersedia. Tidak semua proses pembiayaan kendaraan pada referensi bisnis tersedia di dalam aplikasi.

## Repository Structure

## Current Progress

| Activity                           | Status      |
| ---------------------------------- | ----------- |
| SUT Setup                          | Completed   |
| SUT Exploration                    | Completed   |
| Positive E2E Flow Exploration      | Completed   |
| Business Process Analysis          | Completed   |
| Test Scope Definition              | Completed   |
| E2E Test Strategy & Plan           | Completed   |
| Test Scenario and Test Case Design | Not Started |
| RTM                                | Not Started |
| Formal Test Execution              | Not Started |
| Defect Management                  | Not Started |
| Retesting & Regression Testing     | Not Started |
| UAT Simulation                     | Not Started |

**Exploration note:** Satu alur positif dari borrower registration hingga loan closure telah diamati berhasil selama eksplorasi. Hasil tersebut bukan formal test execution. Test cases, expected results, dan execution evidence belum disiapkan.

```text
QA-study-cases/
├── applications/
│   └── Loan-Management-System/
├── docs/
│   ├── 00-project-overview.md
│   ├── 01-business-process.md
│   └── 02-test-scope.md
├── manual-testing/
├── defect-management/
├── uat/
├── evidence/
├── PROJECT_TRACKER.md
└── README.md
```

## Project Documentation

- [Project Tracker](PROJECT_TRACKER.md)
- [Project Overview](docs/00-project-overview.md)
- [Business Process Analysis](docs/01-business-process.md)
- [Test Scope](docs/02-test-scope.md)
- [E2E Test Strategy](manual-testing/test-plan/e2e-test-strategy.md)
- [E2E Test Plan](manual-testing/test-plan/e2e-test-plan.md)

## Project Boundaries

- Lumen merupakan aplikasi open-source terpisah, bukan sistem internal Adira Finance.
- Referensi Adira digunakan untuk memahami proses bisnis publik, bukan untuk mengasumsikan aturan internal perusahaan.
- Data pengujian menggunakan data sintetis.
- Tidak ada transfer bank atau payment gateway aktual.
- UAT dan field testing, apabila dilakukan, merupakan simulasi independen.
- Hasil pengujian hanya berlaku untuk fungsi dan environment SUT yang benar-benar diuji.
