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
- Test Data Preparation
- Test Execution and Evidence Collection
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

```text
QA-study-cases/
├── applications/
│   └── Loan-Management-System/
├── docs/
│   ├── 00-project-overview.md
│   ├── 01-business-process.md
│   └── 02-test-scope.md
├── manual-testing/
│   ├── test-plan/
│   ├── test-cases/
│   ├── test-data/
│   └── RTM/
├── defect-management/
├── uat/
├── evidence/
├── PROJECT_TRACKER.md
└── README.md
```

## Current Progress

| Activity                    | Status      |
| --------------------------- | ----------- |
| Repository Foundation       | Completed   |
| SUT Setup & Exploration     | Completed   |
| Business Process Analysis   | Completed   |
| Test Scope Definition       | Completed   |
| E2E Test Strategy & Plan    | Completed   |
| Test Scenario Design        | Completed   |
| Test Case Design            | Completed   |
| RTM Design                  | Completed   |
| Test Data Preparation       | In Progress |
| Positive Test Execution     | Not Started |
| Negative & Boundary Testing | Not Started |
| Defect Management           | Not Started |
| Retesting & Regression      | Not Started |
| UAT Simulation              | Not Started |
| Field Testing Simulation    | Not Started |
| Final Test Report           | Not Started |

## Test Design Summary

| Metric                | Quantity |
| --------------------- | -------: |
| Defined Requirements  |        9 |
| Test Scenarios        |        9 |
| Test Cases            |       18 |
| Design Coverage       |     100% |
| Formal Test Execution |        0 |
| Execution Coverage    |       0% |

Test design mencakup 9 requirements, 9 test scenarios, dan 18 test cases.

Design coverage sebesar 100% menunjukkan bahwa seluruh requirement yang didefinisikan telah memiliki test case terkait. Angka ini tidak menunjukkan bahwa seluruh fungsi aplikasi atau proses bisnis Adira telah tercakup.

Seluruh test case masih berstatus Not Executed. Positive E2E walkthrough sebelumnya merupakan eksplorasi aplikasi, bukan formal test execution.

## Project Documentation

- [Project Tracker](PROJECT_TRACKER.md)
- [Project Overview](docs/00-project-overview.md)
- [Business Process Analysis](docs/01-business-process.md)
- [Test Scope](docs/02-test-scope.md)
- [E2E Test Strategy](manual-testing/test-plan/e2e-test-strategy.md)
- [E2E Test Plan](manual-testing/test-plan/e2e-test-plan.md)
- [Test Scenarios](manual-testing/test-cases/test-scenarios.md)
- [Test Cases](manual-testing/test-cases/test-cases.md)
- [Test Data Matrix](manual-testing/test-data/test-data-matrix.md)
- [Requirement Traceability Matrix](manual-testing/RTM/requirements-traceability-matrix.md)

## Project Boundaries

- Lumen merupakan aplikasi open-source terpisah, bukan sistem internal Adira Finance.
- Referensi Adira digunakan untuk memahami proses bisnis publik, bukan untuk mengasumsikan aturan internal perusahaan.
- Data pengujian menggunakan data sintetis.
- Tidak ada transfer bank atau payment gateway aktual.
- UAT dan field testing, apabila dilakukan, merupakan simulasi independen.
- Hasil pengujian hanya berlaku untuk fungsi dan environment SUT yang benar-benar diuji.
- Test results dan defects hanya dicatat berdasarkan hasil aktual formal test execution.
