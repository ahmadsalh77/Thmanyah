//
//  ImageCache.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import UIKit

final class ImageCache {
    static let shared = ImageCache()

    private let cache = NSCache<NSString, UIImage>()
    private let fileManager = FileManager.default
    private let cacheDirectory: URL?

    private init() {
        // Setup memory cache
        cache.countLimit = 100
        cache.totalCostLimit = 50 * 1024 * 1024 // 50MB

        // Setup disk cache directory
        cacheDirectory = fileManager.urls(for: .cachesDirectory, in: .userDomainMask)
            .first?.appendingPathComponent("ImageCache")

        if let directory = cacheDirectory {
            try? fileManager.createDirectory(at: directory, withIntermediateDirectories: true)
        }
    }

    // MARK: - Public Methods

    func image(for url: URL) -> UIImage? {
        let key = url.absoluteString as NSString

        // Check memory cache
        if let cached = cache.object(forKey: key) {
            return cached
        }

        // Check disk cache
        if let diskImage = loadFromDisk(for: url) {
            cache.setObject(diskImage, forKey: key)
            return diskImage
        }

        return nil
    }

    func setImage(_ image: UIImage, for url: URL) {
        let key = url.absoluteString as NSString

        // Save to memory
        cache.setObject(image, forKey: key)

        // Save to disk
        saveToDisk(image, for: url)
    }

    func clearCache() {
        cache.removeAllObjects()

        if let directory = cacheDirectory {
            try? fileManager.removeItem(at: directory)
            try? fileManager.createDirectory(at: directory, withIntermediateDirectories: true)
        }
    }

    // MARK: - Private Methods

    private func diskPath(for url: URL) -> URL? {
        guard let directory = cacheDirectory else { return nil }
        let filename = url.absoluteString.data(using: .utf8)?.base64EncodedString() ?? UUID().uuidString
        return directory.appendingPathComponent(filename)
    }

    private func loadFromDisk(for url: URL) -> UIImage? {
        guard let path = diskPath(for: url),
              let data = try? Data(contentsOf: path),
              let image = UIImage(data: data) else {
            return nil
        }
        return image
    }

    private func saveToDisk(_ image: UIImage, for url: URL) {
        guard let path = diskPath(for: url),
              let data = image.jpegData(compressionQuality: 0.8) else {
            return
        }
        try? data.write(to: path)
    }
}
