//
//  DependencyContainer.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

@MainActor
final class DependencyContainer {
    static let shared = DependencyContainer()

    // MARK: - Network
    let networkClient: NetworkClientProtocol

    // MARK: - Repositories
    let homeRepository: HomeRepositoryProtocol
    let searchRepository: SearchRepositoryProtocol

    // MARK: - ViewModels
    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(repository: homeRepository)
    }

    func makeSearchViewModel() -> SearchViewModel {
        SearchViewModel(repository: searchRepository)
    }

    // MARK: - Initialization
    private init() {
        networkClient = NetworkClient.shared
        homeRepository = HomeRepository(networkClient: networkClient)
        searchRepository = SearchRepository(networkClient: networkClient)
    }
}
