//
//  DigimonViewModel.swift
//  Digimon
//
//  Created by Jin Zhang on 9/30/25.
//

import Foundation
enum DigimonStatus {
    case Loading
    case loaded([DigimonResponse])
    case failure(Error)
}

class DigimonViewModel: ObservableObject {
    @Published var viewState: DigimonStatus = .Loading
    
    var repository: DigimonRepositoryActions
    
    init(repository: DigimonRepositoryActions) {
        self.repository = repository
    }
    
    func getDigimonData() async {
        await MainActor.run {
            viewState = .Loading
        }
        do {
            let result = try await repository.getDigimonData()
            await MainActor.run {
                viewState = .loaded(result)
            }
        } catch {
            await MainActor.run {
            viewState = .failure(error)
        }
        }
    }
}
