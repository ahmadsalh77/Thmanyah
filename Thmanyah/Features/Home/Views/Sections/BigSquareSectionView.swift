//
//  BigSquareSectionView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 10/12/2025.
//

import SwiftUI

struct BigSquareSectionView: View {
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
                        BigSquareCardView(content: item)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

#Preview {
    ScrollView {
        BigSquareSectionView(
            title: "Editor's Picks",
            content: PreviewData.podcastContent,
            isHighlighted: true
        )
    }
    .background(Color.black)
}
