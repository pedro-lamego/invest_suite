# Invest Suite

A Flutter showcase that simulates a portfolio overview with gRPC-driven models, interactive performance charting, and dual theming for retail banking and neobank vibes.

## Features
- Portfolio list with asset type, price, and % change chips.
- Interactive line chart (FL Chart) for portfolio value over time with tooltips.
- gRPC + Protobuf data models (`lib/src/proto/portfolio.proto`, generated Dart stubs) and an in-memory service for demo data.
- Streamed mock data with periodic random ticks (see `portfolio_repository.dart`), plus centralized mock seed assets in `portfolio_assets_mock.dart`.
- Theme switcher that flips between a clean retail bank theme (light/blue) and a dark neon neobank theme, with a top-bar toggle.
- Global palette and constants for styling (see `lib/src/theme/palette.dart` and `lib/src/constants/constants.dart`) to avoid magic numbers/colors in widgets.

## Project Structure
- `lib/main.dart` – app entry wiring Riverpod scope, routing, and theming.
- `lib/src/proto` – proto contract plus generated Dart (`portfolio.pb.dart`, `portfolio.pbgrpc.dart`).
- `lib/src/features/portfolio/data` – repository with streaming mock data, gRPC placeholders, providers, and mock assets (`portfolio_assets_mock.dart`).
- `lib/src/features/portfolio/presentation` – screens and split-out widgets (e.g., `portfolio_list/widgets` for the list view, summary card, and chart block).
- `lib/src/common_widgets` – shared UI pieces (asset tile, performance chart, error UI, etc.).
- `lib/src/theme` – palette, themes, theme notifier/provider.
- `lib/src/constants` – shared spacing, radii, chart values to eliminate magic numbers.
- `lib/src/utils` – formatting helpers (dates, currency).

## Running the app
1) Ensure Flutter SDK 3.10+ is available on your PATH.  
2) Install dependencies: `flutter pub get`  
3) Generate code (protos/Riverpod/router): `flutter pub run build_runner build --delete-conflicting-outputs`  
4) Launch: `flutter run`

## Tests & Coverage
- Unit tests (repository + controller) and widget tests (screen render, error state, theme switch).  
- Run: `flutter test --coverage`  
- Coverage report: `genhtml coverage/lcov.info -o coverage/html && open coverage/html/index.html`
