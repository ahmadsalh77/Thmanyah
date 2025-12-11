//
//  SearchViewRepresentable.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import SwiftUI
import UIKit

struct SearchViewRepresentable: UIViewControllerRepresentable {
    @Environment(\.dismiss) var dismiss

    func makeUIViewController(context: Context) -> SearchViewController {
        let viewController = SearchViewController()
        viewController.modalPresentationStyle = .fullScreen
        return viewController
    }

    func updateUIViewController(_ uiViewController: SearchViewController, context: Context) {}
}

#Preview {
    SearchViewRepresentable()
}
