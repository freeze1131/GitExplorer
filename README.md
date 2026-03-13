# GitExplorer 🔍

A SwiftUI iOS app for exploring GitHub profiles and repositories. Built as a focused deep-dive into Swift Concurrency, modern SwiftUI patterns, and production-level error handling.

## Screenshots

| Search | Profile | Empty State | Error |
|--------|---------|-------------|-------|
| ![Search](screenshots/search.png) | ![Profile](screenshots/profile.png) | ![Empty](screenshots/empty.png) | ![Error](screenshots/error.png) |

## What This Project Demonstrates

### Swift Concurrency
- `async/await` networking with `URLSession` — replacing completion handler callbacks entirely
- `async let` for parallel network calls — fetching user and repositories simultaneously instead of sequentially, cutting wait time in half
- `try await` error propagation — no more nested closure error handling
- `Task {}` as the bridge between synchronous SwiftUI and async code

### SwiftUI
- `ZStack` for full-screen background theming
- `NavigationStack` for screen management
- `AsyncImage` with custom placeholder and resizing
- `List` with custom `listRowBackground` and `listRowSeparator` for full design control
- `@State` for local view state management
- Disabled + opacity modifiers for input validation

### Architecture & Patterns
- **State-driven UI** using a `ViewState` enum with associated values — one variable replaces multiple scattered `@State` properties
- **`Identifiable` protocol** on models for safe SwiftUI list rendering
- **`CodingKeys`** for mapping JSON snake_case to Swift camelCase
- **Centralized theming** via a `Theme` struct with static color constants
- **Error mapping** — translating raw `URLError` codes into human-readable messages
- **Empty state handling** — explicit UI for the no-data case
- Clean folder structure: `Models/`, `Networking/`, `Views/`, `Utils/`

## Technical Stack

- **Language:** Swift 5.9+
- **UI Framework:** SwiftUI
- **Minimum iOS:** iOS 16+
- **Networking:** URLSession with async/await
- **API:** [GitHub REST API](https://docs.github.com/en/rest)
- **Architecture:** State-driven MVVM

## App Flow

```
Search Screen (idle)
    → Loading State (ProgressView)
    → Profile Screen (success)
    → Error Screen (failure with retry)
```

## Key Implementation Details

### Parallel Network Calls
```swift
async let user = fetchUser(userName: name)
async let repos = fetchRepos(userName: name)
let (fetchedUser, fetchedRepos) = try await (user, repos)
```
Both calls fire simultaneously. Total wait time equals the slower of the two, not the sum.

### State-Driven UI
```swift
enum ViewState {
    case idle
    case loading
    case success(GitHubUser, [GitHubRepo])
    case error(String)
}
```
The entire app state lives in one enum. The view switches on it — no boolean flags, no optional unwrapping scattered across the view body.

### Error Mapping
```swift
catch let urlError as URLError {
    switch urlError.code {
    case .notConnectedToInternet: state = .error("No internet connection.")
    case .badServerResponse: state = .error("User not found.")
    default: state = .error("Something went wrong. Try again.")
    }
}
```
Raw system errors are mapped to user-friendly messages before reaching the UI layer.

## Project Structure

```
ConcurrencyPractice/
├── Models/
│   ├── GitHubUser.swift
│   ├── GitHubRepo.swift
│   └── ViewState.swift
├── Networking/
│   ├── NetworkManager.swift
│   └── NetworkManager+Closure.swift
├── Views/
│   ├── ContentView.swift
│   ├── ProfileView.swift
│   └── RepoCell.swift
├── Utils/
│   └── Theme.swift
└── ConcurrencyPracticeApp.swift
```

## What I Learned Building This

The completion handler version of `fetchUser` and the async/await version produce identical results — but the async version is safer, more readable, and compiler-enforced. The key insight: `@escaping` closures outlive their function and require manual memory management. `async/await` makes this implicit and automatic.

The `ViewState` enum pattern is something I'll carry into every future project. Replacing four `@State` variables with one enum eliminates an entire class of bugs where UI state becomes inconsistent.
