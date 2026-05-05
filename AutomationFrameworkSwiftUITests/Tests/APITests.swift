//
//  APITests.swift
//  AutomationFrameworkSwiftUITests
//
//  Created by Archana R on 5/5/26.
//

//import Foundation
import XCTest

final class APITests: XCTestCase {

    func testGetAPI() {

        let apiClient = APIClient()
        let expectation = XCTestExpectation(description: "API response received")

        let url = "https://jsonplaceholder.typicode.com/posts/1"

        apiClient.getRequest(urlString: url) { statusCode, data in

            XCTAssertEqual(statusCode, 200, "Expected status code 200")

            XCTAssertNotNil(data, "Response data should not be nil")

            expectation.fulfill()
        }

        wait(for: [expectation], timeout: 5)
    }
}
