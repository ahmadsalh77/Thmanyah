//
//  MockHomeRepository.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import Foundation
@testable import Thmanyah

final class MockHomeRepository: HomeRepositoryProtocol {

    // MARK: - Mock Configuration
    var mockResponse: HomeResponse?
    var mockError: Error?
    var fetchSectionsCallCount = 0
    var delayInSeconds: Double = 0

    // MARK: - HomeRepositoryProtocol
    func fetchSections() async throws -> HomeResponse {
        fetchSectionsCallCount += 1

        if delayInSeconds > 0 {
            try await Task.sleep(nanoseconds: UInt64(delayInSeconds * 1_000_000_000))
        }

        if let error = mockError {
            throw error
        }

        return mockResponse ?? HomeResponse(sections: [], pagination: nil)
    }

    // MARK: - Test Helpers
    func reset() {
        mockResponse = nil
        mockError = nil
        fetchSectionsCallCount = 0
        delayInSeconds = 0
    }
}
