//
//  HomeView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = DependencyContainer.shared.makeHomeViewModel()
    @State private var showSearch = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if viewModel.isLoading && viewModel.sections.isEmpty {
                HomeSkeleton()
            } else if let errorType = viewModel.errorType, viewModel.sections.isEmpty {
                ErrorRetryView(
                    type: errorType,
                    message: viewModel.errorMessage
                ) {
                    Task { await viewModel.retry() }
                }
                .accessibilityIdentifier(AccessibilityIdentifiers.Home.errorView)
            } else {
                VStack(spacing: 0) {
                    HomeHeaderView(
                        onSearchTap: { showSearch = true },
                        onProfileTap: { }
                    )
                    contentView
                }
                .accessibilityIdentifier(AccessibilityIdentifiers.Home.screenView)
            }
        }
        .task {
            await viewModel.fetchSections()
        }
        .fullScreenCover(isPresented: $showSearch) {
            SearchViewRepresentable()
                .ignoresSafeArea()
        }
    }

    // MARK: - Content View
    private var contentView: some View {
        ScrollView {
            LazyVStack(spacing: 24) {
                ForEach(Array(viewModel.sections.enumerated()), id: \.offset) { index, section in
                    sectionView(for: section, isHighlighted: index % 2 != 0)
                        .accessibilityIdentifier(AccessibilityIdentifiers.Home.section(at: index))
                        .onAppear {
                            if section.id == viewModel.sections.last?.id {
                                Task { await viewModel.loadMore() }
                            }
                        }
                }

                if viewModel.isLoadingMore {
                    LoadingMoreView()
                }
            }
            .padding(.vertical)
        }
        .accessibilityIdentifier(AccessibilityIdentifiers.Home.scrollView)
        .refreshable {
            Task {
                await viewModel.refresh()
            }
        }
    }

    // MARK: - Section View Builder
    @ViewBuilder
    private func sectionView(for section: Section, isHighlighted: Bool = false) -> some View {
        if let content = section.content, !content.isEmpty {
            switch section.type {
            case .square:
                SquareSectionView(title: section.name ?? "", content: content, isHighlighted: isHighlighted)
            case .twoLinesGrid:
                GridSectionView(title: section.name ?? "", content: content, isHighlighted: isHighlighted)
            case .bigSquare:
                BigSquareSectionView(title: section.name ?? "", content: content, isHighlighted: isHighlighted)
            case .queue:
                QueueSectionView(title: section.name ?? "", content: content)
            default:
                EmptyView()
            }
        }
    }
}

#Preview {
    HomeView()
}
