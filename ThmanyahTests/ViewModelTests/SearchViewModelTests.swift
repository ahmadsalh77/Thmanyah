//
//  SearchViewModelTests.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import Testing
import Combine
import Foundation
@testable import Thmanyah

@MainActor
@Suite("Search View Model Tests")
struct SearchViewModelTests {

    // MARK: - Helper Methods
    private func createTestComponents() -> (SearchViewModel, MockSearchRepository, Set<AnyCancellable>) {
        let mockRepository = MockSearchRepository()
        let sut = SearchViewModel(repository: mockRepository)
        let cancellables: Set<AnyCancellable> = []
        return (sut, mockRepository, cancellables)
    }

    // MARK: - Search Tests

    /// Test that search with query returns results
    @Test("search with query returns results")
    func searchWithQueryReturnsResults() async throws {
        // Given
        let (sut, mockRepository, cancellables) = createTestComponents()
        var cancellablesSet = cancellables
        let expectedSections = [TestData.makeSearchSection(name: "Results")]
        mockRepository.mockResponse = SearchResponse(sections: expectedSections)

        // When/Then
        await withCheckedContinuation { continuation in
            sut.$results
                .dropFirst()
                .first(where: { !$0.isEmpty })
                .sink { results in
                    #expect(results.count == 1)
                    #expect(results[0].name == "Results")
                    continuation.resume()
                }
                .store(in: &cancellablesSet)

            sut.onSearchTextChanged("test")
        }

        #expect(mockRepository.lastSearchQuery == "test")
    }

    /// Test that empty query clears results
    @Test("empty query clears results")
    func emptyQueryClearsResults() async throws {
        // Given
        let (sut, mockRepository, cancellables) = createTestComponents()
        var cancellablesSet = cancellables
        mockRepository.mockResponse = TestData.makeSearchResponse()

        // First populate results
        await withCheckedContinuation { continuation in
            sut.$results
                .dropFirst()
                .first(where: { !$0.isEmpty })
                .sink { _ in
                    continuation.resume()
                }
                .store(in: &cancellablesSet)

            sut.onSearchTextChanged("test")
        }

        // When - Clear with empty query
        await withCheckedContinuation { continuation in
            sut.$results
                .dropFirst()
                .first(where: { $0.isEmpty })
                .sink { results in
                    #expect(results.isEmpty)
                    continuation.resume()
                }
                .store(in: &cancellablesSet)

            sut.onSearchTextChanged("")
        }
    }

    /// Test that search debounces for 200ms
    @Test("search debounces for 200ms")
    func searchDebounces200ms() async throws {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockResponse = TestData.makeSearchResponse()

        // When - Rapid typing
        sut.onSearchTextChanged("t")
        sut.onSearchTextChanged("te")
        sut.onSearchTextChanged("tes")
        sut.onSearchTextChanged("test")

        // Wait for debounce (200ms) + processing time
        try await Task.sleep(nanoseconds: 400_000_000)

        // Then - Should only make one request with final query
        #expect(mockRepository.searchCallCount == 1)
        #expect(mockRepository.lastSearchQuery == "test")
    }

    /// Test that search cancels previous request
    @Test("search cancels previous request")
    func searchCancelsPreviousRequest() async throws {
        // Given
        let (sut, mockRepository, cancellables) = createTestComponents()
        var cancellablesSet = cancellables
        mockRepository.mockResponse = TestData.makeSearchResponse()
        mockRepository.delayInSeconds = 0.3

        // When - Start search then change query
        await withCheckedContinuation { continuation in
            sut.$results
                .dropFirst()
                .first(where: { !$0.isEmpty })
                .sink { _ in
                    continuation.resume()
                }
                .store(in: &cancellablesSet)

            sut.onSearchTextChanged("first")

            Task {
                // Wait past debounce but before request completes
                try? await Task.sleep(nanoseconds: 250_000_000)
                sut.onSearchTextChanged("second")
            }
        }

        // Then
        #expect(mockRepository.lastSearchQuery == "second")
    }

    /// Test that search failure sets error state
    @Test("search failure sets error state")
    func searchFailureSetsErrorState() async throws {
        // Given
        let (sut, mockRepository, cancellables) = createTestComponents()
        var cancellablesSet = cancellables
        mockRepository.mockError = NetworkError.serverError(statusCode: 500)

        // When/Then
        await withCheckedContinuation { continuation in
            sut.$errorMessage
                .dropFirst()
                .first(where: { $0 != nil })
                .sink { errorMessage in
                    #expect(errorMessage != nil)
                    continuation.resume()
                }
                .store(in: &cancellablesSet)

            sut.onSearchTextChanged("test")
        }

        #expect(sut.results.isEmpty)
    }

    /// Test that onSearchButtonTapped triggers search
    @Test("onSearchButtonTapped triggers search")
    func onSearchButtonTappedTriggersSearch() async throws {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockResponse = TestData.makeSearchResponse()

        // Set current query first
        sut.onSearchTextChanged("manual")

        // Wait for currentQuery to be set
        try await Task.sleep(nanoseconds: 100_000_000)

        // Reset call count after initial debounced search
        try await Task.sleep(nanoseconds: 300_000_000)
        let initialCallCount = mockRepository.searchCallCount

        // When
        sut.onSearchButtonTapped()

        // Wait for search to complete
        try await Task.sleep(nanoseconds: 200_000_000)

        // Then
        #expect(mockRepository.searchCallCount > initialCallCount)
    }

    // MARK: - Loading State Tests

    /// Test that loading state is set during search
    @Test("search sets loading state")
    func searchSetsLoadingState() async throws {
        // Given
        let (sut, mockRepository, cancellables) = createTestComponents()
        var cancellablesSet = cancellables
        mockRepository.mockResponse = TestData.makeSearchResponse()
        mockRepository.delayInSeconds = 0.2

        // When/Then
        await withCheckedContinuation { continuation in
            sut.$isLoading
                .dropFirst()
                .first(where: { $0 == true })
                .sink { isLoading in
                    #expect(isLoading == true)
                    continuation.resume()
                }
                .store(in: &cancellablesSet)

            sut.onSearchTextChanged("test")
        }
    }

    // MARK: - isTyping State Tests

    /// Test that isTyping is set when query is not empty
    @Test("isTyping is set when query is not empty")
    func isTypingSetWhenQueryNotEmpty() async throws {
        // Given
        let (sut, _, cancellables) = createTestComponents()
        var cancellablesSet = cancellables

        // When/Then
        await withCheckedContinuation { continuation in
            sut.$isTyping
                .dropFirst()
                .first(where: { $0 == true })
                .sink { isTyping in
                    #expect(isTyping == true)
                    continuation.resume()
                }
                .store(in: &cancellablesSet)

            sut.onSearchTextChanged("test")
        }
    }

    // MARK: - clearAll Tests

    /// Test that clearAll resets state
    @Test("clearAll resets state")
    func clearAllResetsState() async throws {
        // Given
        let (sut, mockRepository, cancellables) = createTestComponents()
        var cancellablesSet = cancellables
        mockRepository.mockResponse = TestData.makeSearchResponse()
        sut.onSearchTextChanged("test")

        try await Task.sleep(nanoseconds: 400_000_000)

        // When/Then
        await withCheckedContinuation { continuation in
            sut.$results
                .dropFirst()
                .first(where: { $0.isEmpty })
                .sink { _ in
                    continuation.resume()
                }
                .store(in: &cancellablesSet)

            sut.clearAll()
        }
    }
}
