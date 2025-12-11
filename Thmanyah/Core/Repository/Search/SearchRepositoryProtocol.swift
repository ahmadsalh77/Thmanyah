//
//  SearchRepositoryProtocol.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

protocol SearchRepositoryProtocol {
    func search(query: String) async throws -> SearchResponse
}
