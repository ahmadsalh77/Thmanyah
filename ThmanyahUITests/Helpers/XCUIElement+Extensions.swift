//
//  XCUIElement+Extensions.swift
//  ThmanyahUITests
//
//  Created by ahmad saleh on 11/12/2025.
//

import XCTest

extension XCUIElement {

    // MARK: - Wait Helpers

    /// Waits for element to be hittable (visible and enabled)
    @discardableResult
    func waitUntilHittable(timeout: TimeInterval = 10) -> Bool {
        let predicate = NSPredicate(format: "isHittable == true")
        let expectation = XCTNSPredicateExpectation(predicate: predicate, object: self)
        let result = XCTWaiter.wait(for: [expectation], timeout: timeout)
        return result == .completed
    }

    /// Waits for element to disappear
    @discardableResult
    func waitUntilDisappears(timeout: TimeInterval = 10) -> Bool {
        let predicate = NSPredicate(format: "exists == false")
        let expectation = XCTNSPredicateExpectation(predicate: predicate, object: self)
        let result = XCTWaiter.wait(for: [expectation], timeout: timeout)
        return result == .completed
    }

    // MARK: - Safe Actions

    /// Safely taps element after waiting for it to be hittable
    func safeTap(timeout: TimeInterval = 10) {
        guard waitUntilHittable(timeout: timeout) else {
            XCTFail("Element \(identifier) not hittable after \(timeout) seconds")
            return
        }
        tap()
    }

    /// Safely types text after clearing existing content
    func safeClearAndType(_ text: String, timeout: TimeInterval = 10) {
        guard waitUntilHittable(timeout: timeout) else {
            XCTFail("Element \(identifier) not hittable for typing")
            return
        }
        tap()

        // Clear existing text
        if let existingText = value as? String, !existingText.isEmpty {
            let deleteString = String(repeating: XCUIKeyboardKey.delete.rawValue, count: existingText.count)
            typeText(deleteString)
        }

        typeText(text)
    }

    // MARK: - Scroll Helpers

    /// Scrolls until element becomes visible
    func scrollToElement(in scrollView: XCUIElement, direction: SwipeDirection = .up, maxSwipes: Int = 10) -> Bool {
        var swipeCount = 0

        while !isHittable && swipeCount < maxSwipes {
            switch direction {
            case .up:
                scrollView.swipeUp()
            case .down:
                scrollView.swipeDown()
            case .left:
                scrollView.swipeLeft()
            case .right:
                scrollView.swipeRight()
            }
            swipeCount += 1
        }

        return isHittable
    }

    enum SwipeDirection {
        case up, down, left, right
    }
}
