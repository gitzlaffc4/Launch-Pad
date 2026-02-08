# Launch Pad

A dynamic homelab dashboard for iOS, iPadOS, and macOS. Content shifts throughout the day to show what's most relevant at each time.

## Time Phases

| Phase | Hours | Focus |
|-------|-------|-------|
| Morning | 5 AM - 11 AM | Weather, news feeds, service overview |
| Midday | 11 AM - 5 PM | App grid, monitoring, productivity |
| Evening | 5 PM - 10 PM | Media apps, homelab management |
| Night | 10 PM - 5 AM | Essential services only, minimal UI |

## Features

- **Homelab App Grid** - Add your self-hosted apps (Portainer, Proxmox, Plex, etc.) with custom icons and categories. Control which apps appear during each time phase.
- **Weather Widget** - Current conditions and forecast via OpenWeatherMap API.
- **RSS News Feed** - Subscribe to any RSS/Atom feed. Ships with presets for Hacker News, Ars Technica, r/selfhosted, and more.
- **Service Monitoring** - Automatic health checks on all your homelab app URLs with latency tracking.
- **Dark-mode-first UI** - Phase-aware color themes that shift throughout the day.
- **Multiplatform** - Runs natively on iPhone, iPad, and Mac (not Catalyst).

## Requirements

- iOS 17.0+ / iPadOS 17.0+ / macOS 14.0+
- Xcode 15.0+
- No external dependencies (pure Apple frameworks)

## Setup

1. Open `LaunchPad.xcodeproj` in Xcode
2. Select your target device/simulator
3. Build and run

### Configuration

After launching, tap the gear icon to configure:

- **Weather**: Add your [OpenWeatherMap API key](https://openweathermap.org/api) (free tier) and set your coordinates
- **Apps**: Add your homelab services with URL, icon, category, and time-phase visibility
- **Feeds**: Add RSS/Atom feed URLs for your news section

## Architecture

```
LaunchPad/
├── Core/              # Shared infrastructure
│   ├── TimePhase/     # TimePhase enum + TimePhaseManager
│   ├── Theme/         # Phase-aware colors and typography
│   ├── Networking/    # HTTPClient actor + error types
│   ├── Extensions/    # Color, Date, String helpers
│   └── Components/    # CardView, SectionHeader, StatusBadge, IconPicker
│
├── Features/          # Feature modules
│   ├── Dashboard/     # Root view + phase-to-section mapping
│   ├── AppGrid/       # Homelab app bookmarks (SwiftData)
│   ├── Weather/       # OpenWeatherMap integration
│   ├── NewsFeed/      # RSS/Atom parser + feed views
│   ├── Monitoring/    # Service health checks
│   └── Settings/      # Configuration + data management
│
└── Resources/         # Asset catalogs + preview data
```

Built with SwiftUI, SwiftData, and the `@Observable` macro (iOS 17+).
