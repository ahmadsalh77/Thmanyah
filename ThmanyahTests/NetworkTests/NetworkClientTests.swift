//
//  NetworkClientTests.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import XCTest
@testable import Thmanyah

final class NetworkClientTests: XCTestCase {

    // MARK: - Properties
    private var sut: NetworkClient!
    private var mockSession: MockURLSession!

    // MARK: - Setup & Teardown
    override func setUp() {
        super.setUp()
        mockSession = MockURLSession()
        sut = NetworkClient(session: mockSession)
    }

    override func tearDown() {
        sut = nil
        mockSession = nil
        super.tearDown()
    }

    // MARK: - Test Endpoint
    private struct TestEndpoint: Endpoint {
        var baseURL: String { "https://test.com" }
        var path: String { "/test" }
        var method: HTTPMethod { .get }
    }

    // MARK: - request Tests

    /// Test that request returns decoded data on success
    @MainActor
    func test_request_success_returnsDecodedData() async throws {
        // Given
        let jsonData = TestData.homeResponseJSON.data(using: .utf8)!
        mockSession.setSuccessResponse(data: jsonData)

        // When
        let response: HomeResponse = try await sut.request(ThmanyahAPI.home)

        // Then
        XCTAssertNotNil(response.sections)
        XCTAssertEqual(mockSession.requestCallCount, 1)
    }

    /// Test that request throws network error
    @MainActor
    func test_request_networkError_throwsError() async {
        // Given
        mockSession.mockError = URLError(.notConnectedToInternet)

        // When/Then
        do {
            let _: HomeResponse = try await sut.request(ThmanyahAPI.home)
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .noInternetConnection)
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    /// Test that request throws decoding error for invalid data
    @MainActor
    func test_request_decodingError_throwsError() async {
        // Given
        let invalidData = "{ invalid }".data(using: .utf8)!
        mockSession.setSuccessResponse(data: invalidData)

        // When/Then
        do {
            let _: HomeResponse = try await sut.request(ThmanyahAPI.home)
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

    /// Test that request handles 401 unauthorized
    @MainActor
    func test_request_unauthorized_throwsError() async {
        // Given
        mockSession.setFailureResponse(statusCode: 401)

        // When/Then
        do {
            let _: Data = try await sut.request(ThmanyahAPI.home)
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .unauthorized)
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    /// Test that request handles 404 not found
    @MainActor
    func test_request_notFound_throwsError() async {
        // Given
        mockSession.setFailureResponse(statusCode: 404)

        // When/Then
        do {
            let _: Data = try await sut.request(ThmanyahAPI.home)
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .notFound)
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    /// Test that request handles 500 server error
    @MainActor
    func test_request_serverError_throwsError() async {
        // Given
        mockSession.setFailureResponse(statusCode: 500)

        // When/Then
        do {
            let _: Data = try await sut.request(ThmanyahAPI.home)
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .serverError(statusCode: 500))
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    /// Test that request handles timeout error
    @MainActor
    func test_request_timeout_throwsError() async {
        // Given
        mockSession.mockError = URLError(.timedOut)

        // When/Then
        do {
            let _: Data = try await sut.request(ThmanyahAPI.home)
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .timeout)
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    /// Test that request handles empty data
    @MainActor
    func test_request_emptyData_throwsError() async {
        // Given
        mockSession.setSuccessResponse(data: Data())

        // When/Then
        do {
            let _: Data = try await sut.request(ThmanyahAPI.home)
            XCTFail("Expected error to be thrown")
        } catch let error as NetworkError {
            XCTAssertEqual(error, .noData)
        } catch {
            XCTFail("Unexpected error type: \(error)")
        }
    }

    // MARK: - Request Building Tests

    /// Test that correct URL is built
    @MainActor
    func test_request_buildsCorrectURL() async throws {
        // Given
        let jsonData = "{}".data(using: .utf8)!
        mockSession.setSuccessResponse(data: jsonData)

        // When
        _ = try? await sut.request(ThmanyahAPI.home) as Data

        // Then
        XCTAssertNotNil(mockSession.lastRequest)
        XCTAssertEqual(mockSession.lastRequest?.url?.absoluteString, "https://api-v2-b2sit6oh3a-uc.a.run.app/home_sections")
        XCTAssertEqual(mockSession.lastRequest?.httpMethod, "GET")
    }

    /// Test that query parameters are included
    @MainActor
    func test_request_includesQueryParameters() async throws {
        // Given
        let jsonData = "{}".data(using: .utf8)!
        mockSession.setSuccessResponse(data: jsonData)

        // When
        _ = try? await sut.request(ThmanyahAPI.search(query: "test")) as Data

        // Then
        XCTAssertNotNil(mockSession.lastRequest)
        XCTAssertTrue(mockSession.lastRequest?.url?.absoluteString.contains("query=test") ?? false)
    }
}
