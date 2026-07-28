# GPU Unlocker for POCO X6 Pro

[![Magisk](https://img.shields.io/badge/Magisk-24.0+-00B39B.svg)](https://github.com/topjohnwu/Magisk)
[![KernelSU](https://img.shields.io/badge/KernelSU-Supported-green)](https://github.com/tiann/KernelSU)
[![APatch](https://img.shields.io/badge/APatch-Supported-blue)](https://github.com/bmax121/APatch)
[![GitHub License](https://img.shields.io/github/license/ahmed-alnassif/GPU-Unlocker?logo=gnu)](/LICENSE)

Unlock the Mali-G615 MC6 GPU from 701 MHz to full 1.4 GHz on POCO X6 Pro HyperOS.

---

## 📱 Device Support

- **Device:** POCO X6 Pro (5G)
- **GPU:** Mali-G615 MC6
- **OS:** HyperOS
- **Root:** Magisk / KernelSU / APatch

---

## 🚀 Features

- 🔥 Unlock GPU to full 1.4 GHz
- 🔒 Toggle on/off via action button
- 🔄 Persistent state across reboots
- 🛡️ Watchdog reapplies if thermal re-locks
- 📊 Live status in module description
- ✅ Works on all root solutions

---

## 📊 Performance

| State | Max Frequency | Hashcat MD5 |
|-------|--------------|-------------|
| Stock | 701 MHz | ~795 MH/s |
| **Unlocked** | **1.4 GHz** | **~1575 MH/s** |

**That's ~98% more performance!** 🚀

---

## 📥 Installation

>[!Important]
>Use the module with [GKID Kernel](https://github.com/ahmed-alnassif/GKI-Duchamp)

1. Download the module ZIP
2. Install via Magisk Manager / KernelSU / APatch
3. Reboot

---

## 🔧 Usage

Tap the **Ation button** in the module card to toggle GPU unlock on/off.

---

## 📊 Status Display

The module description shows current state:

| State | Description |
|-------|-------------|
| **Locked** | [🔒 Locked - System managed] |
| **Unlocked** | [🔥 Unlocked - Full 1.4 GHz] |
| **Failed** | [❌ GPU interface not found] |

---

## 🛠️ How It Works

1. Removes GPU thermal lock (`cooling_device2/cur_state`)
2. Sets max frequency to 1.4 GHz
3. Watchdog checks every 5 seconds and reapplies if thermal re-locks

---

## 🧪 How to test?

```bash
su -c "cat /sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/max_freq"
```
You should see: `1400000000` or higher than `701000000`

---

>[!Warning]
>Disabling thermal throttling can cause overheating. Use responsibly and monitor device temperature.
