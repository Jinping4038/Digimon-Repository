//
//  DigimonResponse.swift
//  Digimon
//
//  Created by Jin Zhang on 9/30/25.
//

/*[{"name":"Koromon","img":"https://digimon.shadowsmith.com/img/koromon.jpg","level":"In Training"},{"name":"Tsunomon","img":"https://digimon.shadowsmith.com/img/tsunomon.jpg","level":"In Training"},*/

struct DigimonResponse: Decodable {
    let name: String
    let img: String
    let level: String
}
