//
//  SearchViewModel.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation
import Combine

@MainActor
final class SearchViewModel {

    // MARK: - Published Properties
    @Published private(set) var results: [SearchSection] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?
    @Published private(set) var isTyping = false
    @Published private(set) var currentQuery = ""

    // MARK: - Private Properties
    private let repository: SearchRepositoryProtocol
    private let searchSubject = PassthroughSubject<String, Never>()
    private var searchTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Constants
    private enum Constants {
        static let debounceMilliseconds = 200
        static let minimumCharacters = 1
    }

    // MARK: - Init
    init(repository: SearchRepositoryProtocol) {
        self.repository = repository
        setupSearchPipeline()
    }

    // MARK: - Search Pipeline
    private func setupSearchPipeline() {
        searchSubject
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .removeDuplicates()
            .handleEvents(receiveOutput: { [weak self] query in
                self?.currentQuery = query
                self?.isTyping = !query.isEmpty

                if query.isEmpty {
                    self?.resetState()
                }
            })
            .filter { $0.count >= Constants.minimumCharacters }
            .debounce(for: .milliseconds(Constants.debounceMilliseconds), scheduler: DispatchQueue.main)
            .sink { [weak self] query in
                self?.performSearch(query: query)
            }
            .store(in: &cancellables)
    }

    // MARK: - Public Methods

    func onSearchTextChanged(_ text: String) {
        searchSubject.send(text)
    }

    func onSearchButtonTapped() {
        guard currentQuery.count >= Constants.minimumCharacters else { return }
        performSearch(query: currentQuery)
    }

    func clearAll() {
        searchSubject.send("")
    }

    // MARK: - Private Methods

    private func resetState() {
        cancelSearch()
        results = []
        errorMessage = nil
        isLoading = false
    }

    private func cancelSearch() {
        searchTask?.cancel()
        searchTask = nil
    }

    private func performSearch(query: String) {
        cancelSearch()

        searchTask = Task { [weak self] in
            guard let self else { return }

            isLoading = true
            errorMessage = nil

            do {
                let searchResults = try await repository.search(query: query)

                guard !Task.isCancelled else { return }

                results = searchResults.sections ?? []

            } catch is CancellationError {
                // Ignored - user cancelled
            } catch {
                guard !Task.isCancelled else { return }

                errorMessage = error.localizedDescription
                results = []
            }

            isLoading = false
        }
    }

    // MARK: - Deinit
    deinit {
        searchTask?.cancel()
    }
}
