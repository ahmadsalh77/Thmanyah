//
//  AudioArticle.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

struct AudioArticle: Codable, Identifiable, Hashable {
    let articleId: String?
    let name: String?
    let authorName: String?
    let description: String?
    let avatarUrl: String?
    let duration: Int?
    let releaseDate: String?
    let score: Double?

    var id: String {
        articleId ?? UUID().uuidString
    }

    enum CodingKeys: String, CodingKey {
        case articleId = "article_id"
        case name
        case authorName = "author_name"
        case description
        case avatarUrl = "avatar_url"
        case duration
        case releaseDate = "release_date"
        case score
    }
}
