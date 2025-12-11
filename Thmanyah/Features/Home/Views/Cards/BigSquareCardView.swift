//
//  BigSquareCardView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 10/12/2025.
//

import SwiftUI

struct BigSquareCardView: View {
    let imageUrl: String?
    let title: String?

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Background Image
            CachedAsyncImage(url: imageUrl, size: nil, cornerRadius: 16)

            // Gradient overlay
            LinearGradient(
                colors: [.clear, .black.opacity(0.7)],
                startPoint: .top,
                endPoint: .bottom
            )
            .clipShape(RoundedRectangle(cornerRadius: 16))

            // Text content
            Text(title ?? "")
                .appFont(.bodyMedium)
                .foregroundColor(.white)
                .lineLimit(2)
                .padding(12)
        }
        .aspectRatio(1, contentMode: .fit)
        .containerRelativeFrame(.horizontal) { width, _ in
            width * 0.60
        }
    }

    init(content: SectionContent) {
        self.imageUrl = content.avatarUrl
        self.title = content.name
    }
}

#Preview {
    ScrollView(.horizontal) {
        HStack(spacing: 12) {
            BigSquareCardView(content: PreviewData.podcastContent.first!)
            BigSquareCardView(content: PreviewData.podcastContent.last!)
        }
        .padding()
    }
    .background(Color.black)
}
