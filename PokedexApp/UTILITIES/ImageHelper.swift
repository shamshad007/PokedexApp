//
//  ImageHelper.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 08/10/25.
//

import Foundation

class ImageHelper {
    static func pokemonImageUrl(_ url: String) -> String {
        let array = url.components(separatedBy: "/")
        let id = array[array.count-2]
        return String(format: AppURL.baseImageUrl, arguments: [id])
    }
}
