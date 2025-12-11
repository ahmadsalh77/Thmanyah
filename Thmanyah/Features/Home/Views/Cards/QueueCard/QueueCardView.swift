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
                Spacer()

                Text(mainContent?.name ?? "")
                    .appFont(.bodyLarge)
                    .foregroundColor(.white)
                    .lineLimit(2)

                // Subtitle info (duration + time ago)
                HStack(spacing: 4) {
                    if let duration = mainContent?.duration {
                        Text(duration.formattedDuration())
                            .appFont(.caption)
                            .foregroundColor(.white)
                    }
                }

                Spacer()

                // Play button
                Button(action: {}) {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 44, height: 44)
                        .overlay(
                            Image(systemName: AppIcons.play)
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
