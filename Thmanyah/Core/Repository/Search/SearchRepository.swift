//
//  SearchRepository.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

final class SearchRepository: SearchRepositoryProtocol {

    // MARK: - Properties
    private let networkClient: NetworkClientProtocol

    // MARK: - Initialization
    init(networkClient: NetworkClientProtocol) {
        self.networkClient = networkClient
    }

    // MARK: - SearchRepositoryProtocol
    func search(query: String) async throws -> SearchResponse {
        try await networkClient.request(ThmanyahAPI.search(query: query))
    }
}
