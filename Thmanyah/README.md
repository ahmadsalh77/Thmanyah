# 🎙️ Thmanyah Podcasts

A modern podcast discovery app built with SwiftUI + UIKit, demonstrating clean architecture and iOS best practices.

<p align="center">
  <img src="screenshots/home.png" width="250" />
  <img src="screenshots/search.png" width="250" />
</p>

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🏠 **Dynamic Home** | Multiple section types (square, grid, big_square, queue) |
| 🔍 **Smart Search** | 200ms debounce, auto-cancel previous requests |
| ♾️ **Infinite Scroll** | Automatic pagination |
| 🔄 **Pull to Refresh** | Refresh content easily |
| 💀 **Skeleton Loading** | Beautiful loading states |
| 🖼️ **Image Caching** | Fast, efficient image loading |
| 🔒 **Security** | Jailbreak detection |
| 🌙 **Dark Mode** | Fully supported |

---

## 🏗️ Architecture

```
MVVM + Repository Pattern
```

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│    View     │ ──▶ │  ViewModel  │ ──▶ │ Repository  │ ──▶ │   Network   │
│  (SwiftUI/  │     │ (@MainActor)│     │ (Protocol)  │     │   Client    │
│   UIKit)    │     │             │     │             │     │             │
└─────────────┘     └─────────────┘     └─────────────┘     └─────────────┘
```

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| **UI - Home** | SwiftUI |
| **UI - Search** | UIKit + Storyboard |
| **Networking** | Async/Await |
| **Reactive** | Combine (Search debounce) |
| **State** | @Published + @MainActor |
| **DI** | Protocol-based injection |
| **Testing** | XCTest |

---

## 📁 Project Structure

```
Thmanyah/
├── App/
│   ├── ThmanyahApp.swift
│   └── DependencyContainer.swift
├── Core/
│   ├── Network/
│   ├── Security/
│   ├── Components/
│   └── Extensions/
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
    └── Fonts/
```

---

## 🚀 Getting Started

### Requirements

- iOS 16.0+
- Xcode 15.0+
- Swift 5.9+

### Installation

1. Clone the repository
```bash
git clone https://github.com/your-username/thmanyah-podcasts.git
```

2. Open the project
```bash
cd thmanyah-podcasts
open Thmanyah.xcodeproj
```

3. Build and run
```
⌘ + R
```

> **Note:** No external dependencies required! Built entirely with Apple frameworks.

---

## 🧪 Testing

### Run Unit Tests
```
⌘ + U
```

### Test Coverage

| Layer | Coverage |
|-------|----------|
| ViewModels | ✅ |
| Repositories | ✅ |
| NetworkClient | ✅ |

---

## 📱 Screenshots

| Home | Search | Loading |
|------|--------|---------|
| ![Home](screenshots/home.png) | ![Search](screenshots/search.png) | ![Loading](screenshots/loading.png) |

---

## 📄 Documentation

See [SOLUTION.md](SOLUTION.md) for detailed documentation including:
- Solution approach
- Challenges faced
- Ideas for improvement

---

## 🔮 Future Improvements

- [ ] Offline support with SwiftData
- [ ] Audio player integration
- [ ] Deep linking
- [ ] Coordinator pattern for navigation

---

## 👨‍💻 Author

**Ahmad Saleh**  
iOS Developer

---

## 📝 License

This project is for assessment purposes only.
