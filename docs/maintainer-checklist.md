# GitHub setup for Mustafa

Apply these settings manually in Stackware-Ltd/RPM-Gauge.

- About description: `Free Qt 6 / QML automotive RPM gauge for Raspberry Pi Zero 2 W with ESP32 serial input.`
- Website: https://stackware.co.uk/insights/qt-rpm-gauge-raspberry-pi-esp32/
- Topics: `qt`, `qt6`, `qml`, `hmi`, `automotive`, `instrument-cluster`, `gauge`, `raspberry-pi`, `esp32`, `embedded-linux`
- Social preview: upload [social-preview.png](social-preview.png), 1280 x 640 pixels, in repository settings.
- Replace the labelled QML render in [rpm-gauge.gif](rpm-gauge.gif) with a recording or screenshot on the physical round display when available. Keep it under 3 MB and update its README caption.
- Create release `v1.1.0` from the updated `dev` branch after hardware validation. Suggested title: `v1.1.0: Community project refresh`. Suggested notes follow.

## Suggested release notes

- Replaced commercial DIN fonts with Barlow and Barlow Condensed, including SIL OFL licence files.
- Updated QML font loading and embedded resources.
- Reworked the README with hardware, UART wiring, architecture, setup, customisation and contribution guidance.
- Added an animated QML preview and a social preview image.
- Removed the commercial font binaries from repository history. Existing clones should be replaced with a fresh clone to avoid restoring old history.

Hardware wiring still needs confirmation. The bundled ESP32 firmware simulates RPM input. Validate the build and UART behaviour on the target Pi before publishing the release.

## After the history rewrite

Commit IDs have changed on the rewritten branches. Ask collaborators to clone again and reapply any unmerged work without merging old history. Forks, existing clones and cached GitHub views are outside this repository rewrite; their owners may need to remove old copies separately.
