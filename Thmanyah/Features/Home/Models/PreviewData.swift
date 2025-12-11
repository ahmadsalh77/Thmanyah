//
//  PreviewData.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation

#if DEBUG
enum PreviewData {
    static let podcasts: [Podcast] = [
        Podcast(
            podcastId: "1",
            name: "NPR Politics",
            description: nil,
            avatarUrl: "https://media.npr.org/assets/img/2024/01/11/podcast-politics_2023_update1_sq-be7ef464dd058fe663d9e4cfe836fb9309ad0a4d.jpg",
            episodeCount: 100,
            duration: 8100,
            language: "en",
            priority: 1,
            popularityScore: 10,
            score: 200
        ),
        Podcast(
            podcastId: "2",
            name: "NPR News Now",
            description: nil,
            avatarUrl: "https://media.npr.org/assets/img/2023/03/01/npr-news-now_square.png",
            episodeCount: 50,
            duration: 1380,
            language: "en",
            priority: 1,
            popularityScore: 10,
            score: 200
        ),
        Podcast(
            podcastId: "3",
            name: "Up First from NPR",
            description: nil,
            avatarUrl: "https://media.npr.org/assets/img/2022/09/23/up-first_tile_npr-network-01_sq-cd1dc7e35846274fc57247cfcb9cd4dddbb2d635.jpg",
            episodeCount: 500,
            duration: 600,
            language: "en",
            priority: 1,
            popularityScore: 10,
            score: 200
        )
    ]

    static let podcastContent: [SectionContent] = podcasts.map { .podcast($0) }

    static let episodes: [Episode] = [
        Episode(
            episodeId: "1",
            name: "د.فيصل الرفاعي | هل استطاع الإنسان مواكبة التطور؟",
            podcastName: "فنجان",
            description: nil,
            duration: 5400,
            avatarUrl: "https://media.npr.org/assets/img/2024/01/11/podcast-politics_2023_update1_sq-be7ef464dd058fe663d9e4cfe836fb9309ad0a4d.jpg",
            audioUrl: nil,
            releaseDate: "2024-12-09T10:00:00.000Z",
            podcastId: "1",
            episodeType: nil,
            seasonNumber: nil
        ),
        Episode(
            episodeId: "2",
            name: "The Subscription Trap",
            podcastName: "Planet Money",
            description: nil,
            duration: 1800,
            avatarUrl: "https://media.npr.org/assets/img/2023/03/01/npr-news-now_square.png",
            audioUrl: nil,
            releaseDate: "2024-12-09T08:00:00.000Z",
            podcastId: "2",
            episodeType: nil,
            seasonNumber: nil
        )
    ]

    static let episodeContent: [SectionContent] = episodes.map { .episode($0) }

    static let audioBooks: [AudioBook] = [
        AudioBook(
            audiobookId: "1",
            name: "The Art of War",
            authorName: "Sun Tzu",
            description: nil,
            avatarUrl: "https://i.scdn.co/image/ab67616d00001e02ff9ca10b55ce82ae553c8228",
            duration: 36000,
            language: "en",
            releaseDate: nil,
            score: 500
        )
    ]

    static let audioBookContent: [SectionContent] = audioBooks.map { .audioBook($0) }

    static let audioArticles: [AudioArticle] = [
        AudioArticle(
            articleId: "1",
            name: "The Future of AI",
            authorName: "Tech World",
            description: nil,
            avatarUrl: "https://bookbrush.com/wp-content/uploads/BookBrushImage-2021-5-11-20-5227-1024x1024.jpg",
            duration: 1200,
            releaseDate: nil,
            score: 300
        )
    ]

    static let audioArticleContent: [SectionContent] = audioArticles.map { .audioArticle($0) }

    static let sections: [Section] = [
        Section(
            name: "Top Podcasts",
            type: .square,
            contentType: .podcast,
            order: 1,
            content: podcastContent
        ),
        Section(
            name: "Trending Episodes",
            type: .twoLinesGrid,
            contentType: .episode,
            order: 2,
            content: episodeContent
        ),
        Section(
            name: "Bestselling Audiobooks",
            type: .bigSquare,
            contentType: .audioBook,
            order: 3,
            content: audioBookContent
        ),
        Section(
            name: "الطابور",
            type: .queue,
            contentType: .podcast,
            order: 4,
            content: podcastContent
        )
    ]
}
#endif
