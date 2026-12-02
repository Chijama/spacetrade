# TapPay (spacetrade)

Flutter fintech practice app: balance dashboard, PIN-protected transfer flow,
light/dark theme, Android home widget. Android only.

## Stack

- Flutter stable 3.44.0, Dart 3.12.0
- State management: `flutter_riverpod`
- Routing: `go_router`
- Persistence: `shared_preferences`
- Home widget bridge: `home_widget`
- Other: `share_plus`, `intl`
- Android application id: `com.example.spacetrade`

## Architecture

Feature-first, with a domain / data / presentation split per feature.

```
lib/
  app/            root widget, router, theme
    router/       app_router.dart, app_routes.dart, transitions.dart
    theme/        color tokens (palette + semantic AppColors extension)
  core/           code shared across features (utils, storage)
  features/
    auth/         PIN, biometrics
    dashboard/    balance and transactions overview
    <feature>/
      domain/        models, repository interfaces (no Flutter imports)
      data/          repository implementations (fake, 1.5s Future.delayed)
      presentation/  screens and notifiers
assets/
  png/
  svg/
```

Rules: state classes are immutable, UI state is a sealed class
(Loading, Success, Failure, Empty) matched with pattern matching, and business
logic lives in notifiers and repositories, never in widgets.

## Setup log

| Date | Change |
|---|---|
| 2026-12-02 | Checked toolchain with `flutter doctor`: Flutter, Android toolchain and connected device OK. Visual Studio missing, which only affects Windows desktop builds and is irrelevant here. |
| 2026-12-02 | Target device: LDPlayer emulator, `emulator-5554`, Android 9 (API 28). |
| 2026-12-02 | Moved `lib/router/` to `lib/app/router/` (files unchanged). |
| 2026-12-02 | Created `assets/png/` and `assets/svg/` (each holds a `.gitkeep` so git tracks the empty folder), because `pubspec.yaml` declares both. |
| 2026-12-02 | Kept `build_runner`, `flutter_gen_runner` and the `assets:` block in `pubspec.yaml` as they were. |
| 2026-12-02 | Added `home_widget` to `pubspec.yaml`. |
| 2026-12-02 | Added placeholder color tokens: `lib/app/theme/app_palette.dart` (primitives) and `lib/app/theme/app_colors.dart` (semantic `ThemeExtension`, light and dark). Colors are dummy values until the Figma palette is available. |
| 2026-12-02 | Added `lib/app/theme/app_text_styles.dart`: 8 semantic text styles as a `ThemeExtension`, colored from `AppColors`. Sizes and weights are placeholders. |
| 2026-12-02 | Added `lib/app/theme/app_theme.dart` (`AppTheme.light` and `AppTheme.dark`, wiring `AppColors` and `AppTextStyles` into `ThemeData`). Added `///` doc comments with size and weight on text styles and light/dark values on every semantic color. |
| 2026-12-02 | Added `lib/core/storage/storage_providers.dart` (`sharedPreferencesProvider`, overridden in `main`) and `lib/app/theme/theme_notifier.dart` (`themeModeProvider`: System default, Light, Dark, saved as the mode name). Unit tests in `test/app/theme/theme_notifier_test.dart` (4 tests, passing). |
| 2026-12-02 | Wired the theme into the app: `lib/main.dart` (loads `SharedPreferences`, `ProviderScope` override), `lib/app/app.dart` (`TapPayApp`, `MaterialApp` with light, dark and saved mode), placeholder `lib/features/dashboard/presentation/dashboard_screen.dart`. Replaced the counter test with `test/app/app_test.dart`. `flutter analyze` clean, 5 tests passing. Not yet run on the emulator. |
| 2026-12-02 | Added temporary theme selector `lib/app/theme/theme_mode_selector.dart` (System / Light / Dark `SegmentedButton`) on the dashboard placeholder, with a widget test. `flutter analyze` clean, 6 tests passing. Not yet checked on the emulator. |
| 2026-12-02 | Dashboard feature. Domain: `Transaction`, `AccountSummary`, `AccountRepository` interface (money as integer minor units). Data: `FakeAccountRepository` (1.5s simulated latency) and `accountRepositoryProvider`. Presentation: sealed `DashboardState` (Loading, Success, Failure, Empty), `DashboardNotifier`, `DashboardScreen` with a demo send button. `core/utils/money_formatter.dart` for display. `flutter analyze` clean, 21 tests passing. Not yet checked on the emulator. |
| 2026-12-02 | Removed the demo send button and `sendMoney` from the dashboard: sending money belongs in a transfer feature, not the dashboard. Dashboard is read-only (balance and last transaction). `flutter analyze` clean, 15 tests passing. |
| 2026-12-02 | Android home widget (first version, one `TextView` showing the balance). Native: `res/layout/tappay_widget.xml`, `res/xml/tappay_widget_info.xml`, `TapPayWidgetProvider.kt` (extends `HomeWidgetProvider`, tap opens the app), `<receiver>` in `AndroidManifest.xml`. Dart: `features/widgets_bridge` (`WidgetSyncService` interface, `HomeWidgetSyncService`, provider); the dashboard syncs after every load. TEMP demo button `simulateBalanceChange()` applies a random credit or debit through the repository. `flutter analyze` clean, 19 tests passing. Native build not yet verified on the emulator. |
| 2026-12-02 | Renamed `lib/features/pin/` to `lib/features/auth/` to match the brief's folder layout. |

## Known state and open items

- The router files in `lib/app/router/` are still fully commented out and are not used yet;
  they will be rebuilt for TapPay.
- The app uses plain `MaterialApp` with a placeholder home screen; the router is not wired yet.
- The theme selector is temporary scaffolding on the dashboard placeholder; its final place depends on the Figma.

## Run

```
flutter pub get
flutter run -d emulator-5554
flutter test
```
