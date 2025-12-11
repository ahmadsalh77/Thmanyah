//
//  SearchRepositoryTests.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import XCTest
@testable import Thmanyah

final class SearchRepositoryTests: XCTestCase {

    // MARK: - Properties
    private var sut: SearchRepository!
    private var mockNetworkClient: MockNetworkClient!

    // MARK: - Setup & Teardown
    override func setUp() {
        super.setUp()
        mockNetworkClient = MockNetworkClient()
        sut = SearchRepository(networkClient: mockNetworkClient)
    }

    override func tearDown() {
        sut = nil
        mockNetworkClient = nil
        super.tearDown()
    }

    // MARK: - search Tests

    /// Test that search returns decoded response on success
    @MainActor
    func test_searchRepository_search_success() async throws {
        // Given
        mockNetworkClient.setMockJSON(TestData.searchResponseJSON)

        // When
        let response = try await sut.search(query: "podcast")

        // Then
        XCTAssertNotNil(response.sections)
        XCTAssertFalse(response.sections?.isEmpty ?? true)
        XCTAssertEqual(response.sections?.first?.name, "Results")
        XCTAssertEqual(mockNetworkClient.requestCallCount, 1)
    }

    /// Test that search throws error on failure
    func test_searchRepository_search_failure() async {
        // Given
        mockNetworkClient.mockError = NetworkError.serverError(statusCode: 500)

        // When/Then
        do {
            _ = try await sut.search(query: "test")
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .serverError(statusCode: 500))
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    /// Test that search handles empty response
    @MainActor
    func test_searchRepository_search_emptyResponse() async throws {
        // Given
        mockNetworkClient.setMockJSON("""
        {
            "sections": []
        }
        """)

        // When
        let response = try await sut.search(query: "nonexistent")

        // Then
        XCTAssertNotNil(response.sections)
        XCTAssertTrue(response.sections?.isEmpty ?? false)
    }

    /// Test that search handles network error
    func test_searchRepository_search_networkError() async {
        // Given
        mockNetworkClient.mockError = NetworkError.noInternetConnection

        // When/Then
        do {
            _ = try await sut.search(query: "test")
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .noInternetConnection)
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }
}
