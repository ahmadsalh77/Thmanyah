//
//  GridColumnView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 10/12/2025.
//

import SwiftUI

struct GridColumnView: View {
    let items: [SectionContent]

    var body: some View {
        VStack(spacing: 12) {
            ForEach(Array(items.enumerated()), id: \.offset) { _, item in
                GridCardItem(item: item)
            }
        }
        .containerRelativeFrame(.horizontal) { width, _ in
            width - 60
        }
    }
}

// MARK: - Grid Card Item
private struct GridCardItem: View {
    let item: SectionContent

    var body: some View {
        switch item {
        case .episode(let episode):
            GridCardView(episode: episode)
        case .audioBook(let audioBook):
            GridCardView(audioBook: audioBook)
        default:
            EmptyView()
        }
    }
}

#Preview {
    ScrollView(.horizontal) {
        GridColumnView(items: PreviewData.episodeContent)
    }
    .background(Color.black)
}
