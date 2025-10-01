//
//  DigimonListCell.swift
//  Digimon
//
//  Created by Jin Zhang on 9/30/25.
//

import SwiftUI

struct DigimonListCell: View {
    let digimon: DigimonResponse
    
    var body: some View {
        HStack{
            AsyncImage(url: URL(string: digimon.img)) {
                phase in
                switch phase {
                case .empty:
                    ProgressView()
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120)
                case .failure:
                    Image(systemName: "xmark.octagon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120)
              
                @unknown default:
                    Rectangle()
                        .background(Color.gray)
                        .scaledToFit()
                        .frame(width: 120)
                    
                }
            }
            VStack(alignment: .leading){
                Text(digimon.name)
                    .font(.largeTitle)
                    .bold()
                Text(digimon.level)
                    .font(.title3)
                
                       .padding(.horizontal, 10)
                       .padding(.vertical, 4)
                       .background(
                        Group {
                            switch digimon.level {
                            case "In Training": Color.orange
                            case "Rookie":
                                Color.blue
                            case "Fresh":
                                Color.green
                            case"Champion":        Color.blue
                            case "Ultimate": Color.purple
                            case "Mega":
                                Color.gray
                            default:
                                Color.brown
                            }
                        })
            }
        }
       
       
        
    }
}

#Preview {
    DigimonListCell(digimon: DigimonResponse(name: "Koromon", img: "https://digimon.shadowsmith.com/img/koromon.jpg", level: "In Training"))
}
