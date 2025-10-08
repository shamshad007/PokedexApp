//
//  PokemonTypeHelper.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 08/10/25.
//

import Foundation
import SwiftUI

class PokemonTypeHelper {
    
    static func typeColor(_ type: String) -> UIColor {
        var color: UIColor
        
        switch type {
        case "bug":
            color = UIColor(hexString: "#179A55") ?? UIColor.clear
        case "dark":
            color = UIColor(hexString: "#040706") ?? UIColor.clear
        case "dragon":
            color = UIColor(hexString: "#378A94") ?? UIColor.clear
        case "electric":
            color = UIColor(hexString: "#E0E64B") ?? UIColor.clear
        case "fairy":
            color = UIColor(hexString: "#9E1A44") ?? UIColor.clear
        case "fighting":
            color = UIColor(hexString: "#9F422A") ?? UIColor.clear
        case "fire":
            color = UIColor(hexString: "#B22328") ?? UIColor.clear
        case "flying":
            color = UIColor(hexString: "#90B1C5") ?? UIColor.clear
        case "ghost":
            color = UIColor(hexString: "#363069") ?? UIColor.clear
        case "grass":
            color = UIColor(hexString: "#007C42") ?? UIColor.clear
        case "ground":
            color = UIColor(hexString: "#AD7235") ?? UIColor.clear
        case "ice":
            color = UIColor(hexString: "#7ECFF2") ?? UIColor.clear
        case "poison":
            color = UIColor(hexString: "#642785") ?? UIColor.clear
        case "psychic":
            color = UIColor(hexString: "#AC296B") ?? UIColor.clear
        case "rock":
            color = UIColor(hexString: "#4B190E") ?? UIColor.clear
        case "steel":
            color = UIColor(hexString: "#5C756D") ?? UIColor.clear
        case "water":
            color = UIColor(hexString: "#2648DC") ?? UIColor.clear
        default:
            color = UIColor(hexString: "#B1A5A5") ?? UIColor.clear
        }
        return color
    }
    
}
