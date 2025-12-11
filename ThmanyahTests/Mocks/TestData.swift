//
//  TestData.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import Foundation
@testable import Thmanyah

enum TestData {

    // MARK: - Podcasts
    static func makePodcast(
        id: String = "test-podcast-1",
        name: String = "Test Podcast",
        episodeCount: Int = 10
    ) -> Podcast {
        Podcast(
            podcastId: id,
            name: name,
            description: "Test description",
            avatarUrl: "https://example.com/image.jpg",
            episodeCount: episodeCount,
            duration: 3600,
            language: "en",
            priority: 1,
            popularityScore: 9,
            score: 100.0
        )
    }

    // MARK: - Sections
    static func makeSection(
        name: String = "Test Section",
        type: SectionType = .square,
        contentType: ContentType = .podcast,
        order: Int = 1,
        content: [SectionContent] = []
    ) -> Section {
        Section(
            name: name,
            type: type,
            contentType: contentType,
            order: order,
            content: content
        )
    }

    static func makeSectionWithPodcasts(count: Int = 3) -> Section {
        let podcasts = (1...count).map { index in
            SectionContent.podcast(makePodcast(
                id: "podcast-\(index)",
                name: "Podcast \(index)"
            ))
        }
        return makeSection(content: podcasts)
    }

    // MARK: - Home Response
    static func makeHomeResponse(sectionCount: Int = 3) -> HomeResponse {
        let sections = (1...sectionCount).map { index in
            makeSection(
                name: "Section \(index)",
                order: index
            )
        }
        return HomeResponse(
            sections: sections,
            pagination: Pagination(nextPage: "/home_sections?page=2", totalPages: 10)
        )
    }

    static var emptyHomeResponse: HomeResponse {
        HomeResponse(sections: [], pagination: nil)
    }

    // MARK: - Search Response
    static func makeSearchSection(
        name: String = "Search Results",
        contentCount: Int = 2
    ) -> SearchSection {
        let content = (1...contentCount).map { index in
            SearchContent(
                podcastId: "search-\(index)",
                name: "Result \(index)",
                description: "Description \(index)",
                avatarUrl: "https://example.com/image\(index).jpg",
                episodeCount: "\(index * 10)",
                duration: "\(index * 1000)",
                language: "en",
                priority: "1",
                popularityScore: "9",
                score: "100"
            )
        }
        return SearchSection(
            name: name,
            type: "square",
            contentType: "podcast",
            order: "1",
            content: content
        )
    }

    static func makeSearchResponse(sectionCount: Int = 2) -> SearchResponse {
        let sections = (1...sectionCount).map { index in
            makeSearchSection(name: "Section \(index)")
        }
        return SearchResponse(sections: sections)
    }

    static var emptySearchResponse: SearchResponse {
        SearchResponse(sections: [])
    }

    // MARK: - JSON Data
    static var homeResponseJSON: String {
        """
        {
            "sections": [
                {
                    "name": "Top Podcasts",
                    "type": "square",
                    "content_type": "podcast",
                    "order": 1,
                    "content": [
                        {
                            "podcast_id": "1",
                            "name": "Test Podcast",
                            "description": "Description",
                            "avatar_url": "https://example.com/image.jpg",
                            "episode_count": 10,
                            "duration": 3600,
                            "language": "en",
                            "priority": 1,
                            "popularityScore": 9,
                            "score": 100.0
                        }
                    ]
                }
            ],
            "pagination": {
                "next_page": "/home_sections?page=2",
                "total_pages": 10
            }
        }
        """
    }

    static var searchResponseJSON: String {
        """
        {
            "sections": [
                {
                    "name": "Results",
                    "type": "square",
                    "content_type": "podcast",
                    "order": "1",
                    "content": [
                        {
                            "podcast_id": "1",
                            "name": "Search Result",
                            "description": "Description",
                            "avatar_url": "https://example.com/image.jpg",
                            "episode_count": "10",
                            "duration": "3600"
                        }
                    ]
                }
            ]
        }
        """
    }
}
