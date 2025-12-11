//
//  AppLabel.swift
//  MotoryMazad
//
//  Created by ahmad saleh on 20/11/2022.
//

import UIKit

@IBDesignable
final class AppLabel: UILabel {

    @IBInspectable var fontWeight: String = "" {
        didSet {
            applyFont()
        }
    }

    private var hasAppliedFont = false

    override func awakeFromNib() {
        super.awakeFromNib()
        applyFont()
    }

    private func applyFont() {
        guard !hasAppliedFont || !fontWeight.isEmpty else { return }
        hasAppliedFont = true

        let size = font.pointSize
        let weight = getWeight()

        if let customFont = UIFont(name: weight.fontName, size: size) {
            font = customFont
        }
    }

    private func getWeight() -> IBMPlexWeight {
        if !fontWeight.isEmpty {
            return IBMPlexWeight.from(fontWeight)
        }
        return detectWeightFromFont()
    }

    private func detectWeightFromFont() -> IBMPlexWeight {
        guard let traits = font.fontDescriptor.object(forKey: .traits) as? [UIFontDescriptor.TraitKey: Any],
              let weightValue = traits[.weight] as? CGFloat else {
            return .medium
        }

        switch weightValue {
        case ...(-0.5): return .thin
        case -0.5..<(-0.2): return .extraLight
        case -0.2..<0: return .light
        case 0..<0.2: return .regular
        case 0.2..<0.4: return .medium
        case 0.4..<0.6: return .semiBold
        default: return .bold
        }
    }
}
