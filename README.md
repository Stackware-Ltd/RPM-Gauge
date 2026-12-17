# RPM Gauge: Qt 6 / QML automotive gauge for Raspberry Pi with ESP32

An open source automotive RPM gauge built with Qt Quick for a Raspberry Pi Zero 2 W and a round display, with RPM values received over UART from an ESP32.

![Animated QML gauge preview](docs/rpm-gauge.gif)

*Rendered from the QML with simulated RPM values. A recording on the physical round display is still needed.*

![Qt 6](https://img.shields.io/badge/Qt-6-41CD52?logo=qt)
![QML](https://img.shields.io/badge/UI-QML-41CD52)
![Raspberry Pi](https://img.shields.io/badge/Raspberry_Pi-Zero_2_W-A22846?logo=raspberrypi)
![ESP32](https://img.shields.io/badge/ESP32-UART-E7352C?logo=espressif)
[![MIT](https://img.shields.io/badge/License-MIT-blue)](LICENSE)

Built and shared by [Stackware, Qt and HMI development](https://stackware.co.uk/services/hmi-modernisation/)

## Features

- Fullscreen circular Qt Quick gauge with numeric RPM readout and animated needle.
- Configurable RPM range, colours and needle glow, with optional animated flares.
- ESP32 serial input at 9600 baud, using newline-terminated integer values.
- Included ESP32 firmware that simulates acceleration and deceleration from 0 to 11000 RPM. Connecting a real engine sensor requires additional firmware and hardware.

## Hardware

- Raspberry Pi Zero 2 W and a suitable power supply.
- Round HDMI display, such as a 4-inch Waveshare display, and mini HDMI adapter or cable.
- ESP32 development board, USB cable and jumper wires.
- microSD card, minimum 16 GB, Class 10 or UHS-I recommended, and a card reader.
- Optional USB keyboard, mouse and monitor for local setup.

## Architecture

```text
ESP32 -> UART 9600 baud -> Pi Zero 2 W -> Qt Quick gauge
```

The [ESP32 firmware](firmware/src/main.cpp) sends one decimal RPM value per line every 50 ms. The [C++ serial module](modules/serial-comm/serialcomm.cpp) reads 8 data bits, no parity and 1 stop bit, with no flow control, and exposes RPM to [the QML gauge](assets/components/RPMGauge/RPMGauge.qml).

The firmware is a PlatformIO project configured for `esp32dev`. With PlatformIO installed, build and upload it from `firmware/` using `pio run` and `pio run --target upload`.

## Wiring

**TODO: confirm pins against the actual ESP32 board, Pi UART configuration and display installation before connecting.** The firmware selects GPIO16 for RX and GPIO17 for TX.

| ESP32 | Raspberry Pi UART connection |
| --- | --- |
| GPIO17 (TX) | RXD, GPIO15, physical pin 10 (proposed) |
| GPIO16 (RX) | TXD, GPIO14, physical pin 8 (proposed) |
| GND | GND, for example physical pin 6 |

Cross TX to RX and share a common ground. Use 3.3 V UART logic. Enable the Pi serial hardware and disable the serial login console. Confirm which device is exposed on your installation before choosing `--port`. See the [Raspberry Pi UART documentation](https://www.raspberrypi.com/documentation/computers/configuration.html#configuring-uarts).

## Raspberry Pi setup

### 1. Download Raspberry Pi Imager

You need an internet connection and a terminal on Linux or macOS, or PowerShell on Windows. Download and install [Raspberry Pi Imager](https://www.raspberrypi.com/software/) for your computer, then launch it.

### 2. Prepare the microSD card

1. Insert the microSD card into your computer, using a card reader if needed.
2. Select Raspberry Pi Zero 2 W as the device and Raspberry Pi OS (64-bit) as the operating system. Use the desktop edition for the desktop autostart instructions below.
3. Choose the correct storage device. Writing the image erases this card.
4. Configure OS customisation before writing. The location and labels of these options depend on the Imager version.

### 3. Configure headless access

- Set a hostname, for example `rpi-gauge`.
- Enable SSH and configure your authentication method.
- Choose your own username and a strong, unique password. Do not use example or default credentials.
- Configure Wi-Fi with your SSID, password and region.
- Set your keyboard layout and timezone.

Save these settings so that you can access the Pi without a keyboard or monitor.

### 4. Flash the OS and boot

Write the image, safely remove the card, insert it into the Pi and connect power. Once it is online, connect using the username you configured:

```bash
ssh YOUR_USERNAME@rpi-gauge.local
```

### 5. Enable UART and update packages

From a local terminal or SSH session, open `sudo raspi-config`. Under the serial interface settings, disable the serial login console and enable serial port hardware. Reboot after changing these settings.

```bash
sudo apt update
sudo apt upgrade -y
```

### 6. Install Qt 6 and build tools

The original setup uses the broad Qt 6 package groups below. Package availability depends on your Raspberry Pi OS release.

```bash
sudo apt install git cmake wget build-essential
sudo apt install 'qt6-*' -y
sudo apt install 'qml6-module-*' -y
```

The project needs Qt Quick, QML, Quick Controls, SerialPort and Concurrent. Verify your tools:

```bash
qmake6 --version
cmake --version
```

### 7. Clone and build

```bash
cd ~
git clone https://github.com/Stackware-Ltd/RPM-Gauge.git
cd RPM-Gauge
cmake -S . -B build
cmake --build build
```

### 8. Run manually

Run from a graphical desktop session. Check the UART device on your Pi; the original setup used `ttyAMA0` for manual runs and `ttyS0` for autostart. Use the same verified device in both places. If `/dev/serial0` exists and points to the intended header UART, it can be used instead.

```bash
cd ~/RPM-Gauge/build
./RPM-Gauge --port /dev/serial0
```

If access is denied, check device permissions and your user's serial device group membership. On Raspberry Pi OS this is typically `dialout`; after adding your user, log out and back in:

```bash
sudo usermod -aG dialout "$USER"
```

### 9. Set up desktop autostart

```bash
mkdir -p ~/.config/autostart
nano ~/.config/autostart/rpm-gauge.desktop
```

Add the following, replacing `YOUR_USERNAME` with your actual username and setting the port to the one you verified. `Exec` needs an absolute path, not `~`.

```ini
[Desktop Entry]
Type=Application
Name=RPM Gauge
Comment=Launches the RPM Gauge Qt GUI
Exec=/home/YOUR_USERNAME/RPM-Gauge/build/RPM-Gauge --port /dev/serial0
Terminal=false
```

This starts the application when the graphical desktop session starts. For an unattended display, configure desktop login accordingly.

## Customising the gauge

Edit [assets/main.qml](assets/main.qml) and [RPMGauge.qml](assets/components/RPMGauge/RPMGauge.qml), then rebuild to update the embedded resources.

- **Maximum RPM:** set `maxRPM` in `assets/main.qml` (currently `11000`). Keep `minRPM` at `0`; the current needle mapping assumes a zero-based range. Tick labels are generated on startup.
- **Colours:** change `gaugeNeedle.color` and the label colours in `RPMGauge.qml`. Background and ring artwork lives in `assets/images/`.
- **Needle glow:** change `bottomGlow.source` to the included red, blue, purple or white glow SVG. Match the needle colour if desired.
- **Animated flares:** set `enableAnimation: true` in `assets/main.qml`. The needle has its own 500 ms rotation animation.
- **Fonts:** the `FontLoader` entries in `assets/main.qml` load bundled Barlow fonts. The readout and ticks use Barlow Condensed Bold.

## Fonts and licences

Barlow and Barlow Condensed by the Barlow Project Authors are distributed under the SIL Open Font License 1.1. The original, unmodified font files and licence texts are bundled in:

- [Barlow and OFL.txt](assets/fonts/barlow/OFL.txt), with Regular and Bold weights.
- [Barlow Condensed and OFL.txt](assets/fonts/barlow-condensed/OFL.txt), with Bold weight.

Source: [Barlow in Google Fonts](https://github.com/google/fonts/tree/main/ofl/barlow) and [Barlow Condensed in Google Fonts](https://github.com/google/fonts/tree/main/ofl/barlowcondensed). See [font provenance](assets/fonts/README.md) for checksums. These fonts do not provide an Arabic replacement; the gauge currently uses Latin text and digits.

Commercial DIN fonts are no longer bundled. The font licences are separate from the project's MIT licence. Qt and other external dependencies retain their own licences.

## Contributing

Issues and pull requests are welcome. Include your Pi model, OS, Qt version, display resolution, UART device and steps to reproduce a problem. For visual changes, include a screenshot and describe the RPM values used.

Keep changes focused, build the application and check the gauge at zero, mid-range and maximum RPM. Test serial input on hardware when possible and state any checks you could not perform. Use only redistributable assets with their licence notices. Please avoid em dashes and en dashes in project text.

## License

The project code is available under the [MIT License](LICENSE). Bundled fonts use SIL OFL 1.1 as described above.

## About Stackware

<p align="center">
  <a href="https://stackware.co.uk/services/hmi-modernisation/">
    <img src="https://raw.githubusercontent.com/Stackware-Ltd/.github/dev/assets/Banner%20Design.png" alt="Stackware: Qt and HMI development" width="1200">
  </a>
</p>

<p>
  <a href="https://stackware.co.uk">
    <img src="https://raw.githubusercontent.com/Stackware-Ltd/.github/dev/assets/Stackware%20Logo%20Transparent.png" alt="Stackware Ltd" width="240">
  </a>
</p>

[Stackware](https://stackware.co.uk) builds Qt applications, embedded interfaces and connected products. We help teams modernise existing HMIs and bring custom interfaces from concept to production.

**[Need a custom instrument cluster or HMI? Talk to us](https://stackware.co.uk/services/qt-application-development/).** Explore our [HMI modernisation services](https://stackware.co.uk/services/hmi-modernisation/).
