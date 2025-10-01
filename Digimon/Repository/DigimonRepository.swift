//
//  DigimonRepository.swift
//  Digimon
//
//  Created by Jin Zhang on 9/30/25.
//

import Foundation
protocol DigimonRepositoryActions {
    func getDigimonData() async throws -> [DigimonResponse]
}

class DigimonRepository {
    let manager: NetworkActions
    init(manager: NetworkActions) {
        self.manager = manager
    }
}

extension DigimonRepository: DigimonRepositoryActions {
    func getDigimonData() async throws -> [DigimonResponse] {
        let digimonRequest = DigimonRequest(path: APIConstant.digimonEndpoint)
        
        let receivedData = try await self.manager.fetchDataFromUrl(urlRequest: digimonRequest, modelType: [DigimonResponse].self)
        return receivedData
    }
}
