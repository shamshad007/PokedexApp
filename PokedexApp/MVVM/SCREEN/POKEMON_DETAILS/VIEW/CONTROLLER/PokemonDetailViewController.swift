//
//  PokemonDetailViewController.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 07/10/25.
//

import UIKit
import SDWebImage
import Combine

class PokemonDetailViewController: UIViewController {
    
    //MARK: IBOutlet
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var pokemonOrder: UILabel!
    @IBOutlet weak var headerView: UIView!
    @IBOutlet weak var pokemonBaselineView: UIView!
    @IBOutlet weak var pokemonImageView: UIImageView!
    @IBOutlet weak var pokemonLabel: UILabel!
    @IBOutlet weak var tblViewStat: UITableView!
    @IBOutlet weak var pokemonTypeCollectionView: UICollectionView!
    @IBOutlet weak var weightLabel: UILabel!
    @IBOutlet weak var heightLabel: UILabel!
    
    //MARK: View Model Object
    var pokemonDetailsViewModel: PokemonDetailsViewModel = .init()
    var cancellable: Set<AnyCancellable> = .init()
    
    //MARK: Variables and Constants
    var pokemon: PokemonResponse?
    var pokemonDetail: PokemonDetailResponse?
    static let pokemonBaselineHeight = CGFloat(50)
    private let pokemonInformationBackgroundColor: UIColor = .white
    private let cellWidth = 85.0
    private let cellHeight = 36.5
    
    //MARK: View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.setup()
        self.getDetails()
        self.subscribeToPokemonDetails()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.setupNavigationController()
    }
    
    //MARK: Functions
    private func setupNavigationController() {
        self.navigationController?.isNavigationBarHidden = true
    }
    
    private func setup() {
        self.tblViewStat.dataSource = self
        self.tblViewStat.delegate = self
        self.headerView.backgroundColor = pokemonInformationBackgroundColor
        self.pokemonBaselineView.backgroundColor = pokemonInformationBackgroundColor
        self.pokemonTypeCollectionView.backgroundColor = pokemonInformationBackgroundColor
        
        self.pokemonBaselineView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
        
        self.pokemonOrder.text = ""
        self.pokemonLabel.text = pokemon?.name?.capitalized
        self.pokemonImageView.image = nil
//        self.pokemonImageView.sd_setImage(with: URL(string: ImageHelper.pokemonImageUrl(pokemon?.url ?? ""))) { image, error, cacheType, url in
//            self.headerView.backgroundColor = image?.randomColor
//        }
    }
    
    private func getDetails() {
        if let url = pokemon?.url {
            self.pokemonDetailsViewModel.fetchPokemonDetails(url: URL(string: url) ?? URL(fileURLWithPath: ""))
        }
    }
    
    private func loadData() {
        if let pokemon = pokemonDetail {
            setupPokemonTypesCollectionView()
            self.weightLabel.text = String(format: "%.1f Kg", Double(pokemon.weight)/Double(10))
            self.heightLabel.text = String(format: "%.1f m", Double(pokemon.height)/Double(10))
            self.pokemonOrder.text = "#\(pokemon.order)"
            self.pokemonImageView.sd_setImage(with: URL(string: pokemon.sprites?.other?.official_artwork.front_default ?? "")) { image, error, cacheType, url in
                self.headerView.backgroundColor = image?.randomColor
            }
        }
    }
    
    private func setupPokemonTypesCollectionView() {
        self.pokemonTypeCollectionView.dataSource = self
        self.pokemonTypeCollectionView.delegate = self
        
        self.pokemonTypeCollectionView.register(UINib(nibName: "PokemonTypeCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "pokemonTypeCell")
    }
    
    @IBAction func backButtonPressed(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
}

// MARK: - UICollectionViewDataSource
extension PokemonDetailViewController: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return pokemonDetail?.types.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "pokemonTypeCell", for: indexPath) as? PokemonTypeCollectionViewCell
        cell?.pokemonType.text = pokemonDetail?.types[indexPath.row].type.name.capitalized
        cell?.backgroundColor = PokemonTypeHelper.typeColor(pokemonDetail?.types[indexPath.row].type.name ?? "")
        return cell!
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension PokemonDetailViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        let count = collectionView.numberOfItems(inSection: 0)
        let totalCellWidth = self.cellWidth * Double(count)
        let totalSpacingWidth: Double = 0 * Double(count - 1)
        
        let width = collectionView.frame.width
        let leftInset = (width - CGFloat(totalCellWidth + totalSpacingWidth)) / 2
        let rightInset = leftInset
        
        return UIEdgeInsets(top: 0, left: leftInset, bottom: 0, right: rightInset)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(
            width: self.cellWidth,
            height: self.cellHeight
        )
    }
}

// MARK: - UITableViewDataSource
extension PokemonDetailViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return pokemonDetail?.stats?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PokemonStatTableViewCell", for: indexPath) as? PokemonStatTableViewCell
        
        cell?.lblStatName.text = "\(pokemonDetail?.stats?[indexPath.row].stat.name.capitalized ?? ""):"
        cell?.lblStatValue.text = "\(pokemonDetail?.stats?[indexPath.row].base_stat ?? 0)"
        
        return cell ?? UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 30.0
    }
}

//MARK: Api Response
extension PokemonDetailViewController {
    // get Pokemon Details response
    func subscribeToPokemonDetails() {
        self.pokemonDetailsViewModel.$pokemonDetails.sink { [weak self] responseData in
            guard self != nil else {return}
            if let response = responseData {
                debugPrint("Pokemon Details data: \(response)")
                self?.pokemonDetail = response
                self?.loadData()
            }
            DispatchQueue.main.async {
                self?.pokemonTypeCollectionView.reloadData()
                self?.tblViewStat.reloadData()
            }
        }
        .store(in: &self.cancellable)
    }
}
