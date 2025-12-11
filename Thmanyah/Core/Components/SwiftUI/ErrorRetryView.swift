//
//  ErrorRetryView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//
import SwiftUI

enum ErrorType: Equatable {
    case network
    case general
    case empty
    case custom(icon: String, title: String)

    var icon: String {
        switch self {
        case .network: return AppIcons.wifi
        case .general: return AppIcons.error
        case .empty: return AppIcons.empty
        case .custom(let icon, _): return icon
        }
    }

    var titleKey: LocalizedStringKey {
        switch self {
        case .network: return L10n.Error.noInternet
        case .general: return L10n.Error.somethingWrong
        case .empty: return L10n.Error.noResults
        case .custom(_, let title): return LocalizedStringKey(title)
        }
    }
}

struct ErrorRetryView: View {
    let type: ErrorType
    var message: String? = nil
    var onRetry: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: type.icon)
                .font(.system(size: 50))
                .foregroundColor(.gray)

            Text(type.titleKey)
                .appFont(.bodyLarge)
                .foregroundColor(.white)

            if let message {
                Text(message)
                    .appFont(.caption)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }

            if let onRetry {
                Button(action: onRetry) {
                    Text(L10n.Error.tryAgain)
                        .appFont(.bodyMedium)
                        .foregroundColor(.black)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .clipShape(Capsule())
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black)
    }
}

#Preview("Network Error") {
    ErrorRetryView(type: .network, message: "Please check your connection") {
        print("Retry")
    }
}

#Preview("Empty State") {
    ErrorRetryView(type: .empty)
}
