//
//  StackedImagesView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 10/12/2025.
//
import SwiftUI

// MARK: - Stacked Images
struct StackedImagesView: View {
    let images: [String?]

    var body: some View {
        ZStack {
            ForEach(Array(images.prefix(4).enumerated()), id: \.offset) { index, url in
                CachedAsyncImage(url: url, size: 120, cornerRadius: 12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.black.opacity(0.3), lineWidth: 2)
                    )
                    .offset(x: CGFloat(index) * 25)
                    .zIndex(Double(images.count - index))
            }
        }
        .frame(width: 200, height: 120)
    }
}

