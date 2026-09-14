# Changelog

## Buildable signed Android releases — 2026-09-12 17:32

The Android release signing and ProGuard configuration now remains inside the
Android Gradle block, allowing signed App Bundles to compile successfully.

## Idempotent legacy schema migrations — 2026-09-01 01:59

All historical Drift table and column additions now inspect the live schema
before changing it. Databases whose schema is newer than their recorded version
can finish upgrading without duplicate-table or duplicate-column failures.

## Recover partially upgraded databases — 2026-09-01 00:15

The version-5 Drift migration now recognizes databases that already contain
the Cyclock edit-timestamp column, avoiding a duplicate-column startup failure.
Existing timestamps are preserved while legacy zero values are initialized.

## Package refresh and Flatpak layout — 2026-08-31 23:07

Direct dependencies now resolve to their latest compatible releases, obsolete
SQLite packaging and deprecated API usage have been removed, and Flatpak-only
support files now live together under `flatpak/` with compatibility links for
the established root paths. The Android build now uses Gradle 8.14, Android
Gradle Plugin 8.11.1, and Kotlin 2.2.20 for compatibility with the current
Flutter toolchain.

## Single Android cues, End step, and regional languages — 2026-08-31 20:53

Android exact stage alerts now stay visually precise without adding a second
notification-channel sound over the selected timer cue. Completion cues are
represented by a final zero-duration End step, and the language picker adds
Brazilian Portuguese and Latin American Spanish while always showing every
language in its native form.

## MIT licensing and sound attribution — 2026-08-31 20:16

Cyclocks is now distributed under the MIT License. The README credits every
bundled Freesound source, records its download date and license, and notes that
the app may use renamed, converted, trimmed, or loudness-normalized versions.

## Reproducible Flatpak packaging — 2026-08-31 17:08

Cyclocks now includes a Flathub-oriented Flatpak manifest, desktop entry,
AppStream metadata, and a Linux application screenshot. The source build pins
Flutter and every pub dependency for offline x86-64 and ARM64 builds, while its
Linux sandbox exposes only graphics, audio, notifications, screen inhibition,
and private persistent app storage.

## Device-aware language and appearance — 2026-08-29 17:59

Cyclocks now localizes its complete interface in English, Spanish, Portuguese,
French, German, Hungarian, and Mandarin Chinese, with a database-backed
language selector. New installations follow supported device language and
light/dark preferences, fall back to English and light mode, and migrate prior
appearance and language choices; the backup merge disclaimer now appears
directly below the Data Management heading.

## Local QR Cyclock sync — 2026-08-29 13:21

Desktop and web can now present compressed, animated QR frames for a Cyclock
backup, while Android and iOS scan and assemble them without any server. QR
imports reuse the same name and last-edited-time merge rules as `.cyclocks`
files, and the web database bootstrap now ships its required Drift worker and
SQLite WebAssembly assets.

## Portable Cyclock backups — 2026-08-29 12:30

Settings can now export all Cyclock definitions to timestamped `.cyclocks`
backup files and import them through the platform file picker. Imports identify
Cyclocks by name and atomically keep the most recently edited version when a
backup and the current device contain the same name.

## Scrollable Cyclock editor and matched player appearance — 2026-08-29 02:46

The Cyclock editor now scrolls properties and cycle configuration together,
uses named sections, highlights the labeled Save action, and starts new
Cyclocks with a random icon. Per-cycle fuses can optionally play after the
final loop, and the mini-player now mirrors the same dominant and secondary
color treatment as its Cyclock library item.

## Configurable Cyclock cues, icons, and loops — 2026-08-29 02:15

Cyclocks now require a one-shot completion cue, support optional fuses between
cycle loops, and use categorized, loudness-normalized fuse, timer, and
completion assets. The editor adds Cyclock icons, 1–10 loop and bounded duration
dropdowns, more contrast-aware randomized colors, and additional sound choices.
The chosen icon now identifies each Cyclock in the library and active
mini-player, while indefinite looping has been removed.

## Repeatable Linux release installation — 2026-08-29 00:50

`install_linux.sh` now builds only the Linux release bundle, replaces the
installation under `/opt/cyclocks`, and resets the `/usr/bin/cyclocks` symlink.
The README uses the script as the documented system-install workflow.

## Cycle-colored vector mini-player — 2026-08-29 00:39

The active Cyclock mini-player now renders a scalable vector version of the
Cyclocks clock mark. Its tile follows the current cycle background color, while
the mark automatically switches between black and white for readable contrast.

## Focused desktop step notifications — 2026-08-29 00:25

Desktop notification settings now expose only step-change alerts, using the
former completion icon. Step notifications and the mini-player show Cyclocks
artwork, and Linux requests a five-second display time while Windows uses its
closest supported short duration.

## Linux release audio playback — 2026-08-28 21:37

Linux release builds can play bundled timer sounds again. Android's alarm audio
context is now applied only on native Android, avoiding an unsupported Linux
plugin call while preserving Android alarm-stream routing.

## Sassy Software application identifiers — 2026-08-28 21:37

Android, Linux, iOS, macOS, and Windows metadata now identify Cyclocks as
`services.sassysoftware.cyclocks`. Android native sources and internal method
channels moved to the matching organization namespace.

## Consistent Cyclocks application name — 2026-08-28 21:28

The executable, window and launcher titles, web metadata, and Apple bundle names
now consistently use Cyclocks across every supported platform. Platform
application identifiers also use the plural name while Cyclock remains the
singular domain term for an individual timer.

## Desktop notifications and settings — 2026-08-28 20:54

Linux, macOS, and Windows now show a silent visual notification when each
Cyclock step starts, containing the Cyclock name, step name, and position in the
sequence. Desktop Settings now includes a platform-aware Permissions tab that
reports macOS authorization or Linux/Windows system-managed availability, plus
a Notifications tab for independently enabling step-change and Cyclock-
completion notifications.

## Persist edited Cyclocks into future sessions — 2026-08-28 16:47

Opening a previously prepared but stopped Cyclock now reloads its saved name,
cycles, stages, durations, and colors instead of reusing stale session data.
Multi-table edits are also saved atomically to prevent partial structures.

## Direct Android permission management — 2026-08-28 16:17

Android notification and floating-control permission cards now link directly to
their matching system settings screens. Exact-alarm access remains mandatory,
automatically granted, and visibly marked as always allowed because precise
stage timing is core Cyclocks functionality.

## Android permission visibility and startup flow — 2026-08-28 15:48

Android Settings now reports current notification, overlay, and exact-alarm
access with an explanation of each feature. The first Cyclock waits for the
overlay decision before starting, remembers that choice in Drift, and uses a
visible silent notification channel for its status-bar control icon.

## Reliable Android release notifications — 2026-08-28 14:49

Android release builds now retain the notification action icons and the Gson
metadata needed to restore scheduled notifications. Starting a Cyclock no
longer crashes after release optimization removes dynamically used resources or
generic type information.

## Larger Android session icons — 2026-08-28 13:33

The floating Cyclock control now shows its central glyph at roughly twice its
previous size. The active-session icon also fills more of Android's status-bar
slot, making both controls easier to identify at a glance.

## Persistent Cyclock session and floating controls — 2026-08-28 10:50

Active Cyclocks now keep counting after the running screen is closed, with an
in-app mini-player for previous, play/pause, next, and reopening the session.
On Android, users can optionally enable a draggable floating control that
toggles playback with one tap and reopens the running Cyclock with a double tap.

## Android notification controls — 2026-08-28 06:27

Running and paused Cyclocks now keep a dedicated small icon in Android's status
bar and expose a media-style countdown card in the notification shade. The card
shows the active stage and remaining time, with Pause and Resume actions that
control the live timer without opening the app.

## Platform-specific launcher icons — 2026-08-28 05:39

Android, iOS, web, Windows, macOS, and Linux now use their respective Cyclocks
icon artwork. The launcher generator owns the first five native icon sets, while
the Linux bundle installs and loads its dedicated icon through the GTK runner.

## Android emulator audio — 2026-08-28 04:50

The Android development launcher now selects the PulseAudio backend on Linux,
which is compatible with PipeWire. Timer cues are classified as alarm
sonification instead of media playback, making them audible through Android's
alarm stream, and the player applies that context before every playback.

## Repository ignore coverage — 2026-08-28 04:50

Git now ignores local agent state, Flutter version-manager files, Kotlin build
state, local environment overrides, and common mobile signing credentials.
