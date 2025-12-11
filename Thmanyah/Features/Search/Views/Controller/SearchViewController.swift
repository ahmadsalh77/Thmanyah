//
//  SearchViewController.swift
//  Thmanyah
//
//  Created by ahmad saleh on 11/12/2025.
//

import UIKit
import Combine

class SearchViewController: UIViewController {

    @IBOutlet weak var searchBarView: SearchBarView! {
        didSet{
            searchBarView.delegate = self
        }
    }

    @IBOutlet weak var tableView: UITableView!{
        didSet{
            tableView.registerCell(type: SearchResultCell.self)
            tableView.backgroundColor = .clear
            tableView.separatorStyle = .none
            tableView.keyboardDismissMode = .onDrag
            tableView.delegate = self
            tableView.dataSource = self

        }
    }

    // MARK: - Properties
    private let viewModel = DependencyContainer.shared.makeSearchViewModel()
    private var cancellables = Set<AnyCancellable>()
    private var animatedIndexPaths = Set<IndexPath>()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupBindings()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        searchBarView.becomeFirstResponder()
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
                self?.searchBarView.isLoading = isLoading
            }
            .store(in: &cancellables)

        // Typing State (Glow Effect)
        viewModel.$isTyping
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isTyping in
                self?.searchBarView.isActive = isTyping
            }
            .store(in: &cancellables)
    }

    // MARK: - Actions
    @IBAction func closeButton(_ sender: Any) {
        dismiss(animated: true)
    }
}

// MARK: - SearchBarViewDelegate
extension SearchViewController: SearchBarViewDelegate {

    func searchBarDidChangeText(_ text: String) {
        viewModel.onSearchTextChanged(text)
    }

    func searchBarDidTapSearch(_ text: String) {
        viewModel.onSearchButtonTapped()
    }
}

// MARK: - UITableViewDataSource
extension SearchViewController: UITableViewDataSource {

    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.results.count
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.results[section].content?.count ?? 0
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(ofType: SearchResultCell.self, for: indexPath) , let content = viewModel.results[indexPath.section].content?[indexPath.row] else {
            return UITableViewCell()
        }
        cell.configure(with: content)
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard let sectionName = viewModel.results[section].name else { return nil }

        let headerView = UIView()
        headerView.backgroundColor = .black

        let label = AppLabel()
        label.text = sectionName
        label.font = UIFont(name: IBMPlexWeight.bold.fontName, size: 18)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false

        headerView.addSubview(label)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -16),
            label.centerYAnchor.constraint(equalTo: headerView.centerYAnchor)
        ])

        return headerView
    }
}

// MARK: - UITableViewDelegate
extension SearchViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return viewModel.results[section].name != nil ? 44 : 0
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
    }
}
