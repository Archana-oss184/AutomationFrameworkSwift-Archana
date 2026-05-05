//
//  LoginPage.swift
//  AutomationFrameworkSwiftUITests
//
//  Created by Archana R on 5/4/26.
//

//import Foundation
import XCTest

class LoginPage {

    let app = XCUIApplication()

    // MARK: - Elements
    var usernameField: XCUIElement {
        app.textFields["username"]
    }

    var passwordField: XCUIElement {
        app.secureTextFields["password"]
    }

    var loginButton: XCUIElement {
        app.buttons["login"]
    }

    // MARK: - Actions
    func enterUsername(_ username: String) {
        usernameField.tap()
        usernameField.typeText(username)
    }

    func enterPassword(_ password: String) {
        passwordField.tap()
        passwordField.typeText(password)
    }

    func tapLogin() {
        loginButton.tap()
    }

    func login(username: String, password: String) {
        enterUsername(username)
        enterPassword(password)
        tapLogin()
    }
}
