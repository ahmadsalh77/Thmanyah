//
//  Podcast.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

struct Podcast: Codable, Identifiable, Hashable {
    let podcastId: String?
    let name: String?
    let description: String?
    let avatarUrl: String?
    let episodeCount: Int?
    let duration: Int?
    let language: String?
    let priority: Int?
    let popularityScore: Int?
    let score: Double?

    var id: String {
        podcastId ?? UUID().uuidString
    }

    enum CodingKeys: String, CodingKey {
        case podcastId = "podcast_id"
        case name
        case description
        case avatarUrl = "avatar_url"
        case episodeCount = "episode_count"
        case duration
        case language
        case priority
        case popularityScore
        case score
    }
    
    init(
        podcastId: String? = nil,
        name: String? = nil,
        description: String? = nil,
        avatarUrl: String? = nil,
        episodeCount: Int? = nil,
        duration: Int? = nil,
        language: String? = nil,
        priority: Int? = nil,
        popularityScore: Int? = nil,
        score: Double? = nil
    ) {
        self.podcastId = podcastId
        self.name = name
        self.description = description
        self.avatarUrl = avatarUrl
        self.episodeCount = episodeCount
        self.duration = duration
        self.language = language
        self.priority = priority
        self.popularityScore = popularityScore
        self.score = score
    }

}
