//
//  NetworkManager.swift
//  Digimon
//
//  Created by Jin Zhang on 9/30/25.
//

import Foundation

protocol NetworkActions {
    func fetchDataFromUrl<T: Decodable>(urlRequest: Requestable, modelType: T.Type) async throws -> T
}


class NetworkManager {
    let sessionable: NetworkManagerSessionable
    init(sessionable: NetworkManagerSessionable = URLSession.shared) {
        self.sessionable = sessionable
    }
}

extension NetworkManager: NetworkActions {
    func fetchDataFromUrl<T>(urlRequest: any Requestable, modelType: T.Type) async throws -> T where T : Decodable {
        guard let request = urlRequest.createURLRequest() else {
            throw NetworkError.invalidURL
        }
        
        do {
            let (data, response) = try await self.sessionable.data(for: request, delegate: nil)
            if response.isValidResponse(){
                let receivedData = try JSONDecoder().decode(modelType.self, from: data)
                return receivedData
            } else {
                throw NetworkError.invalidResponse
            }
        } catch {
            throw error
        }
    }
    
    
}
