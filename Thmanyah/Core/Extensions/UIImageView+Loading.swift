//
//  UIImageView+Loading.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import UIKit

extension UIImageView {

    private static var taskKey: UInt8 = 0

    private var imageLoadTask: Task<Void, Never>? {
        get { objc_getAssociatedObject(self, &Self.taskKey) as? Task<Void, Never> }
        set { objc_setAssociatedObject(self, &Self.taskKey, newValue, .OBJC_ASSOCIATION_RETAIN) }
    }

    func loadImage(from urlString: String?, placeholder: UIImage? = nil, animated: Bool = true) {
        // Cancel previous
        imageLoadTask?.cancel()
        imageLoadTask = nil

        // Validate URL
        guard let urlString,
              !urlString.isEmpty,
              let url = URL(string: urlString) else {
            image = placeholder
            return
        }

        // Check cache
        if let cachedImage = ImageCache.shared.image(for: url) {
            image = cachedImage
            return
        }

        // Show placeholder
        image = placeholder

        // Load from network
        imageLoadTask = Task { [weak self] in
            guard let self else { return }

            do {
                let (data, _) = try await URLSession.shared.data(from: url)

                guard !Task.isCancelled,
                      let downloadedImage = UIImage(data: data) else { return }

                // Cache
                ImageCache.shared.setImage(downloadedImage, for: url)

                // Update UI
                await MainActor.run {
                    if animated {
                        UIView.transition(
                            with: self,
                            duration: 0.25,
                            options: .transitionCrossDissolve
                        ) {
                            self.image = downloadedImage
                        }
                    } else {
                        self.image = downloadedImage
                    }
                }
            } catch {
                // Silent fail
            }
        }
    }

    func cancelImageLoad() {
        imageLoadTask?.cancel()
        imageLoadTask = nil
    }
}
