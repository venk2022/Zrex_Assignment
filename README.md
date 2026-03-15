# Zrex Assignment

Instagram-like home feed implementation in Flutter with stories, posts, carousel media, pinch-to-zoom, local interactions, shimmer loading state, and lazy pagination.

## State Management Choice

This project uses `Provider` with `ChangeNotifier` (see `HomeFeedProvider`) for feed state.

Why this choice:

- Simple and lightweight for assignment-scale architecture.
- Clear separation of concerns:
	- `PostRepository` handles data fetching and latency simulation.
	- `HomeFeedProvider` handles UI state (loading, pagination, interaction states).
	- Widgets stay mostly presentation-focused.
- Easy to scale for this use case without extra boilerplate.

Examples of state managed by provider:

- Initial loading and error state.
- Stories and post list data.
- Pagination state (`isLoadingMore`, `hasMore`, current page).
- Local interaction state (like/save/repost toggles/counters).

## How To Run

### Prerequisites

- Flutter SDK installed and available in PATH.
- A connected device/emulator/simulator.

### Run in Debug

1. Install dependencies:

```bash
flutter pub get
```

2. Start the app:

```bash
flutter run
```

### Build Release Artifacts

Android APK:

```bash
flutter build apk --release
```

Android App Bundle:

```bash
flutter build appbundle --release
```

iOS (macOS only, with Xcode setup):

```bash
flutter build ios --release
```

### Run Tests

```bash
flutter test
```
