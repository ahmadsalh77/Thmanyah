//
//  DurationChip.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

struct DurationChip: View {
    let duration: Int

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: AppIcons.play)
                .font(.system(size: 8))

            Text(duration.formattedDuration())
                .appFont(.caption)
        }
        .foregroundColor(.white)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Color(white: 0.17))
        .clipShape(Capsule())
    }
}

#Preview {
    DurationChip(duration: 5400)
}
