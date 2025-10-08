//
//  PokemonListViewModel.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 07/10/25.
//

import Foundation
import Combine

final class PokemonListViewModel: ObservableObject {
    
    // MARK: - Variables and Constants
    var cancellables = Set<AnyCancellable>()
    var authentication_error = PassthroughSubject<ApiError, Never>()
    @Published var pokemonList: PokemonListModel?
    
    // MARK: -  Fetch Pokemon List
    func fetchPokemonList() {
        let webserviceURL = AppURL.pokemonList
            .appending("limit", value: "100")
        
        NetworkManager.shared.getData(endpoint: webserviceURL, apiMethod: Endpoint.GET, parameters: nil, type: PokemonListModel.self)
            .receive(on: RunLoop.main)
            .compactMap { $0 }
            .sink { completion in
                switch completion {
                case .finished:
                    print("sucessfully fetch Pokemon List")
                case .failure(let err):
                    print("Pokemon List Screen Error", err.localizedDescription)
                    self.authentication_error.send(ApiError(title: "Error", description: err.localizedDescription, code: err.code))
                }
            }
        receiveValue: { [weak self] responseData in
            self?.pokemonList = responseData
        }
        .store(in: &self.cancellables)
    }
}


