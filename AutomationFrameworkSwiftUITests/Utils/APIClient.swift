//
//  APIClient.swift
//  AutomationFrameworkSwiftUITests
//
//  Created by Archana R on 5/5/26.
//

//import Foundation
import Foundation

class APIClient {

    func getRequest(urlString: String,
                    completion: @escaping (Int, Data?) -> Void) {

        guard let url = URL(string: urlString) else {
            completion(0, nil)
            return
        }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in

            let statusCode = (response as? HTTPURLResponse)?.statusCode ?? 0

            completion(statusCode, data)
        }

        task.resume()
    }
}
