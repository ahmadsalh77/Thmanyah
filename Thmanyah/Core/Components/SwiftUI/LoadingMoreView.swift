//
//  LoadingMoreView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 10/12/2025.
//

import SwiftUI

struct LoadingMoreView: View {
    var body: some View {
        HStack {
            Spacer()
            ProgressView()
                .tint(.white)
            Spacer()
        }
        .padding(.vertical, 20)
    }
}

#Preview {
    LoadingMoreView()
        .background(Color.black)
}
