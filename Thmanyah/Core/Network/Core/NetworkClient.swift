//
//  NetworkClient.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

final class NetworkClient: NetworkClientProtocol {

    // MARK: - Properties
    private let session: URLSessionProtocol
    private let decoder: JSONDecoder

    // MARK: - Singleton
    static let shared = NetworkClient()

    // MARK: - Initialization
    init(session: URLSessionProtocol = URLSession.shared, decoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.decoder = decoder
    }

    // MARK: - Public Methods

    /// Performs a network request and decodes the response to the specified type
    /// - Parameter endpoint: The endpoint to request
    /// - Returns: Decoded response of type T
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        let data = try await request(endpoint)

        do {
            let decoded = try decoder.decode(T.self, from: data)
            return decoded
        } catch let decodingError as DecodingError {
            throw NetworkError.decodingError(decodingError.localizedDescription)
        }
    }

    /// Performs a network request and returns raw data
    /// - Parameter endpoint: The endpoint to request
    /// - Returns: Raw data from the response
    func request(_ endpoint: Endpoint) async throws -> Data {
        let request: URLRequest

        do {
            request = try endpoint.asURLRequest()
        } catch {
            throw NetworkError.invalidURL
        }

        #if DEBUG
        logRequest(request)
        #endif

        let data: Data
        let response: URLResponse

        do {
            (data, response) = try await session.data(for: request)
        } catch let urlError as URLError {
            throw mapURLError(urlError)
        } catch {
            throw NetworkError.networkError(error.localizedDescription)
        }

        #if DEBUG
        logResponse(response, data: data)
        #endif

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.unknown
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.from(statusCode: httpResponse.statusCode)
        }

        guard !data.isEmpty else {
            throw NetworkError.noData
        }

        return data
    }

    // MARK: - Private Methods

    private func mapURLError(_ error: URLError) -> NetworkError {
        switch error.code {
        case .notConnectedToInternet, .networkConnectionLost:
            return .noInternetConnection
        case .timedOut:
            return .timeout
        default:
            return .networkError(error.localizedDescription)
        }
    }

    // MARK: - Logging (Debug Only)

    #if DEBUG
    private func logRequest(_ request: URLRequest) {
        print("🌐 [\(request.httpMethod ?? "GET")] \(request.url?.absoluteString ?? "")")
        if let headers = request.allHTTPHeaderFields {
            print("📋 Headers: \(headers)")
        }
        if let body = request.httpBody, let bodyString = String(data: body, encoding: .utf8) {
            print("📦 Body: \(bodyString)")
        }
    }

    private func logResponse(_ response: URLResponse, data: Data) {
        if let httpResponse = response as? HTTPURLResponse {
            let statusEmoji = (200...299).contains(httpResponse.statusCode) ? "✅" : "❌"
            print("\(statusEmoji) Status: \(httpResponse.statusCode)")
        }

        // Pretty print JSON
        if let json = try? JSONSerialization.jsonObject(with: data),
           let prettyData = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted),
           let prettyString = String(data: prettyData, encoding: .utf8) {
            print("📥 Response:\n\(prettyString)")
        }
    }
    #endif
}
