# ModularShop

A SwiftUI demo app showcasing a modular architecture pattern for medium-to-large
iOS applications. Built with Swift 6 strict concurrency and the latest
`@Observable` macro.

The app simulates a small e-commerce experience — login, a nested catalog,
product listings, and a profile tab — backed by an in-memory mock so it runs
out of the box with zero configuration.

## Why this exists

Most SwiftUI examples online stop at a single `ContentView`. This repo is a
reference for what comes next: how to wire up dependency injection,
navigation, and feature isolation when an app grows past one screen and one
service.

## Architecture

```
┌─────────────────────────────────────────────┐
│              ModularShopApp                 │
│                                             │
│   ┌─────────────────────────────────────┐   │
│   │           AppAssembly               │   │  composition root —
│   │  - wires DI container               │   │  the only place that
│   │  - registers services & factories   │   │  knows about concrete
│   │  - chooses live vs mock network     │   │  implementations
│   └────────────────┬────────────────────┘   │
│                    │                        │
│   ┌────────────────▼────────────────────┐   │
│   │         AppCoordinator              │   │  owns per-tab
│   │  - per-tab NavigationPath           │   │  navigation, routes
│   │  - typed AppRoute enum              │   │  enum values to the
│   │  - routes to FeatureFactory         │   │  right factory
│   └────────────────┬────────────────────┘   │
│                    │                        │
│   ┌────────────────▼────────────────────┐   │
│   │   FeatureFactory  (per module)      │   │  turns route values
│   │   - AuthFactory                     │   │  into views with
│   │   - CatalogFactory                  │   │  their ViewModels
│   │   - HomeFactory                     │   │  fully constructed
│   │   - ProfileFactory                  │   │
│   └────────────────┬────────────────────┘   │
│                    │                        │
│   ┌────────────────▼────────────────────┐   │
│   │   Service layer (DI-injected)       │   │  AuthService,
│   │   AuthService, CatalogService       │   │  CatalogService —
│   └────────────────┬────────────────────┘   │  depend on protocol,
│                    │                        │  not concrete class
│   ┌────────────────▼────────────────────┐   │
│   │   NetworkServiceProtocol            │   │  contract
│   │   ├── NetworkManager     (live)     │   │  two impls,
│   │   └── MockNetworkService (demo)     │   │  swapped in Assembly
│   └─────────────────────────────────────┘   │
└─────────────────────────────────────────────┘
```

Key patterns:

- **Coordinator** — `AppCoordinator` owns per-tab `NavigationPath`s and
  routes typed `AppRoute` enums to the appropriate feature factory.
- **DI Container** — `@MainActor`-isolated, type-safe `register/resolve`
  via `ObjectIdentifier`. No third-party DI framework.
- **Feature Factory** — each module exposes an `AnyFeatureFactory<Router>`
  that turns route values into fully-constructed views, keeping module
  boundaries clean.
- **Composition root** — `AppAssembly` wires services, factories, and
  the network layer at launch.
- **Protocol-based services** — `AuthService` and `CatalogService` depend
  on `NetworkServiceProtocol`, not on a concrete implementation. The
  demo ships with `MockNetworkService`; swapping in a real backend means
  replacing one line in `AppAssembly`.

## Modules

| Module | Purpose |
|---|---|
| Auth | Login flow |
| Home | Landing tab |
| Catalog | Sections (with nested sub-sections) and product listings |
| Profile | User account |

## Running

```bash
git clone https://github.com/dmitrySachkov/ModularShop.git
cd ModularShop
open ModularShop.xcodeproj
```

Hit Run. No backend required — the app uses `MockNetworkService` by default.

Sign in with any credentials — the mock accepts everything.

## Network layer

The app talks to a `NetworkServiceProtocol`:

```swift
protocol NetworkServiceProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint, useCache: Bool,
                               cacheTTL: TimeInterval, type: T.Type) async throws -> T
    func requestWithRetry<T: Decodable>(_ endpoint: Endpoint, type: T.Type,
                                        maxRetries: Int, useCache: Bool) async throws -> T
    func clearCache() async
    func clearExpiredCache() async
}
```

Two implementations live side-by-side:

- **`NetworkManager`** — `actor`-isolated production implementation with
  `URLSession`, in-memory cache with TTL, exponential-backoff retry,
  structured `NetworkError` mapping, and `#if DEBUG` request/response logging.
- **`MockNetworkService`** — in-memory implementation returning hardcoded
  JSON fixtures for the demo.

`AppAssembly` chooses which one to inject:

```swift
let networkManager: NetworkServiceProtocol = MockNetworkService()
// for a real backend: NetworkManager()
```

## Stack

- Swift 6 (strict concurrency)
- SwiftUI + `@Observable`
- async/await, actors
- MVVM-C with DI Container

## Requirements

Xcode 16+ · iOS 17+
