//
//  SectionType.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

enum SectionType: String, Codable, Hashable {
    case square
    case twoLinesGrid
    case bigSquare
    case queue
    case unknown

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let rawValue = try container.decode(String.self)
        self = SectionType.from(rawValue)
    }

    // MARK: - Private Helper
    private static func from(_ value: String) -> SectionType {
        let normalized = value
            .lowercased()
            .replacingOccurrences(of: " ", with: "_")

        switch normalized {
        case "square":
            return .square
        case "2_lines_grid":
            return .twoLinesGrid
        case "big_square":
            return .bigSquare
        case "queue":
            return .queue
        default:
            return .unknown
        }
    }
}
