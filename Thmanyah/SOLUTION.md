# Solution Document - Thmanyah Podcasts

## 1. Solution Approach

### Architecture

I adopted **MVVM + Repository Pattern** to achieve clear separation between application layers:

```
View → ViewModel → Repository → NetworkClient → API
```

### Technologies Used

| Component | Technology | Reason |
|-----------|------------|--------|
| Home Screen | SwiftUI | Faster development, Declarative UI |
| Search Screen | UIKit + Storyboard | Demonstrates proficiency in both frameworks |
| Networking | Async/Await | Cleaner code, better error handling |
| Search | Combine (Debounce) | 200ms delay to reduce API calls |
| State | @Published + @MainActor | Automatic and thread-safe UI updates |

### How It Works

**Home Screen:**
- Fetches sections from API on app launch
- Displays each section based on its type (square, grid, big_square, queue)
- Automatically loads more content when reaching the end of the list
- Supports pull-to-refresh

**Search Screen:**
- 200ms debounce before sending search request
- Cancels previous requests when new text is entered
- Displays results with smooth animations

---

## 2. Challenges Faced

### Challenge 1: Multiple Content Types

**Problem:** The API returns different content types (Podcast, Episode, AudioBook, AudioArticle) in the same response.

**Solution:** Used `enum` with `associated values`:

```swift
enum SectionContent {
    case podcast(Podcast)
    case episode(Episode)
    case audioBook(AudioBook)
    case audioArticle(AudioArticle)
}
```

### Challenge 2: Duplicate IDs from API

**Problem:** Some items had the same ID, causing issues with SwiftUI's ForEach.

**Solution:** Used `enumerated()` with `id: \.offset`:

```swift
ForEach(Array(content.enumerated()), id: \.offset) { _, item in
    // ...
}
```

### Challenge 3: Integrating SwiftUI with UIKit

**Problem:** Opening a UIKit screen from SwiftUI while maintaining design consistency.

**Solution:** Used `UIViewControllerRepresentable`:

```swift
struct SearchViewRepresentable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> SearchViewController {
        // Load from Storyboard
    }
}
```

### Challenge 4: Managing Search States

**Problem:** Handling rapid typing and request cancellation.

**Solution:** Used Combine pipeline with Task cancellation:

```swift
searchSubject
    .debounce(for: .milliseconds(200), scheduler: DispatchQueue.main)
    .sink { [weak self] query in
        self?.cancelSearch()  // Cancel previous request
        self?.performSearch(query: query)
    }
```

---

## 3. Ideas for Improvement

### Short-term Enhancements

| # | Enhancement | Benefit |
|---|-------------|---------|
| 1 | Offline support (CoreData/SwiftData) | Better user experience |
| 2 | Deep Linking | Direct access to content |
| 3 | Audio Player | Core feature for a podcast app |

### Long-term Improvements

| # | Improvement | Benefit |
|---|-------------|---------|
| 1 | Coordinator Pattern for navigation | Better separation, easier testing |
| 2 | Modular architecture (SPM Modules) | Faster build time, team scalability |
| 3 | Analytics Integration | Understand user behavior |

### Performance Optimizations

| # | Optimization | Impact |
|---|--------------|--------|
| 1 | Image Prefetching | Smoother scrolling |
| 2 | Response Caching | Fewer API calls |
| 3 | Lazy Loading for heavy Views | Lower memory usage |

### Alternative Approaches

**1. The Composable Architecture (TCA):**
- Stricter state management
- Easier testing
- But steeper learning curve

**2. Full SwiftUI:**
- Less code
- But less control over animations

**3. Third-party Libraries:**
- Alamofire for networking
- Kingfisher for images
- But I preferred demonstrating deep understanding of iOS SDK

---

## Final Notes

- ✅ **No External Dependencies:** Built entirely with Apple frameworks
- ✅ **iOS 16+:** Leveraged modern APIs like `containerRelativeFrame`
- ✅ **Localization Ready:** All strings use proper localization
- ✅ **Dark Mode:** Fully supported
- ✅ **Unit Tests:** Comprehensive coverage for ViewModels and Repositories

---

**Developer:** Ahmad Saleh  
**Date:** December 2025
