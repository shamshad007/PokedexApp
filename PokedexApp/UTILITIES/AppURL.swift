//
//  AppURL.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 07/10/25.
//

import Foundation

struct AppURL {
    static let baseUrl = "https://pokeapi.co/api/v2/"
    
    static let all = "pokemon"
    
    static var pokemonList: URL {
        return URL(string: baseUrl + all) ?? URL(fileURLWithPath: "")
    }
    
    static let baseImageUrl = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/%@.png"
    
}
