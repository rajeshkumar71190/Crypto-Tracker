# Crypto Tracker

An iOS app for following live cryptocurrency prices and tracking your own portfolio. Built with SwiftUI and SwiftData, using market data from the [CoinGecko API](https://www.coingecko.com/en/api).

- **Live Prices:** the top 250 coins by market cap, with search, sorting and pull-to-refresh
- **Portfolio:** your holdings, saved on the device and valued at current prices
- **Coin details:** overview, statistics, description and links
- **Market stats:** market cap, 24h volume, BTC dominance and portfolio value

## Setup

Requires iOS 27.2 or later, and a CoinGecko Demo API key.

1. Clone the repository.
2. Create a file named `Secrets.xcconfig` in the project root (next to `Crypto.xcodeproj`):

   ```text
   COINGECKO_DEMO_API_KEY = your_key_here
   ```

3. Open `Crypto.xcodeproj` and run.

`Secrets.xcconfig` is ignored by git, so your key stays out of the repository. The app stops at its first API request if the key is missing.

## Architecture

The app uses MVVM, with shared data stores between the view models and the services.

```mermaid
flowchart TD
    Views["Views<br/>Home, Portfolio, Edit Portfolio, Detail, Stats"]
    VMs["View models<br/>Screen state, search, sorting"]
    Stores["Data stores<br/>CoinDataStore, PortfolioDataStore"]
    Remote["API services<br/>Coins, market data, coin details"]
    Local["PortfolioDataService"]
    Client["APIClient"]
    Gecko[("CoinGecko API")]
    DB[("SwiftData")]

    Views --> VMs
    VMs -->|shared data| Stores
    VMs -->|single-screen data| Remote
    Stores --> Remote
    Stores --> Local
    Remote --> Client --> Gecko
    Local --> DB
```

Arrows point from each layer to the one it depends on.

| Layer | Responsibility |
| --- | --- |
| **Views** | Display state and forward user actions. |
| **View models** | Hold the state of a screen. `SearchViewModel` is generic, so Live Prices, Portfolio and Edit Portfolio share the same search logic. |
| **Data stores** | Hold data that more than one view model needs, so every screen sees the same values. |
| **Services** | Fetch or save data. Each one sits behind a protocol, so it can be replaced in tests. |
| **APIClient** | Sends requests, adds the API key, decodes responses and maps errors. |

### How it fits together

- **Dependencies:** `AppDependencies` creates the services and the SwiftData container once, at launch. `ContentView` passes them on through initializers.
- **Navigation:** `Coordinator` holds the selected tab, the current sheet and the pushed screen.
- **Updates:** stores and view models are `@Observable`. When a store's data changes, `SearchViewModel` filters and sorts again, and the views update.
- **Portfolio:** only the coin ID and amount are saved. Prices are always fetched from the API.

### When to add a store

Use a data store only when two or more view models share the data. Otherwise, the view model calls the service directly, as `StatisticsViewModel` and `CoinDetailViewModel` do.

## Project structure

```text
Crypto/
├── Core/          Screens, view models, data stores and shared components
├── Models/        API models and the SwiftData entity
├── Networking/    APIClient, endpoints and URL building
├── Services/      Data services and app configuration
└── Extensions/    Color and number formatting helpers
```
