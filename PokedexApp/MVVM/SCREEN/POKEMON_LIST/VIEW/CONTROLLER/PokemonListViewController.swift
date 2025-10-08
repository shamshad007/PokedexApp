//
//  PokemonListViewController.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 07/10/25.
//

import UIKit
import SDWebImage
import Combine

class PokemonListViewController: UIViewController, UITextFieldDelegate {
    
    //MARK: IBOutlet
    @IBOutlet weak var pokemonCollectionView: UICollectionView!
    @IBOutlet weak var txtSearch: UITextField!
    @IBOutlet weak var viewSearch: UIView!
    
    //MARK: View Model Object
    var pokemonListViewModel: PokemonListViewModel = .init()
    var cancellable: Set<AnyCancellable> = .init()
    
    //MARK: Variables and Constants
    private let itemsPerRow: CGFloat = 2
    private var pokemonList: [PokemonResponse] = []
    private var filteredArray = [PokemonResponse]()
    
    //MARK: View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupCollectionView()
        self.setupUI()
        self.pokemonListViewModel.fetchPokemonList()
        self.subscribeToPokemonList()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.setupNavigationController()
    }
    
    private func setupNavigationController() {
        self.navigationController?.isNavigationBarHidden = false
        self.navigationController?.title = "Pokedex"
    }
    
    //MARK: Functions
    private func setupCollectionView() {
        self.pokemonCollectionView.dataSource = self
        self.pokemonCollectionView.delegate = self
        
        self.pokemonCollectionView.collectionViewLayout = UICollectionViewFlowLayout()
        self.pokemonCollectionView.register(UINib(nibName: "PokemonCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "pokemonCell")
    }
    
    private func setupUI() {
        self.viewSearch.layer.cornerRadius = 10
        self.viewSearch.layer.borderWidth = 1
        self.viewSearch.layer.borderColor = UIColor.black.cgColor
        
        self.txtSearch.delegate = self
        self.txtSearch.addTarget(self, action: #selector(searchRecords(_ :)), for: .editingChanged)
    }
    
    //MARK: Search Record from the list
    @objc func searchRecords(_ textField: UITextField) {
        pokemonList.removeAll()
        if textField.text?.count != 0 {
            for list in filteredArray {
                if let listToSearch = textField.text {
                    let range = list.name?.lowercased().range(of: listToSearch, options: .caseInsensitive, range: nil, locale: nil)
                    if range != nil {
                        pokemonList.append(list)
                    }
                }
            }
        } else {
            for list in filteredArray {
                pokemonList.append(list)
            }
        }
        
        DispatchQueue.main.async {
            self.pokemonCollectionView?.reloadData()
        }
    }
    
    // TextField Delegate
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        self.txtSearch.resignFirstResponder()
        return true
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "pokemonDetailVC" {
            if let pdController = segue.destination as? PokemonDetailViewController {
                if let index = pokemonCollectionView.indexPathsForSelectedItems?.first {
                    pdController.pokemon = pokemonList[index.row]
                }
            }
        }
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
}

// MARK: - UICollectionViewDataSource
extension PokemonListViewController: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return pokemonList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "pokemonCell", for: indexPath) as? PokemonCollectionViewCell
        cell?.pokemonName.text = pokemonList[indexPath.row].name?.capitalized
        cell?.pokemonImage.sd_setImage(with: URL(string: ImageHelper.pokemonImageUrl(pokemonList[indexPath.row].url ?? ""))) { image, error, cacheType, url in
            cell?.backgroundColor = image?.randomColor
        }
        return cell!
    }
}

// MARK: - UICollectionViewDelegate
extension PokemonListViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        performSegue(withIdentifier: "pokemonDetailVC", sender: self)
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension PokemonListViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let collectionWidth = collectionView.frame.width
        let collectionHeight = collectionView.frame.height
        let paddingSpace = PokemonCollectionViewCell.sectionInsets.left * (itemsPerRow + 1)
        let availableWidth = collectionWidth - paddingSpace
        let myCellWidth = availableWidth / itemsPerRow
        let myCellHeight = collectionHeight / 3.5
        
        return CGSize(width: myCellWidth, height: myCellHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return PokemonCollectionViewCell.sectionInsets
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return PokemonCollectionViewCell.sectionInsets.left
    }
    
}

//MARK: Api Response
extension PokemonListViewController {
    // get Pokemon List response
    func subscribeToPokemonList() {
        self.pokemonListViewModel.$pokemonList.sink { [weak self] responseData in
            guard self != nil else {return}
            if let response = responseData {
                debugPrint("Pokemon List: \(response)")
                self?.pokemonList = response.results
                self?.filteredArray = self?.pokemonList ?? []
                
                DispatchQueue.main.async {
                    self?.pokemonCollectionView.reloadData()
                }
            }
        }
        .store(in: &self.cancellable)
    }
}
