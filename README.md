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

---

## Step 1: Update System Packages

Before installing new packages, ensure your system packages are up to date. Run the following commands in the terminal:

```bash
sudo apt update
sudo apt upgrade -y
```

---

## Step 2: Install Qt6 Core and Development Tools

Install the essential Qt6 base development libraries and tools:

```bash
sudo apt install qt6-base-dev qt6-base-dev-tools qt6-qmake cmake -y
```

---

## Step 3: Install QtQuick/QML Controls

QtQuick and QML modules provide the UI framework required for the RPM gauge interface:

```bash
sudo apt install qt6-declarative-dev qt6-declarative-dev-tools -y
sudo apt install qml6-module-qtquick-controls qml6-module-qtquick-controls2 -y
```

---

## Step 4: Install Multimedia Support (Optional but Recommended)

For audio/video handling support (if future features require it):

```bash
sudo apt install qml6-module-qtmultimedia libqt6multimedia6-dev -y
```

---

## Step 5: (Optional) Install GUI Designer Tools

If you want to visually design UI components (recommended if editing or expanding the UI):

```bash
sudo apt install qt6-tools-dev qt6-tools-dev-tools -y
```

---

## Step 6: Verify Installation

Check if Qt6 and tools installed correctly:

```bash
qmake --version
cmake --version
```



