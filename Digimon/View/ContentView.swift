//
//  ContentView.swift
//  Digimon
//
//  Created by Jin Zhang on 9/30/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var digimonViewModel = DigimonViewModel(repository: DigimonRepository(manager: NetworkManager()))
    
    
    var body: some View {
        VStack {
            switch digimonViewModel.viewState {
            case .Loading:
                ProgressView()
            case .loaded(let digimons):
                displayDigimonList(digimons: digimons)
            case .failure(let error):
                showError(error: error)
            }
        }
        .task {
            await digimonViewModel.getDigimonData()
        }
       
    }
    @ViewBuilder
    func displayDigimonList(digimons: [DigimonResponse]) -> some View {
        List(digimons, id: \.name){ digimon in
            DigimonListCell(digimon: digimon)
        }
    }
    
    @ViewBuilder
    func showError(error: Error) -> some View {
        Text("Error\(error)")
    }
    
}

#Preview {
    ContentView()
}
