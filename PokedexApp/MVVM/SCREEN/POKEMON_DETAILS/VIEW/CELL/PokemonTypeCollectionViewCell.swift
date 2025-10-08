//
//  PokemonTypeCollectionViewCell.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 07/10/25.
//

import UIKit

class PokemonTypeCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var pokemonType: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        pokemonType.text = ""
        pokemonType.textColor = .white
        layer.cornerRadius = 15
    }

}
