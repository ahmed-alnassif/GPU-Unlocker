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
- ⚡ **Custom frequency support** - Set any available frequency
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

> [!Important]
> Use the module with [GKID Kernel](https://github.com/ahmed-alnassif/GKI-Duchamp)

1. Download the module ZIP
2. Install via Magisk Manager / KernelSU / APatch
3. Reboot

---

## 🔧 Usage

Tap the **Action button** in the module card to toggle GPU unlock on/off.

---

## ⚙️ Custom Frequency

You can set any available frequency by editing the `max_freq` file:

1. **View available frequencies:**
   ```bash
   su -c "cat /data/adb/modules/gpu_unlocker/available_frequencies"
   ```

2. **Set custom frequency (in Hz):**
   ```bash
   su -c "echo 1013000000 > /data/adb/modules/gpu_unlocker/max_freq"
   ```

> [!Note]
> - Frequency must be in **Hz** (e.g., `1013000000` = 1013 MHz)
> - Module validates your input against available frequencies
> - Invalid frequencies are automatically reset to default (1.4 GHz)
> - Changes take effect immediately

---

## 📊 Status Display

The module description shows current state:

| State | Description |
|-------|-------------|
| **Locked** | [🔒 Locked - System managed] |
| **Unlocked** | [🔥 Unlocked - Current Max Freq: 1013 MHz] |
| **Unlocked (Default)** | [🔥 Unlocked - Current Max Freq: 1400 MHz] |
| **Failed** | [❌ GPU interface not found] |

---

## 🛠️ How It Works

1. Removes GPU thermal lock (`cooling_device2/cur_state`)
2. Sets max frequency to user-defined or default 1.4 GHz
3. Validates frequency against available frequencies
4. Watchdog checks every 5 seconds and reapplies if thermal re-locks

---

## 🧪 How to test?

Check current max frequency:
```bash
su -c "cat /sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/max_freq"
```

Check your custom setting:
```bash
su -c "cat /data/adb/modules/gpu_unlocker/max_freq"
```

You should see: `1400000000` or your custom frequency

---

## ⚡ Available Frequencies

The GPU supports these frequencies (in Hz):
```bash
1400000000 1383000000 1367000000 1351000000 1335000000 1319000000 
1303000000 1287000000 1271000000 1255000000 1238000000 1222000000 
1206000000 1190000000 1174000000 1158000000 1142000000 1126000000 
1110000000 1093000000 1077000000 1061000000 1045000000 1029000000 
1013000000 997000000 981000000 965000000 948000000 932000000 
916000000 900000000 884000000 868000000 852000000 836000000 
820000000 800000000 780000000 760000000 740000000 720000000 
701000000 681000000 661000000 641000000 621000000 601000000 
582000000 562000000 542000000 522000000 502000000 483000000 
463000000 443000000 423000000 403000000 383000000 364000000 
344000000 324000000 304000000 284000000 265000000
```

---

> [!Warning]
> Disabling thermal throttling can cause overheating. Use responsibly and monitor device temperature. Higher frequencies may cause instability or damage.
