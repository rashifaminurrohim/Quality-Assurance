# Test Environment — Motorcycle Financing QA

## 1. Environment Record

| Item | Value | Status |
|---|---|---|
| System Under Test | Mifos X | Selected |
| Environment type | Demo environment | In use |
| Application URL | To be recorded | Not yet confirmed in project documentation |
| Mifos X version/build | To be verified | Not yet confirmed |
| API base URL | To be verified | Access not yet confirmed |
| API documentation | To be identified | Pending |
| Database access | Not confirmed | Do not assume SQL access |
| Browser | To be recorded | Pending |
| Operating system | To be recorded | Pending |
| Test account/role | To be recorded without secrets | Pending |
| Test data | Dummy data only | Required |

Update this file after verifying the actual environment. Do not commit passwords, access tokens, API keys, session cookies, or other secrets.

## 2. Product Configuration Used for Initial Exploration

The `Motorcycle Financing` loan product was configured in the demo with USD currency and simulated loan terms. Refer to [`business-context.md`](business-context.md) for the recorded configuration and its limitations.

The saved product should be re-opened and checked before its configuration is used as the expected baseline for formal test cases.

## 3. Access and Permission Checks

Before API, data, automation, or performance testing, verify:

- The application is reachable and the test account can access the required screens.
- The account has only the roles/permissions needed for the planned tests.
- API endpoints and authentication method are documented or discoverable through an authorized source.
- Database access, if any, is explicitly provided and permitted.
- The environment owner permits the planned test activity.

## 4. Safety and Data Handling

- Use synthetic customer and transaction data.
- Do not use real customer data.
- Do not commit credentials or tokens.
- Sanitize screenshots, logs, and request/response captures.
- Avoid destructive operations unless their impact is understood and the environment is intended for testing.
- Do not perform load or stress testing against a public demo without explicit permission.

## 5. Environment Change Log

| Date | Change | Impact |
|---|---|---|
| 2026-11-30 | Mifos X demo selected as the project SUT | Replaces the earlier OpenMRS-based project scope |
| 2026-11-30 | Motorcycle Financing product configured using USD | USD used because IDR was not available in the selected demo |
