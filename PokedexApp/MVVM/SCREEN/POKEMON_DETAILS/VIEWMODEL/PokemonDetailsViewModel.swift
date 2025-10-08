//
//  PokemonDetailsViewModel.swift
//  PokedexApp
//
//  Created by Md Shamshad Akhtar on 08/10/25.
//

import Foundation
import Combine

final class PokemonDetailsViewModel: ObservableObject {
    
    // MARK: - Variables and Constants
    var cancellables = Set<AnyCancellable>()
    var authentication_error = PassthroughSubject<ApiError, Never>()
    @Published var pokemonDetails: PokemonDetailResponse?
    
    // MARK: -  Fetch Pokemon Details
    func fetchPokemonDetails(url: URL) {
        let webserviceURL = url
        
        NetworkManager.shared.getData(endpoint: webserviceURL, apiMethod: Endpoint.GET, parameters: nil, type: PokemonDetailResponse.self)
            .receive(on: RunLoop.main)
            .compactMap { $0 }
            .sink { completion in
                switch completion {
                case .finished:
                    print("sucessfully fetch Pokemon Details")
                case .failure(let err):
                    print("Pokemon Details Screen Error", err.localizedDescription)
                    self.authentication_error.send(ApiError(title: "Error", description: err.localizedDescription, code: err.code))
                }
            }
        receiveValue: { [weak self] responseData in
            self?.pokemonDetails = responseData
        }
        .store(in: &self.cancellables)
    }
}


