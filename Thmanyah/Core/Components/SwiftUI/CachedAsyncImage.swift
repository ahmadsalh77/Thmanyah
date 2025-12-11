//
//  CachedAsyncImage.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import SwiftUI

struct CachedAsyncImage: View {
    let url: String?
    var size: CGFloat? = 140
    var cornerRadius: CGFloat = 16

    @State private var image: UIImage?
    @State private var isLoading = false

    var body: some View {
        Group {
            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } else {
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.gray.opacity(0.3))
                    .shimmer()
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
        .task(id: url) {
            await loadImage()
        }
    }

    private func loadImage() async {
        guard let urlString = url,
              let originalURL = URL(string: urlString) else { return }

        let url = optimizedURL(from: originalURL)

        // Check cache
        if let cached = ImageCache.shared.image(for: url) {
            self.image = cached
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            let config = URLSessionConfiguration.default
            config.timeoutIntervalForResource = 30
            let session = URLSession(configuration: config)

            let (data, _) = try await session.data(from: url)
            let targetSize = size ?? 200
            let scale = await MainActor.run { UITraitCollection.current.displayScale }
            if let downloaded = downsample(data: data, to: targetSize * scale) {
                ImageCache.shared.setImage(downloaded, for: url)
                await MainActor.run {
                    self.image = downloaded
                }
            }
        } catch {
            if !(error is CancellationError) {
                #if DEBUG
                print("⚠️ Failed to load image: \(error.localizedDescription)")
                #endif
            }
        }
    }

    private func optimizedURL(from url: URL) -> URL {
        var urlString = url.absoluteString

        // NPR images support ?s= parameter
        if urlString.contains("npr.org") && urlString.contains("?s=") {
            let scale = UITraitCollection.current.displayScale
            let targetSize = Int((size ?? 200) * scale)
            urlString = urlString.replacingOccurrences(
                of: #"\?s=\d+"#,
                with: "?s=\(targetSize)",
                options: .regularExpression
            )
            return URL(string: urlString) ?? url
        }

        return url
    }

    private func downsample(data: Data, to pointSize: CGFloat) -> UIImage? {
        let imageSourceOptions = [kCGImageSourceShouldCache: false] as CFDictionary

        guard let imageSource = CGImageSourceCreateWithData(data as CFData, imageSourceOptions) else {
            return UIImage(data: data)
        }

        let downsampleOptions = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceShouldCacheImmediately: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: pointSize
        ] as CFDictionary

        guard let downsampledImage = CGImageSourceCreateThumbnailAtIndex(imageSource, 0, downsampleOptions) else {
            return UIImage(data: data)
        }

        return UIImage(cgImage: downsampledImage)
    }
}

#Preview {
    HStack {
        CachedAsyncImage(
            url: "https://media.npr.org/assets/img/2024/01/11/podcast-politics_2023_update1_sq-be7ef464dd058fe663d9e4cfe836fb9309ad0a4d.jpg"
        )

        CachedAsyncImage(url: nil)
    }
    .padding()
    .background(Color.black)
}
