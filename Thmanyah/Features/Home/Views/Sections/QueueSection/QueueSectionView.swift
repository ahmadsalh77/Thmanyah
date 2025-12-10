//
//  QueueSectionView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 10/12/2025.
//

import SwiftUI

struct QueueSectionView: View {
    let title: String
    let content: [SectionContent]
    var onSeeAll: (() -> Void)? = nil

    private var totalDuration: Int {
        content.compactMap { $0.duration }.reduce(0, +)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Custom header with stats
            QueueSectionHeader(
                title: title,
                itemCount: content.count,
                totalDuration: totalDuration,
                onSeeAll: onSeeAll
            )

            QueueCardView(
                mainContent: content.first,
                stackedImages: Array(content.prefix(4)).map { $0.avatarUrl },
                itemCount: content.count,
                totalDuration: totalDuration
            )
        }
    }
}


#Preview {
    ScrollView {
        QueueSectionView(
            title: "The Queue",
            content: PreviewData.podcastContent
        )
    }
    .background(Color.black)
}
