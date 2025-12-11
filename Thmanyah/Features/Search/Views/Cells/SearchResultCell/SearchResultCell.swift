//
//  SearchResultCell.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import UIKit

final class SearchResultCell: UITableViewCell {

    // MARK: - Static
    static let identifier = "SearchResultCell"
    static let nib: UINib = UINib(nibName: "SearchResultCell", bundle: nil)

    // MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var podcastImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var episodeCountLabel: UILabel!

    // MARK: - Properties
    private var imageLoadTask: Task<Void, Never>?

    // MARK: - Lifecycle
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        imageLoadTask?.cancel()
        podcastImageView.image = nil
        titleLabel.text = nil
        descriptionLabel.text = nil
        episodeCountLabel.text = nil
    }

    // MARK: - Setup
    private func setupUI() {
        // Cell
        backgroundColor = .clear
        selectionStyle = .none

        // Container
        containerView.backgroundColor = UIColor.white.withAlphaComponent(0.05)
        containerView.layer.cornerRadius = 12

        // Image
        podcastImageView.layer.cornerRadius = 8
        podcastImageView.clipsToBounds = true
        podcastImageView.contentMode = .scaleAspectFill
        podcastImageView.backgroundColor = UIColor.white.withAlphaComponent(0.1)

        // Labels
        titleLabel.textColor = .white
        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)

        descriptionLabel.textColor = .gray
        descriptionLabel.font = .systemFont(ofSize: 14, weight: .regular)

        episodeCountLabel.textColor = UIColor.white.withAlphaComponent(0.6)
        episodeCountLabel.font = .systemFont(ofSize: 12, weight: .medium)
    }

    // MARK: - Configure
    func configure(with content: SearchContent) {
        titleLabel.text = content.name
        descriptionLabel.text = content.description

        if let count = content.episodeCount {
            episodeCountLabel.text = "\(count) episodes"
        } else if let duration = content.duration {
            let minutes = duration / 60
            episodeCountLabel.text = "\(minutes) min"
        } else {
            episodeCountLabel.text = nil
        }

        loadImage(from: content.avatarUrl)
    }

    // MARK: - Image Loading
    private func loadImage(from urlString: String?) {
        guard let urlString = urlString, let url = URL(string: urlString) else {
            podcastImageView.image = nil
            return
        }

        // Check cache first
        if let cachedImage = ImageCache.shared.get(forKey: urlString) {
            podcastImageView.image = cachedImage
            return
        }

        // Load from network
        imageLoadTask = Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)

                guard !Task.isCancelled else { return }

                if let image = UIImage(data: data) {
                    // Cache it
                    ImageCache.shared.set(image, forKey: urlString)

                    // Update UI with animation
                    await MainActor.run {
                        UIView.transition(
                            with: podcastImageView,
                            duration: 0.3,
                            options: .transitionCrossDissolve
                        ) {
                            self.podcastImageView.image = image
                        }
                    }
                }
            } catch {
                // Silently fail
            }
        }
    }
}
