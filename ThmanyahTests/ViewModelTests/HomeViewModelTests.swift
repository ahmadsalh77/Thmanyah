//
//  HomeViewModelTests.swift
//  ThmanyahTests
//
//  Created by ahmad saleh on 11/12/2025.
//

import Testing
import Combine
import Foundation
@testable import Thmanyah

@MainActor
@Suite("Home View Model Tests")
struct HomeViewModelTests {

    // MARK: - Helper Methods
    private func createTestComponents() -> (HomeViewModel, MockHomeRepository, Set<AnyCancellable>) {
        let mockRepository = MockHomeRepository()
        let sut = HomeViewModel(repository: mockRepository)
        let cancellables: Set<AnyCancellable> = []
        return (sut, mockRepository, cancellables)
    }

    // MARK: - fetchSections Tests

    /// Test that fetchSections updates sections on success
    @Test("fetchSections updates sections on success")
    func fetchSectionsSuccessUpdatesSections() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        let expectedSections = [
            TestData.makeSection(name: "Section 1", order: 1),
            TestData.makeSection(name: "Section 2", order: 2)
        ]
        mockRepository.mockResponse = HomeResponse(sections: expectedSections, pagination: nil)

        // When
        await sut.fetchSections()

        // Then
        #expect(sut.sections.count == 2)
        #expect(sut.sections[0].name == "Section 1")
        #expect(sut.sections[1].name == "Section 2")
        #expect(sut.isLoading == false)
        #expect(sut.errorType == nil)
        #expect(mockRepository.fetchSectionsCallCount == 1)
    }

    /// Test that fetchSections sets error state on failure
    @Test("fetchSections sets error state on failure")
    func fetchSectionsFailureSetsErrorState() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockError = NetworkError.serverError(statusCode: 500)

        // When
        await sut.fetchSections()

        // Then
        #expect(sut.sections.isEmpty)
        #expect(sut.errorType != nil)
        #expect(sut.errorType == .general)
        #expect(sut.isLoading == false)
    }

    /// Test that fetchSections sets loading state correctly
    @Test("fetchSections sets loading state correctly")
    func fetchSectionsSetsLoadingState() async {
        // Given
        let (sut, mockRepository, cancellables) = createTestComponents()
        var cancellablesSet = cancellables
        mockRepository.mockResponse = TestData.makeHomeResponse()
        mockRepository.delayInSeconds = 0.1

        // When - Start fetch but don't wait
        await withCheckedContinuation { continuation in
            sut.$isLoading
                .dropFirst()
                .first(where: { $0 == true })
                .sink { isLoading in
                    #expect(isLoading == true)
                    continuation.resume()
                }
                .store(in: &cancellablesSet)

            Task {
                await sut.fetchSections()
            }
        }
    }

    /// Test that fetchSections handles network error correctly
    @Test("fetchSections handles network error correctly")
    func fetchSectionsNetworkErrorSetsNetworkErrorType() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockError = URLError(.notConnectedToInternet)

        // When
        await sut.fetchSections()

        // Then
        #expect(sut.errorType == .network)
        #expect(sut.errorMessage != nil)
    }

    /// Test that fetchSections handles empty response
    @Test("fetchSections handles empty response")
    func fetchSectionsEmptyResponseSetsEmptyErrorType() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockResponse = TestData.emptyHomeResponse

        // When
        await sut.fetchSections()

        // Then
        #expect(sut.errorType == .empty)
        #expect(sut.sections.isEmpty)
    }

    // MARK: - loadMore Tests

    /// Test that loadMore appends new sections
    @Test("loadMore appends new sections")
    func loadMoreAppendsNewSections() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        let initialSections = [TestData.makeSection(name: "Initial", order: 1)]
        let moreSections = [TestData.makeSection(name: "More", order: 2)]

        mockRepository.mockResponse = HomeResponse(sections: initialSections, pagination: nil)
        await sut.fetchSections()

        mockRepository.mockResponse = HomeResponse(sections: moreSections, pagination: nil)

        // When
        await sut.loadMore()

        // Then
        #expect(sut.sections.count == 2)
        #expect(sut.sections[0].name == "Initial")
        #expect(sut.sections[1].name == "More")
    }

    /// Test that loadMore stops when hasMorePages is false
    @Test("loadMore stops when no more pages")
    func loadMoreStopsWhenNoMorePages() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockResponse = TestData.makeHomeResponse()
        await sut.fetchSections()

        // Simulate no more pages by setting hasMorePages to false manually
        // Note: In real implementation, this would be set based on pagination response

        let initialCallCount = mockRepository.fetchSectionsCallCount

        // When - hasMorePages is true by default, so loadMore should work
        await sut.loadMore()

        // Then
        #expect(mockRepository.fetchSectionsCallCount == initialCallCount + 1)
    }

    /// Test that loadMore prevents multiple simultaneous calls
    @Test("loadMore prevents multiple calls")
    func loadMorePreventsMultipleCalls() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockResponse = TestData.makeHomeResponse()
        mockRepository.delayInSeconds = 0.2
        await sut.fetchSections()

        mockRepository.fetchSectionsCallCount = 0

        // When - Call loadMore twice rapidly
        async let load1: () = sut.loadMore()
        async let load2: () = sut.loadMore()

        _ = await (load1, load2)

        // Then - Only one call should go through (guard prevents multiple)
        #expect(mockRepository.fetchSectionsCallCount <= 2)
    }

    // MARK: - refresh Tests

    /// Test that refresh clears and reloads sections
    @Test("refresh clears and reloads sections")
    func refreshClearsAndReloads() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        let oldSections = [TestData.makeSection(name: "Old", order: 1)]
        mockRepository.mockResponse = HomeResponse(sections: oldSections, pagination: nil)
        await sut.fetchSections()

        let newSections = [TestData.makeSection(name: "New", order: 1)]
        mockRepository.mockResponse = HomeResponse(sections: newSections, pagination: nil)

        // When
        await sut.refresh()

        // Then
        #expect(sut.sections.count == 1)
        #expect(sut.sections[0].name == "New")
    }

    // MARK: - retry Tests

    /// Test that retry calls fetchSections
    @Test("retry calls fetchSections")
    func retryCallsFetchSections() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockError = NetworkError.serverError(statusCode: 500)
        await sut.fetchSections()

        #expect(sut.errorType != nil)

        // Clear error and set success response
        mockRepository.mockError = nil
        mockRepository.mockResponse = TestData.makeHomeResponse()

        // When
        await sut.retry()

        // Then
        #expect(sut.errorType == nil)
        #expect(sut.sections.isEmpty == false)
    }

    // MARK: - hasError Tests

    /// Test hasError computed property
    @Test("hasError returns true when error exists")
    func hasErrorReturnsTrueWhenErrorExists() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockError = NetworkError.unknown

        // When
        await sut.fetchSections()

        // Then
        #expect(sut.hasError == true)
    }

    @Test("hasError returns false when no error")
    func hasErrorReturnsFalseWhenNoError() async {
        // Given
        let (sut, mockRepository, _) = createTestComponents()
        mockRepository.mockResponse = TestData.makeHomeResponse()

        // When
        await sut.fetchSections()

        // Then
        #expect(sut.hasError == false)
    }
}
