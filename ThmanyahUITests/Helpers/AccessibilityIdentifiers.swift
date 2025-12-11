//
//  AccessibilityIdentifiers.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//
//  Note: This file should be included in both main app target and UI tests target
//  to ensure accessibility identifiers are consistent between implementation and testing

import Foundation

/// Centralized accessibility identifiers for UI testing
/// Shared between main app and UI tests for consistency
enum AccessibilityIdentifiers {

    // MARK: - Home Screen
    enum Home {
        static let screenView = "home_screen"
        static let scrollView = "home_scroll_view"
        static let searchButton = "home_search_button"
        static let refreshControl = "home_refresh_control"
        static let loadingIndicator = "home_loading_indicator"
        static let errorView = "home_error_view"
        static let retryButton = "home_retry_button"

        // Sections
        static let sectionContainer = "home_section_container"
        static func section(at index: Int) -> String { "home_section_\(index)" }
        static func sectionHeader(named name: String) -> String { "section_header_\(name)" }
    }

    // MARK: - Search Screen
    enum Search {
        static let screenView = "search_screen"
        static let searchBar = "search_bar"
        static let searchTextField = "search_text_field"
        static let closeButton = "search_close_button"
        static let cancelButton = "search_cancel_button"
        static let resultsTableView = "search_results_table"
        static let loadingIndicator = "search_loading_indicator"
        static let emptyStateView = "search_empty_state"
        static let errorView = "search_error_view"

        static func resultCell(at index: Int) -> String { "search_result_cell_\(index)" }
    }

    // MARK: - Common
    enum Common {
        static let loadingView = "loading_view"
        static let errorView = "error_view"
        static let retryButton = "retry_button"
    }
}
