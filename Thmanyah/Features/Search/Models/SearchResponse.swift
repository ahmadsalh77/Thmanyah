//
//  SearchResponse.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import Foundation

// MARK: - Search Response
struct SearchResponse: Codable {
    let sections: [SearchSection]?
}

// MARK: - Search Section
struct SearchSection: Codable, Identifiable {
    let name: String?
    let type: String?
    let contentType: String?
    let order: String?
    let content: [SearchContent]?

    var id: String {
        "\(name ?? "")-\(order ?? "")"
    }

    enum CodingKeys: String, CodingKey {
        case name, type, order, content
        case contentType = "content_type"
    }
}

// MARK: - Search Content
struct SearchContent: Codable, Identifiable, Hashable {
    let podcastId: String?
    let name: String?
    let description: String?
    let avatarUrl: String?
    let episodeCount: String?
    let duration: String?
    let language: String?
    let priority: String?
    let popularityScore: String?
    let score: String?

    var id: String {
        podcastId ?? UUID().uuidString
    }

    enum CodingKeys: String, CodingKey {
        case name, description, duration, language, priority, score
        case podcastId = "podcast_id"
        case avatarUrl = "avatar_url"
        case episodeCount = "episode_count"
        case popularityScore
    }
}
