# Changelog

## Android emulator audio — 2026-08-28 04:50

The Android development launcher now selects the PulseAudio backend on Linux,
which is compatible with PipeWire. Timer cues are classified as alarm
sonification instead of media playback, making them audible through Android's
alarm stream, and the player applies that context before every playback.

## Repository ignore coverage — 2026-08-28 04:50

Git now ignores local agent state, Flutter version-manager files, Kotlin build
state, local environment overrides, and common mobile signing credentials.
