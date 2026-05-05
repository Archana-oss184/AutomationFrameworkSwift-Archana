//
//  BaseTest.swift
//  AutomationFrameworkSwiftUITests
//
//  Created by Archana R on 5/4/26.
//

//import Foundation
import XCTest

class BaseTest: XCTestCase {

    let app = XCUIApplication()

    override func setUp() {
        super.setUp()

        continueAfterFailure = false

        // Launch app fresh for every test
        app.launch()
    }

    override func tearDown() {

        // Clean exit after test
        app.terminate()

        super.tearDown()
    }
}
