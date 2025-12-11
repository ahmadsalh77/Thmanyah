//
//  SearchViewRepresentable.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import SwiftUI
import UIKit

struct SearchViewRepresentable: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> SearchViewController {
        let storyboard = UIStoryboard(name: "Search", bundle: nil)
        let viewController = storyboard.instantiateViewController(
            withIdentifier: "SearchViewController"
        ) as? SearchViewController ?? SearchViewController()
        viewController.modalPresentationStyle = .fullScreen
        return viewController
    }

    func updateUIViewController(_ uiViewController: SearchViewController, context: Context) {}
}

#Preview {
    SearchViewRepresentable()
}
