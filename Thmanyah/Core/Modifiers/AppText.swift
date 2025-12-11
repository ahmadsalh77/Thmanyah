//
//  AppText.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

// MARK: - App Font Modifier
struct AppFontModifier: ViewModifier {
    let weight: IBMPlexWeight
    let size: CGFloat

    func body(content: Content) -> some View {
        content
            .font(.ibmPlexArabic(weight, size: size))
    }
}

// MARK: - App Text Style Modifier
struct AppTextStyleModifier: ViewModifier {
    let weight: IBMPlexWeight
    let size: CGFloat
    let color: Color

    func body(content: Content) -> some View {
        content
            .font(.ibmPlexArabic(weight, size: size))
            .foregroundStyle(color)
    }
}

// MARK: - View Extension
extension View {
    func appTextStyle(
        _ weight: IBMPlexWeight = .regular,
        size: CGFloat = 14,
        color: Color = .primary
    ) -> some View {
        modifier(AppTextStyleModifier(weight: weight, size: size, color: color))
    }
}
