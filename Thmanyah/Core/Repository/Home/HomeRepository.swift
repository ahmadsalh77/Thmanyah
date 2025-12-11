//
//  HomeRepository.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

final class HomeRepository: HomeRepositoryProtocol {

    // MARK: - Properties
    private let networkClient: NetworkClientProtocol

    // MARK: - Initialization
    init(networkClient: NetworkClientProtocol) {
        self.networkClient = networkClient
    }

    // MARK: - HomeRepositoryProtocol
    func fetchSections() async throws -> HomeResponse {
        try await networkClient.request(ThmanyahAPI.home)
    }
}
