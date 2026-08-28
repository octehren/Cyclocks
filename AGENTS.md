# Repository Guidelines

## Project Structure & Module Organization

Cyclocks is a cross-platform Flutter application. Application code lives in `lib/`: `presentation/screens/` and `presentation/widgets/` contain UI, `providers/` holds app state, `helpers/` contains timer, audio, theme, and database helpers, and `data/` defines the Drift database and platform-specific connections. Treat `lib/data/database.g.dart` as generated code. Tests belong in `test/` and should broadly mirror the source area they cover. Sound and font resources live under `assets/`; platform wrappers are in `android/`, `ios/`, `linux/`, `macos/`, `web/`, and `windows/`.


## Working Rules

- Commit changes grouped by function. Good examples: `workspace appearance`,
  `sync recovery`, `backend route tests`. Bad example: `misc fixes`.
- Commit messages must be descriptive: one short summary line plus one to
  three sentences or bullets explaining what changed and why.
- Update `CHANGELOG.md` for every functional change. Each entry should have
  a short title and one to three sentences describing user-visible behavior
  or developer-impacting architecture changes + a timestamp in YYYY-MM-DD HH:MM format.
- Always write tests with the feature or fix. Then run the relevant tests,
  and when shared sync/auth infrastructure changes, rerun the full Flutter
  suite before closing the task.

## Build, Test, and Development Commands

- `flutter pub get` installs dependencies from `pubspec.yaml`.
- `flutter run -d linux` starts the desktop app; replace `linux` with an available device ID.
- `flutter analyze` applies the analyzer and `flutter_lints` rules.
- `flutter test` runs all Flutter unit and widget tests.
- `dart format lib test` formats Dart sources before review.
- `dart run build_runner build --delete-conflicting-outputs` regenerates Drift output after database schema changes.
- `flutter build <platform>` creates a release build, for example `flutter build apk`.

Linux audio playback requires the GStreamer packages documented in `README.md`.

## Coding Style & Naming Conventions

Use Dart's standard two-space indentation and accept `dart format` output. Name files in `lower_snake_case.dart`, classes and widgets in `UpperCamelCase`, and members in `lowerCamelCase`. Prefer small widgets, `const` constructors where possible, and package imports for cross-directory project references. Keep platform-dependent database behavior behind `lib/data/connection/`. Never hand-edit generated `*.g.dart` files.

## Testing Guidelines

Use `flutter_test`; name files `<subject>_test.dart` and group tests around observable behavior. Add widget tests for UI flows and focused unit tests for timer or data logic. Tests must be deterministic: control elapsed time and avoid real notifications, audio, or persistent databases. Remember good testing practices like testing for interfaces rather than implementations; changing an implementation should not break tests, and also prioritize integration tests. Run both `flutter analyze` and `flutter test` before opening a pull request. Update the existing smoke test when changing `MyApp` construction or startup dependencies.

## Commit & Pull Request Guidelines

Recent commits use short, lowercase, action-oriented summaries such as `added notification logic` and occasionally a `fix:` prefix. Follow that style, keep each commit focused, and explain schema or platform changes in the body. Pull requests should state the user-visible result, list tested platforms and commands, link relevant issues, and include screenshots or recordings for UI changes. Call out database migrations, new permissions, and asset or dependency changes explicitly.
