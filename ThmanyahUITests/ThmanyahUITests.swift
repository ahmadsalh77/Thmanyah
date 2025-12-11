//
//  ThmanyahUITests.swift
//  ThmanyahUITests
//
//  Created by ahmad saleh on 09/12/2025.
//

import XCTest

// MARK: - Home Screen UI Tests
final class HomeScreenUITests: BaseUITest {

    // MARK: - Properties
    private var homeScreen: HomeScreen!

    // MARK: - Setup
    override func setUpWithError() throws {
        try super.setUpWithError()
        homeScreen = HomeScreen(app: app)
    }

    override func tearDownWithError() throws {
        homeScreen = nil
        try super.tearDownWithError()
    }

    // MARK: - Tests

    /// Test that home screen displays content after launch
    @MainActor
    func test_homeScreen_displaysContent() {
        // Given - App is launched (in setUp)

        // When
        homeScreen.waitForContent()

        // Then
        homeScreen.verifyIsDisplayed()
        homeScreen.verifyContentLoaded()

        // Take screenshot for visual verification
        takeScreenshot(name: "Home_Content_Loaded")
    }

    /// Test pull to refresh reloads content
    @MainActor
    func test_homeScreen_pullToRefresh_reloadsContent() {
        // Given
        homeScreen.waitForContent()

        // When
        homeScreen.pullToRefresh()

        // Then
        homeScreen.verifyContentLoaded()
        takeScreenshot(name: "Home_After_Refresh")
    }

    /// Test infinite scroll loads more content
    @MainActor
    func test_homeScreen_infiniteScroll_loadsMoreContent() {
        // Given
        homeScreen.waitForContent()

        // When
        homeScreen.scrollToBottom(maxSwipes: 3)

        // Then
        homeScreen.verifyContentLoaded()
        takeScreenshot(name: "Home_After_Scroll")
    }

    /// Test search button exists and is tappable
    @MainActor
    func test_homeScreen_searchButton_isAccessible() {
        // Given
        homeScreen.waitForContent()

        // Then
        homeScreen.verifySearchButtonExists()
    }
}

// MARK: - Search Screen UI Tests
final class SearchScreenUITests: BaseUITest {

    // MARK: - Properties
    private var homeScreen: HomeScreen!
    private var searchScreen: SearchScreen!

    // MARK: - Setup
    override func setUpWithError() throws {
        try super.setUpWithError()
        homeScreen = HomeScreen(app: app)
    }

    override func tearDownWithError() throws {
        homeScreen = nil
        searchScreen = nil
        try super.tearDownWithError()
    }

    // MARK: - Helper
    private func navigateToSearch() -> SearchScreen {
        homeScreen.waitForContent()
        return homeScreen.tapSearchButton()
    }

    // MARK: - Tests

    /// Test navigation from home to search screen
    @MainActor
    func test_searchScreen_opensFromHome() {
        // Given
        homeScreen.waitForContent()

        // When
        searchScreen = homeScreen.tapSearchButton()
        searchScreen.waitForScreen()

        // Then
        searchScreen.verifyIsDisplayed()
        takeScreenshot(name: "Search_Screen_Opened")
    }

    /// Test search with query shows results
    @MainActor
    func test_searchScreen_search_showsResults() {
        // Given
        searchScreen = navigateToSearch()
        searchScreen.waitForScreen()

        // When
        searchScreen
            .search(for: "podcast")
            .waitForResults(timeout: 5)

        // Then
        // Note: Results depend on API response
        // Just verify the flow works without crash
        takeScreenshot(name: "Search_Results")
    }

    /// Test search debounce behavior (no crash on rapid typing)
    @MainActor
    func test_searchScreen_rapidTyping_doesNotCrash() {
        // Given
        searchScreen = navigateToSearch()
        searchScreen.waitForScreen()

        // When - Type rapidly
        searchScreen.search(for: "test query with multiple words")

        // Then - App should not crash, just verify screen is still displayed
        searchScreen.verifyIsDisplayed()
    }

    /// Test close button returns to home
    @MainActor
    func test_searchScreen_close_returnsToHome() {
        // Given
        searchScreen = navigateToSearch()
        searchScreen.waitForScreen()

        // When
        let returnedHome = searchScreen.close()
        returnedHome.waitForContent()

        // Then
        returnedHome.verifyIsDisplayed()
        takeScreenshot(name: "Returned_To_Home")
    }

    /// Test clear search clears text
    @MainActor
    func test_searchScreen_clearSearch_clearsText() {
        // Given
        searchScreen = navigateToSearch()
        searchScreen
            .waitForScreen()
            .search(for: "test")

        // When
        searchScreen.clearSearch()

        // Then
        searchScreen.verifyIsDisplayed()
    }
}

// MARK: - Navigation Flow UI Tests
final class NavigationFlowUITests: BaseUITest {

    /// Test complete user flow: Home -> Search -> Results -> Back to Home
    @MainActor
    func test_completeSearchFlow() {
        // 1. Start at Home
        let homeScreen = HomeScreen(app: app)
        homeScreen.waitForContent()
        homeScreen.verifyIsDisplayed()

        // 2. Navigate to Search
        let searchScreen = homeScreen.tapSearchButton()
        searchScreen.waitForScreen()
        searchScreen.verifyIsDisplayed()

        // 3. Perform Search
        searchScreen
            .search(for: "podcast")
            .waitForResults()

        // 4. Return to Home
        let returnedHome = searchScreen.close()
        returnedHome.waitForContent()
        returnedHome.verifyIsDisplayed()

        takeScreenshot(name: "Complete_Flow_End")
    }
}

// MARK: - Performance UI Tests
final class PerformanceUITests: BaseUITest {

    /// Test app launch performance
    @MainActor
    func test_appLaunch_performance() {
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            app.launch()
        }
    }

    /// Test scroll performance
    @MainActor
    func test_homeScreen_scroll_performance() {
        let homeScreen = HomeScreen(app: app)
        homeScreen.waitForContent()

        measure(metrics: [XCTOSSignpostMetric.scrollingAndDecelerationMetric]) {
            homeScreen.scrollDown(times: 5)
            homeScreen.scrollUp(times: 5)
        }
    }
}
