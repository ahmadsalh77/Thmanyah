//
//  BaseUITest.swift
//  ThmanyahUITests
//
//  Created by ahmad saleh on 11/12/2025.
//

import XCTest

/// Base class for all UI tests providing common setup and utilities
class BaseUITest: XCTestCase {

    // MARK: - Properties
    var app: XCUIApplication!

    // MARK: - Timeout Constants
    enum Timeout {
        static let short: TimeInterval = 3
        static let medium: TimeInterval = 5
        static let long: TimeInterval = 10
        static let veryLong: TimeInterval = 20
    }

    // MARK: - Setup & Teardown
    override func setUpWithError() throws {
        try super.setUpWithError()
        continueAfterFailure = false

        app = XCUIApplication()
        configureApp()
        app.launch()

        // Force Portrait orientation after launch
        let device = XCUIDevice.shared
        device.orientation = .portrait

        // Wait for orientation to settle
        Thread.sleep(forTimeInterval: 0.5)
    }

    override func tearDownWithError() throws {
        app.terminate()
        app = nil
        try super.tearDownWithError()
    }

    // MARK: - Configuration

    /// Override to add custom launch arguments
    func configureApp() {
        app.launchArguments = ["--uitesting"]
        // Add more arguments as needed:
        // app.launchArguments.append("--reset-state")
        // app.launchArguments.append("--mock-network")
    }

    // MARK: - Helper Methods

    /// Waits for app to become idle
    func waitForAppToSettle(timeout: TimeInterval = Timeout.short) {
        let idleExpectation = expectation(description: "App settled")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            idleExpectation.fulfill()
        }
        wait(for: [idleExpectation], timeout: timeout)
    }

    /// Takes a screenshot and attaches it to test results
    func takeScreenshot(name: String) {
        let screenshot = app.screenshot()
        let attachment = XCTAttachment(screenshot: screenshot)
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    /// Asserts element exists with custom failure message
    func assertExists(_ element: XCUIElement, timeout: TimeInterval = Timeout.medium, message: String? = nil) {
        let exists = element.waitForExistence(timeout: timeout)
        XCTAssertTrue(exists, message ?? "Expected \(element.identifier) to exist")
    }

    /// Asserts element does not exist
    func assertNotExists(_ element: XCUIElement, timeout: TimeInterval = Timeout.short, message: String? = nil) {
        let disappeared = element.waitUntilDisappears(timeout: timeout)
        XCTAssertTrue(disappeared, message ?? "Expected \(element.identifier) to not exist")
    }
}
