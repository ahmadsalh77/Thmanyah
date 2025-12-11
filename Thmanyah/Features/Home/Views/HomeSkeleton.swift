//
//  HomeSkeleton.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

// MARK: - Header Skeleton
struct HeaderSkeleton: View {
    var body: some View {
        HStack {
            // Notification icon
            SkeletonBox(width: 40, height: 40, cornerRadius: 20)
            SkeletonBox(width: 140, height: 22)
            Spacer()
            // Avatar
            SkeletonBox(width: 44, height: 44, cornerRadius: 22)
        }
        .padding(.horizontal)
    }
}

// MARK: - Filter Tabs Skeleton
struct FilterTabsSkeleton: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(0..<4, id: \.self) { _ in
                    SkeletonBox(width: 80, height: 36, cornerRadius: 18)
                }
            }
            .padding(.horizontal)
        }
    }
}

// MARK: - Square Section Skeleton
struct SquareSectionSkeleton: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Section Title
            SkeletonBox(width: 120, height: 20)

            // Horizontal scroll of squares
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(0..<4, id: \.self) { _ in
                        VStack(alignment: .leading, spacing: 8) {
                            SkeletonBox(height: 120, cornerRadius: 12)
                                .frame(width: 120)
                            SkeletonBox(width: 100, height: 14)
                            SkeletonBox(width: 60, height: 12)
                        }
                    }
                }
            }
        }
        .padding(.horizontal)
    }
}

// MARK: - Grid Section Skeleton
struct GridSectionSkeleton: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Section Title
            SkeletonBox(width: 140, height: 20)

            // 2 rows grid
            VStack(spacing: 16) {
                ForEach(0..<2, id: \.self) { _ in
                    HStack(spacing: 12) {
                        SkeletonBox(height: 80, cornerRadius: 8)
                            .frame(width: 80)

                        VStack(alignment: .leading, spacing: 8) {
                            SkeletonBox(width: 60, height: 10)
                            SkeletonBox(height: 14)
                            SkeletonBox(width: 80, height: 12)
                        }

                        Spacer()
                    }
                }
            }
        }
        .padding(.horizontal)
    }
}

// MARK: - Big Square Section Skeleton
struct BigSquareSectionSkeleton: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Section Title
            SkeletonBox(width: 120, height: 20)

            // Big squares
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(0..<3, id: \.self) { _ in
                        VStack(alignment: .leading, spacing: 8) {
                            SkeletonBox(height: 160, cornerRadius: 12)
                                .frame(width: 180)
                            SkeletonBox(width: 140, height: 16)
                            SkeletonBox(width: 80, height: 12)
                        }
                    }
                }
            }
        }
        .padding(.horizontal)
    }
}

// MARK: - Queue Section Skeleton
struct QueueSectionSkeleton: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Section Title + subtitle
            HStack {
                SkeletonBox(width: 80, height: 20)
                Spacer()
                SkeletonBox(width: 100, height: 14)
            }

            // Big card
            SkeletonBox(height: 180, cornerRadius: 16)
        }
        .padding(.horizontal)
    }
}

// MARK: - Full Home Skeleton
struct HomeSkeleton: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                HeaderSkeleton()

                // Filter Tabs
                FilterTabsSkeleton()

                // Sections
                QueueSectionSkeleton()
                SquareSectionSkeleton()
                GridSectionSkeleton()
                BigSquareSectionSkeleton()
                SquareSectionSkeleton()
            }
            .padding(.vertical)
        }
    }
}

// MARK: - Preview
#Preview {
    HomeSkeleton()
        .background(Color.black)
        .preferredColorScheme(.dark)
}
