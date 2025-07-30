# Raspberry Pi Environment Setup Guide  
*For Qt-based RPM Gauge Project*

---

## 📦 Prerequisites: What You'll Need

Before setting up, make sure you have the following hardware and tools:

### ✅ Hardware
- Raspberry Pi (Recommended: **Raspberry Pi Zero 2 W** or **Raspberry Pi 4**)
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
   - **"Choose OS"** → Select **“Raspberry Pi OS (32-bit)”** under the "Raspberry Pi OS (Recommended)" section.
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
