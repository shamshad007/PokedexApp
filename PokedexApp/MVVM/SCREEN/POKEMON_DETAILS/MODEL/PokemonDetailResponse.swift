//
//  PokemonDetailResponse.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 07/10/25.
//

import Foundation

struct PokemonDetailResponse: Codable {
    let order: Int
    let name: String
    let height: Int
    let weight: Int
    let types: [PokemonTypeResponse]
    let stats: [Stat]?
    let sprites: Sprites?
}

struct Sprites: Codable {
    let other: Other?
}

struct Other: Codable {
    let official_artwork: OfficialArtwork
    
    enum CodingKeys: String, CodingKey {
        case official_artwork = "official-artwork"
    }
}

struct OfficialArtwork: Codable {
    let front_default: String
}

struct Stat: Codable {
    let base_stat: Int
    let effort: Int
    let stat: StatDetailResponse
}

struct StatDetailResponse: Codable {
    let name: String
    let url: String
}

struct PokemonTypeResponse: Codable {
    let slot: Int
    let type: PokemonTypeDetailResponse
}

struct PokemonTypeDetailResponse: Codable {
    let name: String
    let url: String
}
