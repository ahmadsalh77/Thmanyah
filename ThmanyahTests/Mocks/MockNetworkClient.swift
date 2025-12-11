//
//  MockNetworkClient.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import Foundation
@testable import Thmanyah

final class MockNetworkClient: NetworkClientProtocol {

    // MARK: - Mock Configuration
    var mockData: Data?
    var mockError: Error?
    var requestCallCount = 0
    var lastEndpoint: (any Endpoint)?
    var delayInSeconds: Double = 0

    // MARK: - NetworkClientProtocol
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        requestCallCount += 1
        lastEndpoint = endpoint

        if delayInSeconds > 0 {
            try await Task.sleep(nanoseconds: UInt64(delayInSeconds * 1_000_000_000))
        }

        if let error = mockError {
            throw error
        }

        guard let data = mockData else {
            throw NetworkError.noData
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError(error.localizedDescription)
        }
    }

    func request(_ endpoint: Endpoint) async throws -> Data {
        requestCallCount += 1
        lastEndpoint = endpoint

        if delayInSeconds > 0 {
            try await Task.sleep(nanoseconds: UInt64(delayInSeconds * 1_000_000_000))
        }

        if let error = mockError {
            throw error
        }

        guard let data = mockData else {
            throw NetworkError.noData
        }

        return data
    }

    // MARK: - Test Helpers
    func reset() {
        mockData = nil
        mockError = nil
        requestCallCount = 0
        lastEndpoint = nil
        delayInSeconds = 0
    }

    func setMockJSON(_ json: String) {
        mockData = json.data(using: .utf8)
    }
}
