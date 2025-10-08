//
//  PokemonListModel.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 07/10/25.
//

import Foundation

struct PokemonListModel: Codable {
    let count: Int?
    let next: String?
    let results: [PokemonResponse]
}


struct PokemonResponse: Codable {
    let name: String?
    let url: String?
}
