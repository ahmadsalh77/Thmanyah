# Thmanyah Podcasts - Technical Design Document

## 📋 Table of Contents
1. [Overview](#1-overview)
2. [Requirements](#2-requirements)
3. [Architecture](#3-architecture)
4. [Design Decisions](#4-design-decisions)
5. [Implementation Details](#5-implementation-details)
6. [Trade-offs](#6-trade-offs)
7. [Testing Strategy](#7-testing-strategy)
8. [Future Improvements](#8-future-improvements)

---

## 1. Overview

### 1.1 Project Summary

| Field | Value |
|-------|-------|
| **App Name** | Thmanyah Podcasts |
| **Platform** | iOS 16+ |
| **Language** | Swift 5.9 |
| **UI Frameworks** | SwiftUI + UIKit |
| **Architecture** | MVVM + Repository Pattern |
| **Developer** | Ahmad Saleh |

### 1.2 Description

A podcast discovery application featuring a dynamic home screen with multiple section types and a search functionality with debounced queries. The app demonstrates proficiency in both SwiftUI and UIKit, modern concurrency patterns, and clean architecture principles.

---

## 2. Requirements

### 2.1 Functional Requirements

| # | Requirement | Status |
|---|-------------|--------|
| 1 | Home screen with dynamic sections | ✅ |
| 2 | Multiple section types (square, grid, big_square, queue) | ✅ |
| 3 | Infinite scroll pagination | ✅ |
| 4 | Pull to refresh | ✅ |
| 5 | Search with 200ms debounce | ✅ |
| 6 | Cancel previous search requests | ✅ |

### 2.2 Technical Requirements

| # | Requirement | Status |
|---|-------------|--------|
| 1 | SwiftUI for Home Screen | ✅ |
| 2 | UIKit for Search Screen | ✅ |
| 3 | MVVM Architecture | ✅ |
| 4 | Async/Await | ✅ |
| 5 | Unit Tests | ✅ |

### 2.3 Bonus Features Implemented

| # | Feature | Status |
|---|---------|--------|
| 1 | Skeleton loading animation | ✅ |
| 2 | Image caching | ✅ |
| 3 | Error retry mechanism | ✅ |
| 4 | Jailbreak detection | ✅ |
| 5 | Custom fonts (IBM Plex Arabic) | ✅ |
| 6 | Localization ready | ✅ |
| 7 | Cell animations | ✅ |
| 8 | Glow effects on search | ✅ |

---

## 3. Architecture

### 3.1 High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                         VIEW LAYER                           │
│         SwiftUI (HomeView) + UIKit (SearchViewController)    │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      VIEWMODEL LAYER                         │
│              HomeViewModel + SearchViewModel                 │
│              @MainActor + @Published                         │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                     REPOSITORY LAYER                         │
│            HomeRepository + SearchRepository                 │
│                  Protocol-based for DI                       │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      NETWORK LAYER                           │
│                      NetworkClient                           │
│                 Async/Await + Endpoint Protocol              │
└─────────────────────────────────────────────────────────────┘
```

### 3.2 Project Structure

```
Thmanyah/
├── App/
│   ├── ThmanyahApp.swift
│   └── DependencyContainer.swift
├── Core/
│   ├── Network/
│   │   ├── NetworkClient.swift
│   │   ├── NetworkError.swift
│   │   ├── Endpoint.swift
│   │   └── ThmanyahAPI.swift
│   ├── Security/
│   │   └── SecurityManager.swift
│   ├── Components/
│   │   ├── CachedAsyncImage.swift
│   │   ├── ImageCache.swift
│   │   ├── SkeletonView.swift
│   │   └── UIKit/
│   │       └── AppLabel.swift
│   └── Extensions/
│       ├── Font+Extensions.swift
│       ├── Date+Extensions.swift
│       └── UITableView+Extensions.swift
├── Features/
│   ├── Home/
│   │   ├── Models/
│   │   ├── Repository/
│   │   ├── ViewModel/
│   │   └── Views/
│   └── Search/
│       ├── Models/
│       ├── Repository/
│       ├── ViewModel/
│       └── Views/
└── Resources/
    ├── Assets.xcassets
    ├── Fonts/
    └── Localizable.xcstrings
```

### 3.3 Data Flow

```
User Action → View → ViewModel → Repository → NetworkClient → API
                ↑                                              │
                └──────────── Response ────────────────────────┘
```

---

## 4. Design Decisions

### 4.1 Architecture: MVVM + Repository

**Decision:** Use MVVM with Repository pattern

**Rationale:**
- **Separation of Concerns:** Clear boundaries between UI, business logic, and data
- **Testability:** ViewModels and Repositories can be tested independently
- **Scalability:** Easy to add new features without modifying existing code
- **Protocol-based DI:** Enables mock injection for testing

### 4.2 UI Framework: SwiftUI + UIKit Hybrid

**Decision:** SwiftUI for Home, UIKit for Search

**Rationale:**
- **Assessment Requirement:** Demonstrates proficiency in both frameworks
- **SwiftUI Strengths:** Declarative UI, rapid development for complex layouts
- **UIKit Strengths:** Fine-grained control for search bar animations and keyboard handling
- **Bridge:** UIViewControllerRepresentable for seamless integration

### 4.3 Networking: Async/Await

**Decision:** Use Swift Concurrency instead of Combine/Callbacks

**Rationale:**
- **Readability:** Linear code flow, easier to understand
- **Error Handling:** Native try/catch pattern
- **Modern:** Apple's recommended approach for new projects
- **Task Cancellation:** Built-in support for cancelling network requests

### 4.4 Search Debounce: Combine

**Decision:** Use Combine for search debounce pipeline

**Rationale:**
- **Built-in Operators:** `debounce`, `removeDuplicates`, `filter`
- **Reactive Pattern:** Natural fit for text field changes
- **200ms Debounce:** Prevents excessive API calls

```swift
searchSubject
    .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
    .removeDuplicates()
    .filter { $0.count >= 1 }
    .debounce(for: .milliseconds(200), scheduler: DispatchQueue.main)
    .sink { [weak self] query in
        self?.performSearch(query: query)
    }
```

### 4.5 State Management: @Published + @MainActor

**Decision:** Use @Published properties with @MainActor isolation

**Rationale:**
- **Thread Safety:** All UI updates guaranteed on main thread
- **Automatic Updates:** SwiftUI observes @Published changes
- **No Manual Dispatch:** No need for DispatchQueue.main.async

### 4.6 Image Caching: Custom NSCache Implementation

**Decision:** Build custom image cache instead of using SDWebImage/Kingfisher

**Rationale:**
- **No Dependencies:** Assessment requirement to minimize external libraries
- **Learning Opportunity:** Demonstrates understanding of caching mechanisms
- **Lightweight:** Simple NSCache wrapper sufficient for this scope

### 4.7 Dependency Injection: Container Pattern

**Decision:** Centralized DependencyContainer

**Rationale:**
- **Single Source:** All dependencies created in one place
- **Easy Testing:** Can swap implementations for mocks
- **Lazy Initialization:** Dependencies created only when needed

```swift
@MainActor
final class DependencyContainer {
    static let shared = DependencyContainer()
    
    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(repository: homeRepository)
    }
}
```

---

## 5. Implementation Details

### 5.1 Home Screen Sections

| Section Type | Layout | Content Types |
|--------------|--------|---------------|
| `square` | Horizontal scroll, square cards | Podcast, AudioArticle |
| `2_lines_grid` | 2-row horizontal grid | Episode, AudioBook |
| `big_square` | Large horizontal cards with gradient | Any |
| `queue` | Vertical list | Podcast |

### 5.2 Pagination Implementation

```swift
// Trigger: Last section appears on screen
.onAppear {
    if section.id == viewModel.sections.last?.id {
        Task { await viewModel.loadMore() }
    }
}

// ViewModel: Prevent duplicate calls
func loadMore() async {
    guard !isLoading, !isLoadingMore, hasMorePages else { return }
    isLoadingMore = true
    // ... fetch next page
}
```

### 5.3 Search Debounce Flow

```
User types "Pod"
    → searchSubject.send("Pod")
    → trim → "Pod"
    → removeDuplicates → passes
    → filter (count >= 1) → passes
    → debounce 200ms...
    → performSearch("Pod") ✅
```

### 5.4 Error Handling Strategy

| Error Type | User Feedback | Recovery |
|------------|---------------|----------|
| No Internet | ErrorRetryView with retry button | Retry action |
| Server Error | ErrorRetryView with message | Retry action |
| Empty Data | Empty state message | Pull to refresh |
| Pagination Error | Silent fail | Auto-retry on scroll |

---

## 6. Trade-offs

### 6.1 SwiftUI vs UIKit for Search

| Approach | Pros | Cons |
|----------|------|------|
| **UIKit (Chosen)** | Fine control, keyboard handling, assessment requirement | More code, bridging needed |
| SwiftUI | Less code, declarative | Limited control over animations |

### 6.2 Custom Cache vs Third-party Library

| Approach | Pros | Cons |
|----------|------|------|
| **Custom (Chosen)** | No dependencies, lightweight | Limited features |
| SDWebImage/Kingfisher | Feature-rich, battle-tested | External dependency |

### 6.3 Combine vs AsyncStream for Search

| Approach | Pros | Cons |
|----------|------|------|
| **Combine (Chosen)** | Built-in debounce, operators | Mixing paradigms |
| AsyncStream | Pure async/await | Manual debounce implementation |

---

## 7. Testing Strategy

### 7.1 Test Coverage

| Layer | Test Type | Coverage |
|-------|-----------|----------|
| ViewModel | Unit Tests | ✅ |
| Repository | Unit Tests | ✅ |
| NetworkClient | Unit Tests | ✅ |
| UI Flows | UI Tests | ✅ |

### 7.2 Mocking Strategy

```swift
// Protocol-based mocking
protocol HomeRepositoryProtocol {
    func fetchSections(page: Int) async throws -> HomeResponse
}

// Mock implementation
class MockHomeRepository: HomeRepositoryProtocol {
    var mockResponse: HomeResponse?
    var mockError: Error?
    
    func fetchSections(page: Int) async throws -> HomeResponse {
        if let error = mockError { throw error }
        return mockResponse!
    }
}
```

### 7.3 Test Naming Convention

```
test_[method]_[scenario]_[expectedResult]

Examples:
- test_fetchSections_success_updatesSections
- test_loadMore_noMorePages_doesNotFetch
- test_search_emptyQuery_clearsResults
```

---

## 8. Future Improvements

### 8.1 Short-term Enhancements

| # | Enhancement | Benefit |
|---|-------------|---------|
| 1 | Offline support with CoreData/SwiftData | Better UX without internet |
| 2 | Deep linking | Direct navigation to content |
| 3 | Audio player integration | Core feature for podcast app |

### 8.2 Long-term Improvements

| # | Improvement | Benefit |
|---|-------------|---------|
| 1 | Coordinator pattern for navigation | Better separation, testable navigation |
| 2 | Modular architecture (SPM modules) | Build time, team scalability |
| 3 | Analytics integration | User behavior insights |
| 4 | A/B testing framework | Feature experimentation |

### 8.3 Performance Optimizations

| # | Optimization | Impact |
|---|--------------|--------|
| 1 | Image prefetching | Faster scrolling |
| 2 | Response caching | Reduced API calls |
| 3 | Lazy loading for heavy views | Memory efficiency |

---

## 📝 Notes

- **No External Dependencies:** Built entirely with Apple frameworks
- **iOS 16+ Target:** Leverages modern APIs like `containerRelativeFrame`
- **Localization Ready:** All strings use `String(localized:)` or `L10n`
- **Dark Mode:** Fully supported with black backgrounds

---

**Document Version:** 1.0  
**Last Updated:** December 11, 2025  
**Author:** Ahmad Saleh
