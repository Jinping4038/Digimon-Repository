//
//  NetworkManagerSessionable.swift
//  Digimon
//
//  Created by Jin Zhang on 9/30/25.
//

import Foundation
protocol NetworkManagerSessionable {
    func data(for request: URLRequest, delegate: URLSessionTaskDelegate?) async throws -> (Data, URLResponse)
}

extension URLSession: NetworkManagerSessionable {
    func data(for request: URLRequest, delegate: URLSessionTaskDelegate?) async throws -> (Data, URLResponse) {
        return try await self.data(for: request)
    }
}
