//
//  QueueSectionHeader.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

// MARK: - Custom Header for Queue Section
struct QueueSectionHeader: View {
    let title: String
    let itemCount: Int
    let totalDuration: Int
    var onSeeAll: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                // Right side (RTL) - Title
                Text(title)
                    .appFont(.headerSmall)
                    .foregroundColor(.white)

                Spacer()

                // Left side - Stats + Arrow
                Text("\(itemCount) episodes • \(totalDuration.formattedDuration())")
                        .appFont(.caption)
                        .foregroundColor(.white)
                .onTapGesture { onSeeAll?() }
            }
            .padding(.horizontal)

        }
    }
}
