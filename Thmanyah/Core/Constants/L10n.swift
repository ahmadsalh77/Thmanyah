//
//  L10n.swift
//  Thmanyah
//
//  Created by ahmad saleh on 10/12/2025.
//

import SwiftUI

enum L10n {

    // MARK: - Greetings
    enum Greeting {
        static let goodMorning: LocalizedStringKey = "Good Morning"
        static let goodAfternoon: LocalizedStringKey = "Good Afternoon"
        static let goodEvening: LocalizedStringKey = "Good Evening"
        static let hello: LocalizedStringKey = "Hello"
    }

    // MARK: - Errors
    enum Error {
        static let noInternet: LocalizedStringKey = "No Internet Connection"
        static let somethingWrong: LocalizedStringKey = "Something went wrong"
        static let noResults: LocalizedStringKey = "No Results Found"
        static let tryAgain: LocalizedStringKey = "Try Again"
    }

    // MARK: - Home
    enum Home {
        static let seeAll: LocalizedStringKey = "See All"
    }

    // MARK: - Security
    enum Security {
        static let warningTitle: LocalizedStringKey = "Security Warning"
        static let jailbreakMessage: LocalizedStringKey = "This device appears to be jailbroken. For security reasons, the app cannot run on compromised devices."
    }

    // MARK: - Search
    enum Search {
        // SwiftUI
        static let placeholder: LocalizedStringKey = "Search podcasts..."
        static let noResults: LocalizedStringKey = "No results found"
    }

}

// UIKit
extension L10n.Search {
    enum Strings {
        static let placeholder = String(localized: "Search podcasts...")
    }
}
