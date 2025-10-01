//
//  Request.swift
//  Digimon
//
//  Created by Jin Zhang on 9/30/25.
//

import Foundation
protocol Requestable {
    //https://digimon-api.vercel.app/api/digimon/
    var baseURL: String { get }
    var path: String { get }
    var type: String { get }
    func createURLRequest() -> URLRequest?
}

extension Requestable {
    var baseURL: String {
        return APIConstant.baseURL
    }
    
    var type: String {
        return "GET"
    }
    
    func createURLRequest() -> URLRequest? {
        guard baseURL.count > 0, path.count > 0 else {
            return nil
        }
        
        guard let url = URL(string: baseURL + path) else {
            return nil
        }
        
        let request = URLRequest(url: url)
        return request
        
    }
}
