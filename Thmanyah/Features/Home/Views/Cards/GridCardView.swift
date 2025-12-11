//
//  GridCardView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

struct GridCardView: View {
    let imageUrl: String?
    let title: String?
    let duration: Int?
    let releaseDate: String?

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Image
            VStack {
                CachedAsyncImage(url: imageUrl, size: 80, cornerRadius: 12)
                Spacer(minLength: 0)
            }

            // Middle - text content
            VStack(alignment: .leading, spacing: 8) {
                // Relative date
                if let date = Date.from(isoString: releaseDate) {
                    Text(date.relativeString())
                        .appFont(.bodySmall)
                        .foregroundColor(.gray)
                }

                // Title
                Text(title ?? "")
                    .appFont(.bodyMedium)
                    .foregroundColor(.white)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)

                // Action buttons
                HStack(spacing: 12) {
                    Button(action: {}) {
                        Image(systemName: AppIcons.insert)
                            .foregroundColor(.gray)
                            .font(.system(size: 16))
                    }

                    ShareLink(item: title ?? "") {
                        Image(systemName: AppIcons.ellipsis)
                            .foregroundColor(.gray)
                            .font(.system(size: 16))
                    }

                    Spacer()

                    // Duration chip
                    if let duration {
                        DurationChip(duration: duration)
                    }
                }
                .padding(.top, 4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 12)
        .padding(.horizontal)
    }
}

// MARK: - Convenience Initializers
extension GridCardView {
    init(episode: Episode) {
        self.imageUrl = episode.avatarUrl
        self.title = episode.name
        self.duration = episode.duration
        self.releaseDate = episode.releaseDate
    }

    init(audioBook: AudioBook) {
        self.imageUrl = audioBook.avatarUrl
        self.title = audioBook.name
        self.duration = audioBook.duration
        self.releaseDate = audioBook.releaseDate
    }
}

#Preview {
    VStack(spacing: 0) {
        GridCardView(episode: PreviewData.episodes[0])
        Divider().background(Color.gray.opacity(0.3))
        GridCardView(episode: PreviewData.episodes[1])
    }
    .background(Color.black)
}
