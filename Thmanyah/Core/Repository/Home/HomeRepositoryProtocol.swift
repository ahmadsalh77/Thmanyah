//
//  HomeRepositoryProtocol.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

protocol HomeRepositoryProtocol {
    func fetchSections(page: Int) async throws -> HomeResponse
}
