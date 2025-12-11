//
//  Section.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

// MARK: - Section
struct Section: Codable, Identifiable, Hashable {
    let name: String?
    let type: SectionType?
    let contentType: ContentType?
    let order: Int?
    let content: [SectionContent]?

    var id: String {
        "\(name ?? "")-\(order ?? 0)"
    }

    enum CodingKeys: String, CodingKey {
        case name
        case type
        case contentType = "content_type"
        case order
        case content
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        name = try container.decodeIfPresent(String.self, forKey: .name)
        type = try container.decodeIfPresent(SectionType.self, forKey: .type)
        order = try container.decodeIfPresent(Int.self, forKey: .order)

        // Decode content_type
        if let rawContentType = try container.decodeIfPresent(String.self, forKey: .contentType) {
            contentType = ContentType(rawValue: rawContentType) ?? .unknown
        } else {
            contentType = nil
        }

        // Decode content based on contentType
        switch contentType {
        case .podcast:
            let podcasts = try container.decodeIfPresent([Podcast].self, forKey: .content)
            content = podcasts?.map { .podcast($0) }
        case .episode:
            let episodes = try container.decodeIfPresent([Episode].self, forKey: .content)
            content = episodes?.map { .episode($0) }
        case .audioBook:
            let audioBooks = try container.decodeIfPresent([AudioBook].self, forKey: .content)
            content = audioBooks?.map { .audioBook($0) }
        case .audioArticle:
            let articles = try container.decodeIfPresent([AudioArticle].self, forKey: .content)
            content = articles?.map { .audioArticle($0) }
        case .unknown, .none:
            content = nil
        }
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encodeIfPresent(name, forKey: .name)
        try container.encodeIfPresent(type, forKey: .type)
        try container.encodeIfPresent(contentType, forKey: .contentType)
        try container.encodeIfPresent(order, forKey: .order)
        try container.encodeIfPresent(content, forKey: .content)
    }

    // MARK: - Manual Init for Preview
    init(name: String?, type: SectionType?, contentType: ContentType?, order: Int?, content: [SectionContent]?) {
        self.name = name
        self.type = type
        self.contentType = contentType
        self.order = order
        self.content = content
    }
}

// MARK: - Section Content
enum SectionContent: Hashable, Identifiable {
    case podcast(Podcast)
    case episode(Episode)
    case audioBook(AudioBook)
    case audioArticle(AudioArticle)

    var id: String {
        switch self {
        case .podcast(let podcast):
            return podcast.id
        case .episode(let episode):
            return episode.id
        case .audioBook(let audioBook):
            return audioBook.id
        case .audioArticle(let audioArticle):
            return audioArticle.id
        }
    }
}

// MARK: - SectionContent Codable
extension SectionContent: Codable {
    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .podcast(let podcast):
            try container.encode(podcast)
        case .episode(let episode):
            try container.encode(episode)
        case .audioBook(let audioBook):
            try container.encode(audioBook)
        case .audioArticle(let audioArticle):
            try container.encode(audioArticle)
        }
    }

    init(from decoder: Decoder) throws {
        // This should not be called directly - Section handles decoding
        // Fallback to podcast for safety
        let container = try decoder.singleValueContainer()
        let podcast = try container.decode(Podcast.self)
        self = .podcast(podcast)
    }
}

// MARK: - Convenience Accessors
extension SectionContent {
    var name: String? {
        switch self {
        case .podcast(let podcast):
            return podcast.name
        case .episode(let episode):
            return episode.name
        case .audioBook(let audioBook):
            return audioBook.name
        case .audioArticle(let audioArticle):
            return audioArticle.name
        }
    }

    var avatarUrl: String? {
        switch self {
        case .podcast(let podcast):
            return podcast.avatarUrl
        case .episode(let episode):
            return episode.avatarUrl
        case .audioBook(let audioBook):
            return audioBook.avatarUrl
        case .audioArticle(let audioArticle):
            return audioArticle.avatarUrl
        }
    }

    var duration: Int? {
        switch self {
        case .podcast(let podcast):
            return podcast.duration
        case .episode(let episode):
            return episode.duration
        case .audioBook(let audioBook):
            return audioBook.duration
        case .audioArticle(let audioArticle):
            return audioArticle.duration
        }
    }

    var podcast: Podcast? {
        if case .podcast(let podcast) = self {
            return podcast
        }
        return nil
    }

    var episode: Episode? {
        if case .episode(let episode) = self {
            return episode
        }
        return nil
    }

    var audioBook: AudioBook? {
        if case .audioBook(let audioBook) = self {
            return audioBook
        }
        return nil
    }

    var audioArticle: AudioArticle? {
        if case .audioArticle(let audioArticle) = self {
            return audioArticle
        }
        return nil
    }

    var podcastName: String? {
        switch self {
        case .episode(let e): return e.podcastName
        default: return nil
        }
    }

    var episodeCount: Int? {
        switch self {
        case .podcast(let p): return p.episodeCount
        default: return nil
        }
    }
}
