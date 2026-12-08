<p align="center">
  <img src="https://raw.githubusercontent.com/Stackware-Ltd/.github/dev/assets/Banner%20Design.png" alt="Stackware Ltd" width="1200">
</p>

<p align="left">
  <img src="https://raw.githubusercontent.com/Stackware-Ltd/.github/dev/assets/Stackware%20Logo%20Transparent.png" alt="Stackware Ltd" width="400">
</p>

**Custom software development company specialising in HMI modernisation, embedded interfaces, and connected products.**

We transform outdated HMIs into modern, premium interfaces, and build custom desktop, mobile, embedded, web and cloud applications. We work across manufacturing, medical, automotive, retail and enterprise, taking products from concept to production with one integrated team accountable throughout.
# Raspberry Pi Environment Setup Guide  
*For Qt-based RPM Gauge Project*

---

## 📦 Prerequisites: What You'll Need

Before setting up, make sure you have the following hardware and tools:

### ✅ Hardware
- Raspberry Pi (**Raspberry Pi Zero 2 W**)
- **microSD Card** (Minimum 16GB, Class 10 or UHS-I recommended)
- **microSD Card Reader** (built-in or external USB reader for your laptop)
- Power Supply for your Pi (official supply or equivalent)
- USB Keyboard and Mouse (optional, only for direct interaction)
- HDMI cable or adapter (mini HDMI for Pi Zero)
- Display monitor or 4" HDMI round display (Waveshare or similar)

### 💻 Software
- Raspberry Pi Imager:  
  [https://www.raspberrypi.com/software/](https://www.raspberrypi.com/software/)
- A reliable Internet connection
- Terminal (Linux/macOS) or PowerShell (Windows)

---

## 🧩 Step-by-Step Setup

### Step 1: Download Raspberry Pi Imager

1. Visit the official Raspberry Pi website:  
   👉 [https://www.raspberrypi.com/software/](https://www.raspberrypi.com/software/)
2. Download and install the version appropriate for your OS (Windows/macOS/Linux).
3. Launch the **Raspberry Pi Imager** after installation.

---

### Step 2: Prepare the SD Card

1. Insert your **microSD card** into your computer.  
   - If your laptop doesn’t have a microSD slot, use a USB card reader.
2. In **Raspberry Pi Imager**, click:
   - **"Choose OS"** → Select **“Raspberry Pi OS (64-bit)”** under the "Raspberry Pi OS (Recommended)" section.
3. Click **"Choose Storage"** and select the correct SD card from the list.
4. Before clicking "Write", configure the settings.

---

### Step 3: Advanced Settings (Headless Mode Setup)

Click the **gear ⚙️ icon** (bottom-right corner) or press `Ctrl + Shift + X` to open **advanced options**:

- ✅ **Set hostname** (e.g., `rpi-gauge`)
- ✅ **Enable SSH**  
  - Choose "Use password authentication"
- ✅ **Set username & password** (e.g., `pi` / `raspberry`)
- ✅ **Configure WiFi**  
  - Enter SSID, password, and region
- ✅ **Set locale settings** (keyboard layout, timezone)

Click "Save" to close this menu.

> 💡 These settings will allow you to boot the Raspberry Pi **headlessly** (no need for keyboard/mouse/monitor).

---

### Step 4: Flash the OS

- Click **"WRITE"**.
- The imager will erase and flash the selected OS.
- Once complete, remove and insert the SD card into your Raspberry Pi.

---

## 🚀 First Boot

- Power on your Raspberry Pi with the SD card inserted.
- If you enabled SSH, you can connect via:
  ```bash
  ssh pi@rpi-gauge.local
  ```


---

# Post-Boot Qt6 Libraries Installation Guide

This guide covers the installation of necessary Qt6 libraries and development tools on your Raspberry Pi after the initial OS setup and first boot. These libraries are essential to build and run the Qt-based RPM gauge application.

---

## Prerequisites

- Raspberry Pi is powered on and connected to the internet.
- You have terminal access to the Raspberry Pi (via SSH or directly).
- The Raspberry Pi OS is updated (recommended but not mandatory).
- Serial Port is enabled from configuration menu
- Serial Console is disabled from configuration menu

---

## Step 1: Update System Packages

Before installing new packages, ensure your system packages are up to date. Run the following commands in the terminal:

```bash
sudo apt update
sudo apt upgrade -y
```

---

## Step 2: Install Qt6 Core QML Modules

Install the essential Qt6 base development libraries and tools:

```bash
sudo apt install git cmake wget build-essential
sudo apt install qt6-* -y
sudo apt install qml6-module-* -y
```

---

## Step 3: Verify Installation

Check if Qt6 and tools installed correctly:

```bash
qmake --version
cmake --version
```

---

## Step 4: Download or Clone code from this repository

```bash
cd ~
git clone https://github.com/Stackware-Ltd/RPM-Gauge.git
```

---

## Step 5: Build project

```bash
cd ./RPM-Gauge
mkdir build && cd build
cmake ..
make
```

## Step 7: Setup Auto start

```bash
mkdir -p ~/.config/autostart
nano ~/.config/autostart/rpm-gauge.desktop
```
Specifically, add the following so that the application runs each time the RPi is booted up. Make sure Exec path is correct as per your directory

```bash
[Desktop Entry]
Type=Application
Name=RPM Gauge
Comment=Launches the RPM Gauge Qt GUI
Exec=/home/pi/RPM-Gauge/build/RPM-Gauge --port ttyS0
Terminal=false
```

## Step 7: Run Project Manually (Optional)

```bash
cd RPM-Gauge/build
./RPM-Gauge --port ttyAMA0
```
