//
//  SearchScreen.swift
//  ThmanyahUITests
//
//  Created by ahmad saleh on 11/12/2025.
//

import XCTest

/// Page Object for Search Screen - encapsulates all search screen interactions
final class SearchScreen {

    // MARK: - Properties
    private let app: XCUIApplication

    // MARK: - Initialization
    init(app: XCUIApplication) {
        self.app = app
    }

    // MARK: - Elements

    var screenView: XCUIElement {
        app.otherElements[AccessibilityIdentifiers.Search.screenView]
    }

    var searchBar: XCUIElement {
        // Try identified search bar first
        let identified = app.searchFields[AccessibilityIdentifiers.Search.searchBar]
        if identified.exists { return identified }

        // Fallback to first search field
        let searchField = app.searchFields.firstMatch
        if searchField.exists { return searchField }

        // Fallback to text field
        return app.textFields.firstMatch
    }

    var closeButton: XCUIElement {
        // Try multiple possible identifiers
        let identified = app.buttons[AccessibilityIdentifiers.Search.closeButton]
        if identified.exists { return identified }

        let cancel = app.buttons["Cancel"]
        if cancel.exists { return cancel }

        let close = app.buttons["Close"]
        if close.exists { return close }

        // Navigation bar back button
        return app.navigationBars.buttons.element(boundBy: 0)
    }

    var resultsTableView: XCUIElement {
        let identified = app.tables[AccessibilityIdentifiers.Search.resultsTableView]
        return identified.exists ? identified : app.tables.firstMatch
    }

    var loadingIndicator: XCUIElement {
        app.activityIndicators[AccessibilityIdentifiers.Search.loadingIndicator]
    }

    var emptyStateView: XCUIElement {
        app.otherElements[AccessibilityIdentifiers.Search.emptyStateView]
    }

    var errorView: XCUIElement {
        app.otherElements[AccessibilityIdentifiers.Search.errorView]
    }

    // MARK: - State Checks

    var isDisplayed: Bool {
        searchBar.waitForExistence(timeout: 5)
    }

    var isLoading: Bool {
        loadingIndicator.exists
    }

    var hasResults: Bool {
        resultsTableView.exists && resultsTableView.cells.count > 0
    }

    var showsEmptyState: Bool {
        emptyStateView.exists
    }

    var hasError: Bool {
        errorView.exists
    }

    var resultCount: Int {
        resultsTableView.cells.count
    }

    // MARK: - Actions

    /// Waits for search screen to be displayed
    @discardableResult
    func waitForScreen(timeout: TimeInterval = 5) -> Self {
        _ = searchBar.waitForExistence(timeout: timeout)
        return self
    }

    /// Types search query in search bar
    @discardableResult
    func search(for query: String) -> Self {
        if searchBar.waitForExistence(timeout: 5) {
            searchBar.tap()
            searchBar.typeText(query)
        }
        return self
    }

    /// Clears search text
    @discardableResult
    func clearSearch() -> Self {
        let clearButton = searchBar.buttons.firstMatch
        if clearButton.exists {
            clearButton.tap()
        } else {
            // Manual clear
            searchBar.tap()
            if let text = searchBar.value as? String {
                let deleteString = String(repeating: XCUIKeyboardKey.delete.rawValue, count: text.count)
                searchBar.typeText(deleteString)
            }
        }
        return self
    }

    /// Waits for search results to load
    @discardableResult
    func waitForResults(timeout: TimeInterval = 5) -> Self {
        // Wait for loading to finish
        if loadingIndicator.exists {
            _ = loadingIndicator.waitUntilDisappears(timeout: timeout)
        }
        // Wait for results table
        _ = resultsTableView.waitForExistence(timeout: timeout)
        return self
    }

    /// Taps on a search result at index
    @discardableResult
    func tapResult(at index: Int) -> Self {
        let cell = resultsTableView.cells.element(boundBy: index)
        if cell.waitForExistence(timeout: 3) {
            cell.tap()
        }
        return self
    }

    /// Closes search screen and returns to home
    @discardableResult
    func close() -> HomeScreen {
        if closeButton.waitForExistence(timeout: 3) {
            closeButton.tap()
        }
        return HomeScreen(app: app)
    }

    /// Submits search (taps search button on keyboard)
    @discardableResult
    func submitSearch() -> Self {
        app.keyboards.buttons["Search"].tap()
        return self
    }

    // MARK: - Verification

    /// Verifies search screen is displayed
    func verifyIsDisplayed() {
        XCTAssertTrue(isDisplayed, "Search screen should be displayed")
    }

    /// Verifies search results are shown
    func verifyHasResults() {
        XCTAssertTrue(hasResults, "Search should have results")
    }

    /// Verifies specific result count
    func verifyResultCount(_ count: Int) {
        XCTAssertEqual(resultCount, count, "Should have \(count) results")
    }

    /// Verifies empty state is shown
    func verifyShowsEmptyState() {
        XCTAssertTrue(showsEmptyState, "Should show empty state")
    }

    /// Verifies search bar contains expected text
    func verifySearchText(_ text: String) {
        let actualText = searchBar.value as? String ?? ""
        XCTAssertEqual(actualText, text, "Search bar should contain '\(text)'")
    }
}
