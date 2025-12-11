//
//  GridSectionView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

struct GridSectionView: View {
    let title: String
    let content: [SectionContent]
    var isHighlighted: Bool = false
    var onSeeAll: (() -> Void)? = nil

    private var columns: [[SectionContent]] {
        content.chunked(into: 2)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionHeader(title: title, isHighlighted: isHighlighted, onTap: onSeeAll)
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 16) {
                    ForEach(Array(columns.enumerated()), id: \.offset) { _, column in
                        GridColumnView(items: column)
                    }
                }
            }
        }
    }
}

#Preview {
    GridSectionView(
        title: "Trending Episodes",
        content: PreviewData.episodeContent
    )
    .background(Color.black)
}
