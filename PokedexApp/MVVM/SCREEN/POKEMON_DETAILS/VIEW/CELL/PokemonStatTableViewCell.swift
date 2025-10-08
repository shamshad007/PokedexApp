//
//  PokemonStatTableViewCell.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 08/10/25.
//

import UIKit

class PokemonStatTableViewCell: UITableViewCell {
    @IBOutlet weak var lblStatName: UILabel!
    @IBOutlet weak var lblStatValue: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
