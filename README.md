<h1>
  <img src="assets/icon/cyclocks_symbol.svg" alt="Cyclocks logo" width="48" valign="middle">
  Cyclocks
</h1>

Cyclocks is a cross-platform interval timer for creating and running structured, multi-step routines.

It was made as an answer to thousand-year problems such as "I would like to have easy access to different variations of the Pomodoro method I can customize?" and "I want sound cues for my stretching routine that has slight time variations per step and also supports a small time buffer so I can switch positions for each step".

Instead of working with a single countdown, Cyclocks lets you organize timers into reusable cycles. Each cycle can contain multiple timed stages, making it useful for workouts, study routines, breathing exercises, cooking, productivity sessions, and other repeating activities.

Features include visual countdowns, audio cues, multiple display modes, local routine storage, and QR-based sharing and importing.

Built with Flutter, Cyclocks is designed to provide a flexible way to create timer sequences that match the way you actually work, train, or practice.

## PLUGINS (In Systems)

- Play audio on Linux, needs GStreamer plugins.

Examples:

```bash
# Debian-based:
sudo apt-get update
sudo apt-get install -y \
  gstreamer1.0-plugins-base \
  gstreamer1.0-plugins-good \
  gstreamer1.0-plugins-bad \
  gstreamer1.0-plugins-ugly \
  gstreamer1.0-libav \
  gstreamer1.0-tools \
  gstreamer1.0-x \
  gstreamer1.0-alsa \
  gstreamer1.0-gl \
  gstreamer1.0-gtk3

# Fedora
sudo dnf install \
  gstreamer1-plugins-base \
  gstreamer1-plugins-good \
  gstreamer1-plugins-bad-free \
  gstreamer1-plugins-bad-free-extras \
  gstreamer1-plugins-bad-freeworld \
  gstreamer1-plugins-ugly \
  gstreamer1-libav
# Arch
sudo pacman -S gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav
```

### Linux Install

The installer always creates a Linux release build, moves its bundle to
`/opt/cyclocks`, and resets `/usr/bin/cyclocks` to point to the installed
binary. It requests `sudo` access for the system paths.

```bash
./install_linux.sh
```

### Flatpak and Flathub

The generated `flatpak/io.github.octehren.Cyclocks.yml` manifest builds
Cyclocks from source without network access and supports both x86-64 and ARM64.
It uses the file chooser portal for backup files and grants only the desktop,
audio, notification, and screen-inhibit access required by the Linux app.

Build and install it from the repository root with Flatpak Builder:

```bash
flatpak run org.flatpak.Builder \
  --force-clean \
  --sandbox \
  --user \
  --install \
  --install-deps-from=flathub \
  flatpak-build \
  flatpak/io.github.octehren.Cyclocks.yml
```

The manifest, desktop metadata, patches, and offline dependency inputs are
kept together under `flatpak/`. Root-level compatibility links retain the
established manifest and metadata paths without duplicating those files. They
were generated with
[flatpak-flutter](https://github.com/TheAppgineer/flatpak-flutter). For a new
release, pin the release commit and Flutter version in
`flatpak/flatpak-flutter.yml`, then regenerate from the Flatpak directory:

```bash
cd flatpak
python3 /path/to/flatpak-flutter.py flatpak-flutter.yml
```

Before submitting to Flathub, create a tagged stable release, confirm the
`octehren` GitHub account can verify the app ID, confirm distribution rights for
the bundled font, and review the sound attributions, hosted Linux screenshot,
and release notes in the AppStream metadata.

## SUMMARY OF CHANGES

- 04-Cyclock-Settings-Implementation
  Further customize cyclocks with settings,like:
  - Focus mode (only shows timer running, no description)
  - Clean mode (shows timer running & description of current task)
  - Full mode (shows timer running, descriptions & timers below with their colors but no descriptions)
  - Detailed mode (shows timer running, descriptions & timers below with color & descriptions)
- 03-UI-improvements
  UI polishing, like:
  - Add liquid effect on running timer
  - Timers & Descriptions centered below circular running timer
  - Timers will have the border colored like the cycle color & the background like timer color
  - Edit screen: click on sound icon & play selected sound
  - BUG: clicking 'stop' on finished timer will raise an error.
  - Edit page broken on light mode, running cyclock page broken on dark mode (cycle totally dark)
- 02-sound-mechanics
  Add basic sound mechanics, like playing a sound on trigger of new timer and adding fuse timers (these will loop and only play at the beginning).
- 01-add-cycles
  Add cycles to make a cyclock be a set of cycles instead of timers. Reflect this in the UI, in particular the cyclock edition/creation page.
  Changes:
    Database (data/database.dart):
        Added a Cycles table. This sits between Cyclocks and TimerStages.
        Updated TimerStages table: replaced cyclockId with cycleId.
        Added CyclesDao to handle cycle operations.
        Bumped schemaVersion to 2.
    Database Helper (helpers/database_helper.dart):
        Updated the seeding logic (Pomodoro, Squats, etc.) to use the new Cycle hierarchy.
        Example: Pomodoro is now defined as 2 Cycles:
        3x Repeats of [Work, Short Break]
        1x Repeat of [Work, Long Break]
    Edit Screen (presentation/screens/cyclock_edit_screen.dart):
        Major Refactor: The UI now displays a list of Cycle Cards.
        Inside each Cycle Card, you can add/edit/reorder Timers.
        Added UI controls for Cycle properties (Background Color, Repeat Count).
    Running Screen (presentation/screens/cyclock_running_screen.dart):
        Added logic to flatten the hierarchical database structure into a linear list of timers for the TimerEngine to execute.
        It calculates the sequence: (Cycle 1 Timers *Cycle 1 Repeat) + (Cycle 2 Timers* Cycle 2 Repeat)...

## CREDITS

The sounds below or their modifications helped to make the app. I deeply thank
the authors for their work and for contributing to an open ecosystem where
people can create & contribute globally.

Some sounds were renamed, converted, trimmed, or loudness-normalized for use in
Cyclocks. They remain under the licenses shown below and are not relicensed
under Cyclocks' MIT license.

### Downloaded on August 23rd, 2026

- [punch.wav](https://freesound.org/s/104183/) by Ekokubza123 — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)
- [Cash Register](https://freesound.org/s/201159/) by kiddpark — [Attribution 4.0](https://creativecommons.org/licenses/by/4.0/)
- [Victory Fanfare (8-Bit Thunder) 4](https://freesound.org/s/843046/) by SilverIllusionist — [Attribution 4.0](https://creativecommons.org/licenses/by/4.0/)
- [bec low bell solo.wav](https://freesound.org/s/554655/) by HMTSCCSound — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)
- [Orthodox church bell ringing_2.Close(Eq).wav](https://freesound.org/s/592873/) by newlocknew — [Attribution 4.0](https://creativecommons.org/licenses/by/4.0/)
- [the bell of my school's church.wav](https://freesound.org/s/636113/) by fonografico — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)
- [tarzan yell sound effect.mp3](https://freesound.org/s/638530/) by llDev — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)

### Downloaded on December 3rd, 2025

- [continuous static.wav](https://freesound.org/s/35291/) by Jace — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)

### Downloaded on December 1st, 2025

- [Ding Ding Small Bell](https://freesound.org/s/173932/) by JohnsonBrandEditing — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)
- [bell ding 1.wav](https://freesound.org/s/611113/) by 5ro4 — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)

### Downloaded on November 27th, 2025

- [Crowing Rooster](https://freesound.org/s/607244/) by D4XX — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)
- [Powerup 10.wav](https://freesound.org/s/523654/) by LilMati — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)
- [Whoosh](https://freesound.org/s/60013/) by qubodup — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)
- [phone beeps](https://freesound.org/s/619709/) by METKIR — [Attribution 4.0](https://creativecommons.org/licenses/by/4.0/)
- [Myanmar iron xylophone](https://freesound.org/s/731476/) by ManDaKi — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)
- [fuse_burning_48khz.wav](https://freesound.org/s/45650/) by elonen — [Creative Commons 0](https://creativecommons.org/publicdomain/zero/1.0/)
