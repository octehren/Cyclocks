#!/usr/bin/env bash
# tool/run-android.sh
#
# Convenience wrapper for `flutter run -d <android emulator>` because the
# canonical Flutter CLI doesn't accept `-d android` as a platform shortcut
# — it matches `-d <name>` against device id and name only, and the AVD
# reports id "emulator-5554" + name "sdk gphone64 x86 64", neither of
# which contain the word "android". This script:
#
#   1. Starts the configured AVD if no Android device is currently
#      attached to adb. Detached via `setsid` so the emulator survives
#      after this script exits. On Linux it selects PulseAudio explicitly,
#      which also works with PipeWire's PulseAudio compatibility service.
#   2. Waits for the emulator to finish booting (`sys.boot_completed`).
#   3. Hands off to `flutter run`, with any extra args you passed
#      forwarded through (so `tool/run-android.sh --release` works).
#
# Run from the repo root, e.g.:
#   ./tool/run-android.sh
#
# Equivalent direct command (once the emulator is up):
#   flutter run -d emulator
#
# The AVD name to launch is taken from $EKRIIO_AVD if set, else "myEmu"
# — that's the AVD shipped with this dev box. Override with:
#   EKRIIO_AVD=Pixel_7 ./tool/run-android.sh
#
# The emulator audio backend defaults to "pa" on Linux and can be overridden
# or disabled (with an empty value):
#   CYLOCKS_ANDROID_AUDIO_BACKEND=alsa ./tool/run-android.sh

set -euo pipefail

AVD_NAME="${EKRIIO_AVD:-myEmu}"
ANDROID_SDK="${ANDROID_HOME:-/opt/android-sdk}"
ADB="${ANDROID_SDK}/platform-tools/adb"
EMULATOR_BIN="${ANDROID_SDK}/emulator/emulator"

if [[ "$(uname -s)" == "Linux" ]]; then
  EMULATOR_AUDIO_BACKEND="${CYLOCKS_ANDROID_AUDIO_BACKEND-pa}"
else
  EMULATOR_AUDIO_BACKEND="${CYLOCKS_ANDROID_AUDIO_BACKEND-}"
fi

if [[ ! -x "$ADB" ]]; then
  echo "error: adb not found at $ADB" >&2
  echo "       set ANDROID_HOME or install platform-tools" >&2
  exit 1
fi

# Already an Android device attached? Skip the launch step.
if "$ADB" devices | awk 'NR>1 && $2=="device"' | grep -q .; then
  echo "[run-android] Android device already attached — skipping emulator launch."
else
  if [[ ! -x "$EMULATOR_BIN" ]]; then
    echo "error: emulator binary not found at $EMULATOR_BIN" >&2
    exit 1
  fi
  echo "[run-android] Launching AVD '$AVD_NAME' (detached)..."
  emulator_args=(-avd "$AVD_NAME" -no-snapshot-save)
  if [[ -n "$EMULATOR_AUDIO_BACKEND" ]]; then
    emulator_args+=(-audio "$EMULATOR_AUDIO_BACKEND")
    echo "[run-android] Emulator audio backend: $EMULATOR_AUDIO_BACKEND"
  fi
  # `-no-snapshot-save` keeps subsequent boots cleaner; drop it if you
  # want quick-boot snapshots. setsid + disown so the emulator survives
  # this script's exit.
  setsid "$EMULATOR_BIN" "${emulator_args[@]}" \
    > /tmp/ekriio-emu.log 2>&1 < /dev/null &
  disown
fi

echo "[run-android] Waiting for emulator to finish booting..."
"$ADB" wait-for-device
# `sys.boot_completed=1` is the canonical "the system server is up and
# the launcher is reachable" signal — flutter install will fail before this.
until [[ "$("$ADB" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" == "1" ]]; do
  sleep 2
done
echo "[run-android] Boot complete."

# Forward any extra args so flags like --release pass through.
exec flutter run -d emulator "$@"
