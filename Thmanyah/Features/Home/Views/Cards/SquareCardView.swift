//
//  SquareCardView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

struct SquareCardView: View {
    let imageUrl: String?
    let title: String?
    let duration: Int?
    let releaseDate: String?

    private let cardSize: CGFloat = 140

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Image with arrow overlay
            ZStack(alignment: .topTrailing) {
                CachedAsyncImage(url: imageUrl, size: cardSize)

                // Arrow indicator
                Image(.logo)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 16, height: 16)
                    .foregroundColor(.white)
                    .padding(8)
            }

            // Title
            Text(title ?? "")
                .appFont(.bodyMedium)
                .foregroundColor(.white)
                .lineLimit(1)
                .multilineTextAlignment(.leading)
                .frame(width: cardSize, alignment: .leading)

            // Duration Chip + Relative Date
            HStack(spacing: 8) {
                // Duration Chip
                if let duration = duration {
                    DurationChip(duration: duration)
                }

                // Relative Date
                if let date = Date.from(isoString: releaseDate) {
                    Text(date.relativeString())
                        .appFont(.bodySmall)
                        .foregroundColor(.white)
                }
            }
        }
    }
}

// MARK: - Convenience Initializers
extension SquareCardView {
    init(podcast: Podcast) {
        self.imageUrl = podcast.avatarUrl
        self.title = podcast.name
        self.duration = podcast.duration
        self.releaseDate = nil
    }
    
    init(article: AudioArticle) {
        self.imageUrl = article.avatarUrl
        self.title = article.name
        self.duration = article.duration
        self.releaseDate = article.releaseDate
    }
}

 
// MARK: - Preview
#Preview {
    ScrollView(.horizontal) {
        HStack(spacing: 12) {
            ForEach(PreviewData.podcasts, id: \.id) { podcast in
                SquareCardView(podcast: podcast)
            }
        }
        .padding()
    }
    .background(Color.black)
}
