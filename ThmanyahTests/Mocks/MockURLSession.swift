//
//  MockURLSession.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import Foundation
@testable import Thmanyah

final class MockURLSession: URLSessionProtocol {

    // MARK: - Mock Configuration
    var mockData: Data?
    var mockResponse: URLResponse?
    var mockError: Error?
    var requestCallCount = 0
    var lastRequest: URLRequest?

    // MARK: - URLSessionProtocol
    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        requestCallCount += 1
        lastRequest = request

        if let error = mockError {
            throw error
        }

        let data = mockData ?? Data()
        let response = mockResponse ?? HTTPURLResponse(
            url: request.url!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )!

        return (data, response)
    }

    // MARK: - Test Helpers
    func reset() {
        mockData = nil
        mockResponse = nil
        mockError = nil
        requestCallCount = 0
        lastRequest = nil
    }

    func setSuccessResponse(data: Data, statusCode: Int = 200) {
        mockData = data
        mockResponse = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: statusCode,
            httpVersion: nil,
            headerFields: nil
        )
    }

    func setFailureResponse(statusCode: Int) {
        mockData = Data()
        mockResponse = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: statusCode,
            httpVersion: nil,
            headerFields: nil
        )
    }
}
