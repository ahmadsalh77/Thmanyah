//
//  Font+Extensions.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//
import SwiftUI
import UIKit

// MARK: - IBM Plex Weight 
enum IBMPlexWeight: String, CaseIterable {
    case thin
    case extraLight
    case light
    case regular
    case text
    case medium
    case semiBold
    case bold

    var fontName: String {
        switch self {
        case .thin: return "IBMPlexSansArabic-Thin"
        case .extraLight: return "IBMPlexSansArabic-ExtraLight"
        case .light: return "IBMPlexSansArabic-Light"
        case .regular: return "IBMPlexSansArabic-Regular"
        case .text: return "IBMPlexSansArabic-Text"
        case .medium: return "IBMPlexSansArabic-Medium"
        case .semiBold: return "IBMPlexSansArabic-SemiBold"
        case .bold: return "IBMPlexSansArabic-Bold"
        }
    }

    static func from(_ name: String) -> IBMPlexWeight {
        switch name.lowercased() {
        case "thin": return .thin
        case "extralight": return .extraLight
        case "light": return .light
        case "regular": return .regular
        case "text": return .text
        case "medium": return .medium
        case "semibold": return .semiBold
        case "bold": return .bold
        default: return .medium
        }
    }
}

// MARK: - SwiftUI Font Extension
extension Font {
    static func ibmPlexArabic(_ weight: IBMPlexWeight, size: CGFloat) -> Font {
        .custom(weight.fontName, size: size)
    }
}

// MARK: - App Typography
enum AppFont: String, CaseIterable {
    case headerLarge
    case headerMedium
    case headerSmall
    case bodyLarge
    case bodyMedium
    case bodySmall
    case caption

    var size: CGFloat {
        switch self {
        case .headerLarge: return 24
        case .headerMedium: return 20
        case .headerSmall: return 18
        case .bodyLarge: return 16
        case .bodyMedium: return 14
        case .bodySmall: return 12
        case .caption: return 11
        }
    }

    var weight: IBMPlexWeight {
        switch self {
        case .headerLarge, .headerMedium, .headerSmall:
            return .bold
        case .bodyLarge, .bodyMedium:
            return .medium
        case .bodySmall, .caption:
            return .regular
        }
    }

    // UIKit Support
    var uiFont: UIFont {
        UIFont(name: weight.fontName, size: size) ?? .systemFont(ofSize: size)
    }

    static func from(_ name: String) -> AppFont {
        AppFont(rawValue: name) ?? .bodyMedium
    }
}

// MARK: - View Extension
extension View {
    func appFont(_ style: AppFont) -> some View {
        self.font(.ibmPlexArabic(style.weight, size: style.size))
    }

    func appFont(_ weight: IBMPlexWeight, size: CGFloat) -> some View {
        self.font(.ibmPlexArabic(weight, size: size))
    }
}
