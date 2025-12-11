//
//  HomeRepositoryTests.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import XCTest
@testable import Thmanyah

final class HomeRepositoryTests: XCTestCase {

    // MARK: - Properties
    private var sut: HomeRepository!
    private var mockNetworkClient: MockNetworkClient!

    // MARK: - Setup & Teardown
    override func setUp() {
        super.setUp()
        mockNetworkClient = MockNetworkClient()
        sut = HomeRepository(networkClient: mockNetworkClient)
    }

    override func tearDown() {
        sut = nil
        mockNetworkClient = nil
        super.tearDown()
    }

    // MARK: - fetchSections Tests

    /// Test that fetchSections returns decoded response on success
    @MainActor
    func test_homeRepository_fetchSections_success() async throws {
        // Given
        mockNetworkClient.setMockJSON(TestData.homeResponseJSON)

        // When
        let response = try await sut.fetchSections()

        // Then
        XCTAssertNotNil(response.sections)
        XCTAssertFalse(response.sections?.isEmpty ?? true)
        XCTAssertEqual(response.sections?.first?.name, "Top Podcasts")
        XCTAssertEqual(mockNetworkClient.requestCallCount, 1)
    }

    /// Test that fetchSections throws error on failure
    @MainActor
    func test_homeRepository_fetchSections_failure() async {
        // Given
        mockNetworkClient.mockError = NetworkError.serverError(statusCode: 500)

        // When/Then
        do {
            _ = try await sut.fetchSections()
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .serverError(statusCode: 500))
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    /// Test that fetchSections handles decoding error
    @MainActor
    func test_homeRepository_fetchSections_decodingError() async {
        // Given
        mockNetworkClient.setMockJSON("{ invalid json }")

        // When/Then
        do {
            _ = try await sut.fetchSections()
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            if case .decodingError = error {
                // Expected
            } else {
                XCTFail("Expected decoding error but got: \(error)")
            }
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    /// Test that fetchSections handles empty data
    @MainActor
    func test_homeRepository_fetchSections_emptyData() async {
        // Given
        mockNetworkClient.mockData = nil

        // When/Then
        do {
            _ = try await sut.fetchSections()
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .noData)
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }
}
