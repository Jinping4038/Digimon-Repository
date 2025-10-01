//
//  NetworkError.swift
//  Digimon
//
//  Created by Jin Zhang on 9/30/25.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case noData
    case invalidResponse
    case parsingDataFailed
}
