//
//  SquareSectionView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

struct SquareSectionView: View {
    let title: String
    let content: [SectionContent]
    var isHighlighted: Bool = false
    var onSeeAll: (() -> Void)? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: title, isHighlighted: isHighlighted, onTap: onSeeAll)

            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 12) {
                    ForEach(Array(content.enumerated()), id: \.offset) { _, item in
                        cardView(for: item)
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    @ViewBuilder
    private func cardView(for item: SectionContent) -> some View {
        switch item {
        case .podcast(let podcast):
            SquareCardView(podcast: podcast)
        case .audioArticle(let article):
            SquareCardView(article: article)
        case .episode, .audioBook:
            EmptyView()
        }
    }
}

#Preview {
    ScrollView {
        SquareSectionView(
            title: "Top Podcasts",
            content: PreviewData.podcastContent
        )
    }
    .background(Color.black)
}
