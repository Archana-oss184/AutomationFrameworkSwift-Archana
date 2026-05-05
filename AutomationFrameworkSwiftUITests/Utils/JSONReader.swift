//
//  JSONReader.swift
//  AutomationFrameworkSwiftUITests
//
//  Created by Archana R on 5/5/26.
//

//import Foundation
import Foundation

class JSONReader {

    static func readJSON(fileName: String) -> [String: Any]? {

        guard let path = Bundle(for: BaseTest.self)
            .path(forResource: fileName, ofType: "json") else {
            return nil
        }

        guard let data = try? Data(contentsOf: URL(fileURLWithPath: path)) else {
            return nil
        }

        let json = try? JSONSerialization.jsonObject(with: data)

        return json as? [String: Any]
    }
}
