//
//  QueueCardView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 10/12/2025.
//

import SwiftUI

struct QueueCardView: View {
    let mainContent: SectionContent?
    let stackedImages: [String?]
    let itemCount: Int
    let totalDuration: Int

    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            // Left side - Text content
            VStack(alignment: .leading, spacing: 8) {
                // Title
                Text(mainContent?.name ?? "")
                    .appFont(.bodyLarge)
                    .foregroundColor(.white)
                    .lineLimit(2)

                // Subtitle info (duration + time ago)
                HStack(spacing: 4) {
                    if let duration = mainContent?.duration {
                        Text(duration.formattedDuration())
                            .appFont(.caption)
                            .foregroundColor(.gray)
                    }

                    Text("•")
                        .foregroundColor(.gray)

                    Text("قبل 5 ساعات")
                        .appFont(.caption)
                        .foregroundColor(.gray)
                }

                Spacer()

                // Play button
                Button(action: {}) {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 50, height: 50)
                        .overlay(
                            Image(systemName: "play.fill")
                                .foregroundColor(.black)
                                .font(.title3)
                        )
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // Right side - Stacked images
            StackedImagesView(images: stackedImages)
        }
        .padding(20)
        .background(.main)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)

    }
}

// MARK: - Stacked Images
struct StackedImagesView: View {
    let images: [String?]

    var body: some View {
        ZStack {
            ForEach(Array(images.prefix(4).enumerated()), id: \.offset) { index, url in
                CachedAsyncImage(url: url, size: 80, cornerRadius: 12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.black.opacity(0.3), lineWidth: 2)
                    )
                    .offset(x: CGFloat(index) * 25)
                    .zIndex(Double(images.count - index))
            }
        }
        .frame(width: 160, height: 100)
    }
}

#Preview {
    ScrollView {
        QueueCardView(
            mainContent: PreviewData.podcastContent.first,
            stackedImages: PreviewData.podcasts.map { $0.avatarUrl },
            itemCount: 4,
            totalDuration: 5520
        )
    }
    .background(Color.black)
}
