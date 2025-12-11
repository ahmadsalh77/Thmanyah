//
//  MockSearchRepository.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import Foundation
@testable import Thmanyah

final class MockSearchRepository: SearchRepositoryProtocol {

    // MARK: - Mock Configuration
    var mockResponse: SearchResponse?
    var mockError: Error?
    var searchCallCount = 0
    var lastSearchQuery: String?
    var delayInSeconds: Double = 0

    // MARK: - SearchRepositoryProtocol
    func search(query: String) async throws -> SearchResponse {
        searchCallCount += 1
        lastSearchQuery = query

        if delayInSeconds > 0 {
            try await Task.sleep(nanoseconds: UInt64(delayInSeconds * 1_000_000_000))
        }

        if let error = mockError {
            throw error
        }

        return mockResponse ?? SearchResponse(sections: [])
    }

    // MARK: - Test Helpers
    func reset() {
        mockResponse = nil
        mockError = nil
        searchCallCount = 0
        lastSearchQuery = nil
        delayInSeconds = 0
    }
}
