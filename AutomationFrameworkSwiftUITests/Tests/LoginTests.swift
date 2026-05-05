//
//  LoginTests.swift
//  AutomationFrameworkSwiftUITests
//
//  Created by Archana R on 5/4/26.
//

//import Foundation

//Check basic login fucntion
/*import XCTest

final class LoginTests: BaseTest {

    func testLoginFlow() {

        let loginPage = LoginPage()

        // Example test data
        let username = "testuser"
        let password = "testpass"

        // Perform login
        loginPage.login(username: username, password: password)

        // Simple assertion (replace later with real validation)
        XCTAssertTrue(app.exists)
    }
}*/
/*import XCTest

final class LoginTests: BaseTest {

    func testAppLaunchScreen() {

        // Wait for app to appear
        let exists = app.waitForExistence(timeout: 5)

        XCTAssertTrue(exists, "App should launch within 5 seconds")
    }
}*/

import XCTest

final class LoginTests: BaseTest {

    func testLoginWithJSONData() {

        let loginPage = LoginPage()

        guard let data = JSONReader.readJSON(fileName: "loginData"),
              let user = data["validUser"] as? [String: String] else {
            XCTFail("Test data missing")
            return
        }

        loginPage.login(username: user["username"]!,
                        password: user["password"]!)

        XCTAssertTrue(app.exists)
    }
}
