//
//  Episode.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

struct Episode: Codable, Identifiable, Hashable {
    let episodeId: String?
    let name: String?
    let podcastName: String?
    let description: String?
    let duration: Int?
    let avatarUrl: String?
    let audioUrl: String?
    let releaseDate: String?
    let podcastId: String?
    let episodeType: String?
    let seasonNumber: Int?

    var id: String {
        episodeId ?? UUID().uuidString
    }

    enum CodingKeys: String, CodingKey {
        case episodeId = "episode_id"
        case name
        case podcastName = "podcast_name"
        case description
        case duration
        case avatarUrl = "avatar_url"
        case audioUrl = "audio_url"
        case releaseDate = "release_date"
        case podcastId = "podcast_id"
        case episodeType = "episode_type"
        case seasonNumber = "season_number"
    }
}
