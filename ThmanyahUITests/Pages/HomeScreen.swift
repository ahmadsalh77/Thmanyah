//
//  HomeScreen.swift
//  ThmanyahUITests
//
//  Created by ahmad saleh on 11/12/2025.
//

import XCTest

/// Page Object for Home Screen - encapsulates all home screen interactions
final class HomeScreen {

    // MARK: - Properties
    private let app: XCUIApplication

    // MARK: - Initialization
    init(app: XCUIApplication) {
        self.app = app
    }

    // MARK: - Elements

    var screenView: XCUIElement {
        app.otherElements[AccessibilityIdentifiers.Home.screenView]
    }

    var scrollView: XCUIElement {
        // Fallback to first scroll view if identifier not found
        let identified = app.scrollViews[AccessibilityIdentifiers.Home.scrollView]
        return identified.exists ? identified : app.scrollViews.firstMatch
    }

    var searchButton: XCUIElement {
        // Try multiple possible identifiers
        let identified = app.buttons[AccessibilityIdentifiers.Home.searchButton]
        if identified.exists { return identified }

        let namedSearch = app.buttons["Search"]
        if namedSearch.exists { return namedSearch }

        // Fallback to image-based search
        return app.buttons.matching(identifier: "magnifyingglass").firstMatch
    }

    var loadingIndicator: XCUIElement {
        app.activityIndicators[AccessibilityIdentifiers.Home.loadingIndicator]
    }

    var errorView: XCUIElement {
        app.otherElements[AccessibilityIdentifiers.Home.errorView]
    }

    var retryButton: XCUIElement {
        app.buttons[AccessibilityIdentifiers.Home.retryButton]
    }

    // MARK: - State Checks

    var isDisplayed: Bool {
        scrollView.waitForExistence(timeout: 10)
    }

    var isLoading: Bool {
        loadingIndicator.exists
    }

    var hasError: Bool {
        errorView.exists
    }

    var hasContent: Bool {
        scrollView.exists && !isLoading
    }

    // MARK: - Actions

    /// Waits for home screen to fully load
    @discardableResult
    func waitForContent(timeout: TimeInterval = 10) -> Self {
        _ = scrollView.waitForExistence(timeout: timeout)

        // Wait for loading to finish if present
        if loadingIndicator.exists {
            _ = loadingIndicator.waitUntilDisappears(timeout: timeout)
        }

        return self
    }

    /// Performs pull to refresh gesture
    @discardableResult
    func pullToRefresh() -> Self {
        scrollView.swipeDown()
        // Wait for refresh to complete
        if loadingIndicator.exists {
            _ = loadingIndicator.waitUntilDisappears(timeout: 10)
        }
        return self
    }

    /// Scrolls down the content
    @discardableResult
    func scrollDown(times: Int = 1) -> Self {
        for _ in 0..<times {
            scrollView.swipeUp()
        }
        return self
    }

    /// Scrolls up the content
    @discardableResult
    func scrollUp(times: Int = 1) -> Self {
        for _ in 0..<times {
            scrollView.swipeDown()
        }
        return self
    }

    /// Scrolls to bottom to trigger infinite scroll
    @discardableResult
    func scrollToBottom(maxSwipes: Int = 5) -> Self {
        for _ in 0..<maxSwipes {
            scrollView.swipeUp()
            // Small delay to allow content loading
            Thread.sleep(forTimeInterval: 0.5)
        }
        return self
    }

    /// Taps search button to navigate to search
    @discardableResult
    func tapSearchButton() -> SearchScreen {
        // Wait for button to be hittable (animation to complete)
        if searchButton.waitUntilHittable(timeout: 5) {
            searchButton.tap()
        }
        return SearchScreen(app: app)
    }

    /// Taps retry button when error is shown
    @discardableResult
    func tapRetry() -> Self {
        if retryButton.waitForExistence(timeout: 3) {
            retryButton.tap()
        }
        return self
    }

    // MARK: - Verification

    /// Verifies home screen is displayed correctly
    func verifyIsDisplayed() {
        XCTAssertTrue(isDisplayed, "Home screen should be displayed")
    }

    /// Verifies content is loaded
    func verifyContentLoaded() {
        XCTAssertTrue(hasContent, "Home screen should have content")
        XCTAssertFalse(isLoading, "Loading indicator should not be visible")
    }

    /// Verifies search button is accessible
    func verifySearchButtonExists() {
        XCTAssertTrue(searchButton.waitUntilHittable(timeout: 5), "Search button should be hittable")
    }
}
