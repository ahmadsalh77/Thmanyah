//
//  SearchViewController.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import UIKit
import Combine

final class SearchViewController: UIViewController {

    // MARK: - UI Elements
    private lazy var searchContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private lazy var textFieldContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor.white.withAlphaComponent(0.05)
        view.layer.cornerRadius = 12
        view.layer.borderWidth = 1.5
        view.layer.borderColor = normalBorderColor.cgColor
        return view
    }()

    private lazy var searchIconImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(systemName: "magnifyingglass")
        imageView.tintColor = .gray
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()

    private lazy var searchTextField: UITextField = {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = "Search podcasts..."
        textField.textColor = .white
        textField.font = .systemFont(ofSize: 16)
        textField.backgroundColor = .clear
        textField.borderStyle = .none
        textField.clearButtonMode = .whileEditing
        textField.returnKeyType = .search
        textField.autocorrectionType = .no
        textField.attributedPlaceholder = NSAttributedString(
            string: "Search podcasts...",
            attributes: [.foregroundColor: UIColor.gray]
        )
        textField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        textField.delegate = self
        return textField
    }()

    private lazy var searchButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Search", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.setTitleColor(.gray, for: .disabled)
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .semibold)
        button.backgroundColor = UIColor.white.withAlphaComponent(0.1)
        button.layer.cornerRadius = 12
        button.isEnabled = false
        button.addTarget(self, action: #selector(searchButtonTapped), for: .touchUpInside)
        return button
    }()

    private lazy var closeButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setImage(UIImage(systemName: "xmark"), for: .normal)
        button.tintColor = .gray
        button.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        return button
    }()

    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.keyboardDismissMode = .onDrag
        tableView.delegate = self
        tableView.dataSource = self
        return tableView
    }()

    private lazy var emptyStateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "No results found"
        label.textColor = .gray
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textAlignment = .center
        label.isHidden = true
        return label
    }()

    private lazy var loadingIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.color = .white
        indicator.hidesWhenStopped = true
        return indicator
    }()

    // MARK: - Properties
    private let viewModel = DependencyContainer.shared.makeSearchViewModel()
    private var cancellables = Set<AnyCancellable>()
    private var animatedIndexPaths = Set<IndexPath>()

    // MARK: - Glow Colors
    private let glowColor = UIColor(red: 0.0, green: 0.8, blue: 0.4, alpha: 1.0) // Green
    private let normalBorderColor = UIColor.white.withAlphaComponent(0.1)

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupBindings()
        registerCells()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        searchTextField.becomeFirstResponder()
    }

    // MARK: - Setup UI
    private func setupUI() {
        view.backgroundColor = .black

        view.addSubview(searchContainerView)
        searchContainerView.addSubview(textFieldContainerView)
        textFieldContainerView.addSubview(searchIconImageView)
        textFieldContainerView.addSubview(searchTextField)
        searchContainerView.addSubview(searchButton)
        searchContainerView.addSubview(closeButton)

        view.addSubview(tableView)
        view.addSubview(emptyStateLabel)
        view.addSubview(loadingIndicator)
    }

    // MARK: - Setup Constraints
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Search Container
            searchContainerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            searchContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            searchContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            searchContainerView.heightAnchor.constraint(equalToConstant: 50),

            // Close Button
            closeButton.trailingAnchor.constraint(equalTo: searchContainerView.trailingAnchor),
            closeButton.topAnchor.constraint(equalTo: searchContainerView.topAnchor),
            closeButton.bottomAnchor.constraint(equalTo: searchContainerView.bottomAnchor),
            closeButton.widthAnchor.constraint(equalToConstant: 44),

            // Search Button
            searchButton.trailingAnchor.constraint(equalTo: closeButton.leadingAnchor, constant: -8),
            searchButton.topAnchor.constraint(equalTo: searchContainerView.topAnchor),
            searchButton.bottomAnchor.constraint(equalTo: searchContainerView.bottomAnchor),
            searchButton.widthAnchor.constraint(equalToConstant: 70),

            // TextField Container
            textFieldContainerView.leadingAnchor.constraint(equalTo: searchContainerView.leadingAnchor),
            textFieldContainerView.trailingAnchor.constraint(equalTo: searchButton.leadingAnchor, constant: -8),
            textFieldContainerView.topAnchor.constraint(equalTo: searchContainerView.topAnchor),
            textFieldContainerView.bottomAnchor.constraint(equalTo: searchContainerView.bottomAnchor),

            // Search Icon
            searchIconImageView.leadingAnchor.constraint(equalTo: textFieldContainerView.leadingAnchor, constant: 12),
            searchIconImageView.centerYAnchor.constraint(equalTo: textFieldContainerView.centerYAnchor),
            searchIconImageView.widthAnchor.constraint(equalToConstant: 20),
            searchIconImageView.heightAnchor.constraint(equalToConstant: 20),

            // Search TextField
            searchTextField.leadingAnchor.constraint(equalTo: searchIconImageView.trailingAnchor, constant: 8),
            searchTextField.trailingAnchor.constraint(equalTo: textFieldContainerView.trailingAnchor, constant: -12),
            searchTextField.topAnchor.constraint(equalTo: textFieldContainerView.topAnchor),
            searchTextField.bottomAnchor.constraint(equalTo: textFieldContainerView.bottomAnchor),

            // TableView
            tableView.topAnchor.constraint(equalTo: searchContainerView.bottomAnchor, constant: 16),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            // Empty State
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            // Loading Indicator
            loadingIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    // MARK: - Register Cells
    private func registerCells() {
        tableView.register(
            SearchResultCell.nib,
            forCellReuseIdentifier: SearchResultCell.identifier
        )
    }

    // MARK: - Setup Bindings
    private func setupBindings() {
        // Results
        viewModel.$results
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.animatedIndexPaths.removeAll()
                self?.tableView.reloadData()
            }
            .store(in: &cancellables)

        // Loading
        viewModel.$isLoading
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isLoading in
                self?.updateLoadingState(isLoading)
            }
            .store(in: &cancellables)

        // Empty State
        viewModel.$isEmpty
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isEmpty in
                self?.emptyStateLabel.isHidden = !isEmpty
            }
            .store(in: &cancellables)

        // Typing State (Glow Effect)
        viewModel.$isTyping
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isTyping in
                self?.updateGlowEffect(isTyping)
            }
            .store(in: &cancellables)
    }

    // MARK: - Glow Effect
    private func updateGlowEffect(_ isTyping: Bool) {
        UIView.animate(withDuration: 0.3) {
            if isTyping {
                // TextField Glow
                self.textFieldContainerView.layer.borderColor = self.glowColor.cgColor
                self.textFieldContainerView.layer.shadowColor = self.glowColor.cgColor
                self.textFieldContainerView.layer.shadowRadius = 8
                self.textFieldContainerView.layer.shadowOpacity = 0.5
                self.textFieldContainerView.layer.shadowOffset = .zero

                // Button Glow
                self.searchButton.backgroundColor = self.glowColor
                self.searchButton.layer.shadowColor = self.glowColor.cgColor
                self.searchButton.layer.shadowRadius = 8
                self.searchButton.layer.shadowOpacity = 0.5
                self.searchButton.layer.shadowOffset = .zero
                self.searchButton.isEnabled = true
            } else {
                // TextField Normal
                self.textFieldContainerView.layer.borderColor = self.normalBorderColor.cgColor
                self.textFieldContainerView.layer.shadowOpacity = 0

                // Button Normal
                self.searchButton.backgroundColor = UIColor.white.withAlphaComponent(0.1)
                self.searchButton.layer.shadowOpacity = 0
                self.searchButton.isEnabled = false
            }
        }
    }

    // MARK: - Loading State
    private func updateLoadingState(_ isLoading: Bool) {
        if isLoading {
            // Show spinner in textfield
            let spinner = UIActivityIndicatorView(style: .medium)
            spinner.color = .gray
            spinner.startAnimating()
            searchTextField.rightView = spinner
            searchTextField.rightViewMode = .always

            // Disable search button
            searchButton.isEnabled = false
        } else {
            // Hide spinner
            searchTextField.rightView = nil
            searchTextField.rightViewMode = .whileEditing

            // Enable search button if has text
            searchButton.isEnabled = !(searchTextField.text?.isEmpty ?? true)
        }
    }

    // MARK: - Actions
    @objc private func textFieldDidChange(_ sender: UITextField) {
        viewModel.onSearchTextChanged(sender.text ?? "")
    }

    @objc private func searchButtonTapped(_ sender: UIButton) {
        searchTextField.resignFirstResponder()
        viewModel.onSearchButtonTapped(searchTextField.text ?? "")
    }

    @objc private func closeButtonTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
}

// MARK: - UITableViewDataSource
extension SearchViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.results.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: SearchResultCell.identifier,
            for: indexPath
        ) as? SearchResultCell else {
            return UITableViewCell()
        }

        cell.configure(with: viewModel.results[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate
extension SearchViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }

    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        // Animate only once per cell
        guard !animatedIndexPaths.contains(indexPath) else { return }
        animatedIndexPaths.insert(indexPath)

        // Initial state
        cell.alpha = 0
        cell.transform = CGAffineTransform(translationX: 0, y: 30)

        // Animate
        UIView.animate(
            withDuration: 0.4,
            delay: 0.05 * Double(indexPath.row % 10),
            usingSpringWithDamping: 0.8,
            initialSpringVelocity: 0.5,
            options: .curveEaseOut
        ) {
            cell.alpha = 1
            cell.transform = .identity
        }
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        // Tap animation
        guard let cell = tableView.cellForRow(at: indexPath) else { return }

        UIView.animate(withDuration: 0.1, animations: {
            cell.transform = CGAffineTransform(scaleX: 0.97, y: 0.97)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                cell.transform = .identity
            }
        }

        // TODO: Navigate to detail
    }
}

// MARK: - UITextFieldDelegate
extension SearchViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        viewModel.onSearchButtonTapped(textField.text ?? "")
        return true
    }
}
