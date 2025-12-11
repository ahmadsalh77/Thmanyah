//
//  JailbreakWarningView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

struct JailbreakWarningView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: AppIcons.shield)
                .font(.system(size: 80))
                .foregroundColor(.red)

            Text(L10n.Security.warningTitle)
                .font(.title.bold())

            Text(L10n.Security.jailbreakMessage)
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal, 32)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

#Preview {
    JailbreakWarningView()
}
