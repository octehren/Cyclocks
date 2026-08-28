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

## Platform-Dependent Features and Permission Rules

Notification and permission behavior is platform-dependent. Any LLM or other
agent working in this repository must first determine whether a change applies
to one platform, several platforms, or all platforms. Do not generalize an
Android permission, lifecycle, packaging, or notification rule to the shared
Flutter application without verifying the other platform implementations.

- Android notification controls depend on `POST_NOTIFICATIONS`, foreground
  service declarations, the `specialUse` service type, notification-channel
  importance, and drawable resources referenced dynamically by name. Channel
  IDs are persistent Android API contracts; use a new ID when changing immutable
  channel behavior. Release builds must preserve notification icons and Gson
  `TypeToken` metadata through `keep.xml` and ProGuard/R8 rules.
- Android exact stage alerts depend on the automatically granted,
  non-revocable `USE_EXACT_ALARM` permission and the scheduled notification
  receivers declared in the Android manifest. Precise alarms are core Cyclocks
  functionality; do not replace them with optional or inexact scheduling.
- Android floating controls depend on `SYSTEM_ALERT_WINDOW`, lifecycle state,
  the native method channel, and the nullable Drift setting
  `android_overlay_permission_request_accepted`. Other platforms must not show
  the Android overlay prompt or Android overlay permission cards.
- Android timer audio uses the alarm/sonification audio route. Linux audio uses
  the documented GStreamer and PulseAudio/PipeWire setup. Do not assume audio
  routing fixes apply across platforms.
- Notification initialization and permission models differ across Android,
  iOS, macOS, and Linux. Verify the relevant plugin API and native manifest or
  entitlement requirements before changing shared notification code.
- Database connections are platform-specific under `lib/data/connection/`;
  Drift schema and migration changes are shared unless explicitly isolated.
- Launcher, status, notification, and bundle icons have separate
  platform-specific generation and packaging paths.
- Desktop keyboard shortcuts and window behavior must remain gated to desktop
  platforms; mobile lifecycle and permission flows must remain gated to their
  supported mobile platform.
- Desktop visual step notifications are supported on Linux, macOS, and Windows
  and show the Cyclock name, step name, and one-based step position. They are
  immediate step-transition notifications, not Android foreground-service
  controls or mobile scheduled stage-end alarms, and must not be emitted once
  per timer tick.
- Desktop notification availability is platform-specific: macOS has a runtime
  alert permission, Linux exposes notification-server capabilities without an
  app-level permission prompt, and Windows applies system notification and
  Focus settings without an app-level runtime permission. Keep the desktop
  Permissions tab and its status language aligned with those distinct models.
- Desktop notification-type preferences are persisted independently for step
  changes and Cyclock completion. The Notifications settings tab is desktop
  only; Android foreground controls and mobile stage-alert behavior must not be
  gated by these desktop preferences.

Before refactoring or creating features and tests, explicitly check platform
scope, preserve platform guards, and cover both the affected platform behavior
and the unaffected-platform behavior where practical. A test that only checks
source files exist is not sufficient for platform packaging rules; verify the
built artifact when resources, manifests, shrinking, or native registration are
involved.
