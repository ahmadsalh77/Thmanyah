//
//  SectionHeader.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

struct SectionHeader: View {
    let title: String
    var isHighlighted: Bool = false
    var onTap: (() -> Void)? = nil

    private var titleColor: Color {
        isHighlighted ? .yellow : .white
    }

    var body: some View {
        HStack {
            HStack(spacing: 6) {
                Text(title)
                    .appFont(.headerSmall)
                    .foregroundColor(titleColor)

                if isHighlighted {
                    Image(systemName: AppIcons.star)
                        .foregroundColor(titleColor)
                        .font(.system(size: 14))
                }
            }

            Spacer()

            Button(action: { onTap?() }) {
                Image(systemName: AppIcons.chevronRight)
                    .foregroundColor(.gray)
                    .font(.system(size: 14, weight: .semibold))
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    VStack(spacing: 30) {
        SectionHeader(
            title: "Listen before others do",
            isHighlighted: true
        )

        SectionHeader(
            title: "New episodes"
        )
    }
    .padding()
    .background(Color.black)
}
