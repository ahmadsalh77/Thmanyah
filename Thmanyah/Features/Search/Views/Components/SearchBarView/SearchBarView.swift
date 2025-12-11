//
//  SearchBarView.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import UIKit

protocol SearchBarViewDelegate: AnyObject {
    func searchBarDidChangeText(_ text: String)
    func searchBarDidTapSearch(_ text: String)
    func searchBarDidBeginEditing()
    func searchBarDidEndEditing()
}

// Default implementations
extension SearchBarViewDelegate {
    func searchBarDidBeginEditing() {}
    func searchBarDidEndEditing() {}
}

@IBDesignable
final class SearchBarView: UIView {

    // MARK: - IBOutlets
    @IBOutlet private weak var contentView: UIView!
    @IBOutlet private weak var textFieldContainerView: UIView!
    @IBOutlet private weak var searchIconImageView: UIImageView!
    @IBOutlet private weak var searchTextField: UITextField! {
        didSet {
            searchTextField.textAlignment = .left
        }
    }

    // MARK: - Properties
    weak var delegate: SearchBarViewDelegate?

    private let glowColor = UIColor.white.withAlphaComponent(0.7)
    private let normalBorderColor = UIColor.white.withAlphaComponent(0.2)
    private let normalButtonColor = UIColor.white.withAlphaComponent(0.1)

    // MARK: - Public Properties
    var text: String {
        get { searchTextField.text ?? "" }
        set { searchTextField.text = newValue }
    }

    var placeholder: String? {
        get { searchTextField.placeholder }
        set {
            searchTextField.attributedPlaceholder = NSAttributedString(
                string: newValue ?? "",
                attributes: [.foregroundColor: UIColor.gray]
            )
        }
    }

    var isLoading: Bool = false {
        didSet { updateLoadingState() }
    }

    var isActive: Bool = false {
        didSet { updateGlowEffect() }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit(frame: frame)
        setupUI()
    }

    // initWithCode to init view from xib or storyboard
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        commonInit(frame: nil)
        setupUI()
    }

    private func commonInit(frame _: CGRect?) {
        Bundle.main.loadNibNamed("SearchBarView", owner: self, options: nil)

        guard let contentView = contentView else { return }

        contentView.removeFromSuperview()
        addSubview(contentView)

        contentView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: topAnchor),
            contentView.leadingAnchor.constraint(equalTo: leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    // MARK: - Setup UI
    private func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear

        // TextField Container
        textFieldContainerView.backgroundColor = UIColor.white.withAlphaComponent(0.05)
        textFieldContainerView.layer.cornerRadius = 12
        textFieldContainerView.layer.borderWidth = 1.5
        textFieldContainerView.layer.borderColor = normalBorderColor.cgColor

        // Search Icon
        searchIconImageView.tintColor = .gray
        searchIconImageView.image = UIImage(systemName: AppIcons.search)

        // Search TextField
        searchTextField.textColor = .white
        searchTextField.tintColor = glowColor
        searchTextField.font = .systemFont(ofSize: 16)
        searchTextField.backgroundColor = .clear
        searchTextField.borderStyle = .none
        searchTextField.keyboardAppearance = .dark
        searchTextField.returnKeyType = .search
        searchTextField.clearButtonMode = .whileEditing
        searchTextField.delegate = self
        searchTextField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)

        placeholder = L10n.Search.Strings.placeholder
    }

    // MARK: - Glow Effect
    private func updateGlowEffect() {
        UIView.animate(withDuration: 0.3) {
            if self.isActive {
                // TextField Glow
                self.textFieldContainerView.layer.borderColor = self.glowColor.cgColor
                self.textFieldContainerView.layer.shadowColor = self.glowColor.cgColor
                self.textFieldContainerView.layer.shadowRadius = 8
                self.textFieldContainerView.layer.shadowOpacity = 0.5
                self.textFieldContainerView.layer.shadowOffset = .zero

                // Icon Glow
                self.searchIconImageView.tintColor = self.glowColor

            } else {
                // TextField Normal
                self.textFieldContainerView.layer.borderColor = self.normalBorderColor.cgColor
                self.textFieldContainerView.layer.shadowOpacity = 0

                // Icon Normal
                self.searchIconImageView.tintColor = .gray

            }
        }
    }

    // MARK: - Loading State
    private func updateLoadingState() {
        if isLoading {
            let spinner = UIActivityIndicatorView(style: .medium)
            spinner.color = .white
            spinner.startAnimating()
            searchTextField.rightView = spinner
            searchTextField.rightViewMode = .always
        } else {
            searchTextField.rightView = nil
            searchTextField.rightViewMode = .whileEditing
        }
    }

    // MARK: - Public Methods
    @discardableResult
    override func becomeFirstResponder() -> Bool {
        searchTextField.becomeFirstResponder()
    }

    @discardableResult
    override func resignFirstResponder() -> Bool {
        searchTextField.resignFirstResponder()
    }

    func clear() {
        searchTextField.text = ""
        isActive = false
    }

    // MARK: - Actions
    @objc private func textFieldDidChange(_ textField: UITextField) {
        let text = textField.text ?? ""
        isActive = !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        delegate?.searchBarDidChangeText(text)
    }
}

// MARK: - UITextFieldDelegate
extension SearchBarView: UITextFieldDelegate {

    func textFieldDidBeginEditing(_ textField: UITextField) {
        delegate?.searchBarDidBeginEditing()
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        delegate?.searchBarDidEndEditing()
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        resignFirstResponder()
        if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            delegate?.searchBarDidTapSearch(text)
        }
        return true
    }
}
