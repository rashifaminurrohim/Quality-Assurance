# QA Study Cases

This repository contains practical QA study cases covering manual testing, test automation, and performance testing. It documents my learning progress, demonstrates practical testing skills, and serves as part of my QA portfolio.

## 1. Manual Testing

**System Under Test: OpenMRS Reference Application**

- Application: [OpenMRS Demo](https://demo.openmrs.org/openmrs/login.htm)
- Environment: Public Demo
- Test Type: Functional Testing, Exploratory Testing
- Tools: Google Sheets, Chrome DevTools

Testing activities:

- Explore application features and workflows.
- Create test scenarios and test cases.
- Perform manual functional testing.
- Identify and reproduce defects.
- Document findings through structured bug reports.

Deliverables:

- Test cases
- Bug reports
- Screenshots and testing evidence

## 2. Automation Testing

### 2.1 API Testing

**System Under Test: ReqRes API**

- API Documentation: [ReqRes](https://reqres.in/docs)
- Base URL: `https://reqres.in/api`
- Environment: Public Test API
- Tools: Postman, Java, RestAssured, JUnit

Test scenarios:

- GET single user by ID (`GET /api/users/2`)
- Login with missing password (`POST /api/login`)
- Validate HTTP status codes and response body.
- Implement assertions for response data.
- Execute and document automated test scripts.

Deliverables:

- API automation scripts
- Postman collection
- Execution evidence and reports

### 2.2 UI Testing

**System Under Test: OpenMRS Reference Application**

- Application: [OpenMRS Demo](https://demo.openmrs.org/openmrs/login.htm)
- Environment: Public Demo
- Test Type: UI Functional Testing
- Test Data: Excel
- Tools: Selenium WebDriver, Java, JUnit

Test scenarios:

- Login using invalid credentials.
- Login using valid hardcoded credentials and selected location.
- Perform data-driven login using credentials and location data from Excel.
- Validate application behavior through assertions.
- Capture screenshots and execution reports.

Deliverables:

- UI automation scripts
- Test data files
- Execution evidence and reports

## 3. Performance Testing

**System Under Test: Dummy REST API**

- Environment: Local Test Environment
- Base URL: `http://localhost:<port>`
- Test Type: Load Testing
- Tools: k6

Testing activities:

- Test GET and POST API endpoints.
- Simulate 500–1,000 Virtual Users with gradual ramp-up.
- Analyze response time, throughput, and error rate.
- Evaluate system behavior under different load conditions.
- Provide recommendations based on test results.

Deliverables:

- Performance test scripts
- Execution results
- Performance analysis and recommendations

## 4. Tools & Technologies

| Category            | Tools                             |
| ------------------- | --------------------------------- |
| Manual Testing      | Google Sheets, Chrome DevTools    |
| API Testing         | Postman, Java, RestAssured, JUnit |
| UI Testing          | Selenium WebDriver, Java, JUnit   |
| Test Data           | Excel                             |
| Performance Testing | k6                                |
| Documentation       | Markdown, Google Sheets, PDF      |
| Version Control     | Git, GitHub                       |

## 5. Repository Structure

```text
QA-study-cases/
├── README.md
├── manual-testing/
│   ├── test-cases/
│   ├── bug-reports/
│   └── evidence/
├── automation-testing/
│   ├── api-testing/
│   ├── ui-testing/
│   ├── test-data/
│   └── reports/
└── performance-testing/
    ├── scripts/
    └── reports/
```

## 6. Project Status

**Work in Progress**

Each section will be updated as testing activities are completed. Test results, findings, and conclusions will be documented based on actual execution and supporting evidence.

## Notes

- This repository is intended for learning and portfolio purposes.
- OpenMRS and ReqRes are public demo/testing services. Their availability and behavior may change.
- Only sample or dummy data will be used.
- Credentials and sensitive information will not be committed to this repository.
- Performance testing will use a controlled local environment rather than generating heavy traffic against public services.
