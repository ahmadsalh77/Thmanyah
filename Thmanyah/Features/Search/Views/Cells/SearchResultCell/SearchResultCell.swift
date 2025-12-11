//
//  SearchResultCell.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import UIKit

final class SearchResultCell: UITableViewCell {

    // MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var podcastImageView: UIImageView!
    @IBOutlet weak var titleLabel: AppLabel!
    @IBOutlet weak var descriptionLabel: AppLabel!
    @IBOutlet weak var episodeCountLabel: AppLabel!

    // MARK: - Lifecycle
    override func prepareForReuse() {
        super.prepareForReuse()
        podcastImageView.image = nil
    }

    // MARK: - Configure
    func configure(with content: SearchContent) {
        titleLabel.text = content.name
        descriptionLabel.text = content.description

        if let count = content.episodeCount {
            episodeCountLabel.text = "\(count) episodes"
        } else if let duration = content.duration, let durationInt = Int(duration) {
            let minutes = durationInt / 60
            episodeCountLabel.text = "\(minutes) min"
        } else {
            episodeCountLabel.text = nil
        }
        podcastImageView.loadImage(from: content.avatarUrl)
    }
}
