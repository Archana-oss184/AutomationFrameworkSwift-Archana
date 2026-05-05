 Automation Framework – XCUITest + API (Swift)


Overview
This project is a scalable test automation framework built using Swift, XCTest, and URLSession.
It supports both UI automation (iOS app testing) and API testing, following a modular and maintainable structure.


Framework Architecture
The framework is designed using Page Object Model (POM) and layered architecture:
AutomationFrameworkUITests
 ├── Base
 │    └── BaseTest.swift
 ├── Pages
 │    └── LoginPage.swift
 ├── Tests
 │    ├── LoginTests.swift
 │    └── APITests.swift
 ├── Utils
 │    ├── APIClient.swift
 │    └── JSONReader.swift
 ├── TestData
 │    └── loginData.json



Testing Layers
1. UI Automation (XCUITest)
Automated iOS app UI validation
Page Object Model implemented
Reusable UI actions
2. API Testing (URLSession)
REST API validation
Status code verification
Async handling using XCTestExpectation
3. Data-Driven Testing
External JSON test data
Separation of test logic and test data



Tools & Technologies
Swift
Xcode
XCTest
XCUITest
URLSession (API Testing)
Page Object Model (POM)
JSON-based test data


How to Run Tests
Run all tests:
Cmd + U


Run UI tests only:
Select AutomationFrameworkUITests scheme
Run tests


Run API tests only:
Select APITests
Run tests


Key Features
Modular framework design
Reusable base test layer
Page Object Model implementation
API + UI test coverage
Data-driven testing support
Scalable structure for CI integration


Future Improvements
CI/CD integration (GitHub Actions / Jenkins)
Parallel test execution
Test reporting dashboards
Enhanced logging & screenshots on failure


Summary
This framework demonstrates:
End-to-end automation capability
UI + backend test integration
Scalable automation design principles
