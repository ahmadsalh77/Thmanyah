//
//  HomeViewModel.swift
//  Thmanyah
//
//  Created by ahmad saleh on 09/12/2025.
//

import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {

    // MARK: - Published Properties
    @Published private(set) var sections: [Section] = []
    @Published private(set) var isLoading = false
    @Published private(set) var isLoadingMore = false
    @Published private(set) var errorType: ErrorType?
    @Published private(set) var errorMessage: String?
    @Published private(set) var hasMorePages = true

    // MARK: - Private Properties
    private let repository: HomeRepositoryProtocol

    // MARK: - Computed
    var hasError: Bool { errorType != nil }

    // MARK: - Initialization
    init(repository: HomeRepositoryProtocol) {
        self.repository = repository
    }

    // MARK: - Public Methods
    func fetchSections() async {
        guard !isLoading else { return }

        isLoading = true
        clearError()

        do {
            let response = try await repository.fetchSections()
            sections = response.sections ?? []
            if sections.isEmpty {
                setError(.empty, message: String(localized: "No content available"))
            }
        } catch let error as URLError where error.code == .notConnectedToInternet {
            setError(.network, message: String(localized: "Please check your connection and try again."))
        } catch let networkError as NetworkError {
            setError(.general, message: networkError.localizedDescription)
        } catch {
            setError(.general, message: error.localizedDescription)
        }

        isLoading = false
    }

    func loadMore() async {
        guard !isLoading, !isLoadingMore, hasMorePages else { return }

        isLoadingMore = true

        do {
            let response = try await repository.fetchSections()
            let newSections = response.sections ?? []
            sections.append(contentsOf: newSections)
        } catch {
            // Silent fail for pagination
        }

        isLoadingMore = false
    }

    func refresh() async {
        hasMorePages = true
        clearError()

        do {
            let response = try await repository.fetchSections()
            sections = response.sections ?? []
        } catch let error as URLError where error.code == .notConnectedToInternet {
            setError(.network, message: String(localized: "Please check your connection."))
        } catch {
            setError(.general, message: error.localizedDescription)
        }
    }

    func retry() async {
        await fetchSections()
    }

    func clearError() {
        errorType = nil
        errorMessage = nil
    }

    // MARK: - Private Methods
    private func setError(_ type: ErrorType, message: String?) {
        errorType = type
        errorMessage = message
    }

}
