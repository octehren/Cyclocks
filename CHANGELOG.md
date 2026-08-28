# Changelog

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
