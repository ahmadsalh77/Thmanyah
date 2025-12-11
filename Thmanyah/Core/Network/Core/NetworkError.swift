//
//  NetworkError.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

enum NetworkError: Error, Equatable {
    case invalidURL
    case noData
    case decodingError(String)
    case serverError(statusCode: Int)
    case networkError(String)
    case unauthorized
    case forbidden
    case notFound
    case timeout
    case noInternetConnection
    case unknown

    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return String(localized: "Invalid URL")
        case .noData:
            return String(localized: "No data received from server")
        case .decodingError(let message):
            return String(localized: "Failed to decode response: \(message)")
        case .serverError(let statusCode):
            return String(localized: "Server error with status code: \(statusCode)")
        case .networkError(let message):
            return String(localized: "Network error: \(message)")
        case .unauthorized:
            return String(localized: "Unauthorized access - please login again")
        case .forbidden:
            return String(localized: "Access forbidden")
        case .notFound:
            return String(localized: "Resource not found")
        case .timeout:
            return String(localized: "Request timed out")
        case .noInternetConnection:
            return String(localized: "No internet connection")
        case .unknown:
            return String(localized: "An unknown error occurred")
        }
    }

    static func from(statusCode: Int) -> NetworkError {
        switch statusCode {
        case 401:
            return .unauthorized
        case 403:
            return .forbidden
        case 404:
            return .notFound
        case 408:
            return .timeout
        case 500...599:
            return .serverError(statusCode: statusCode)
        default:
            return .serverError(statusCode: statusCode)
        }
    }
}
