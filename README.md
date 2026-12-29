<div align="center">

# HP EliteBook x360 1030 G2 Hackintosh

### OpenCore EFI for macOS High Sierra 10.13 to Tahoe 26

Turn a 13.3" HP 2-in-1 laptop into a full stable touchscreen Mac, with auto-rotation, face unlock, Thunderbolt 3 hotplug, Intel Wi-Fi and Bluetooth and everything works!!

<img src="Resources/Device/hpelitebook1030g2.png" alt="HP EliteBook x360 1030 G2 convertible laptop running Hackintosh macOS" width="380">

![High Sierra](https://img.shields.io/badge/High_Sierra-10.13-6e7f80?style=for-the-badge&logo=apple)
![Mojave](https://img.shields.io/badge/Mojave-10.14-8a6d3b?style=for-the-badge&logo=apple)
![Catalina](https://img.shields.io/badge/Catalina-10.15-2e6f8e?style=for-the-badge&logo=apple)
![Big Sur](https://img.shields.io/badge/Big_Sur-11-1f5fbf?style=for-the-badge&logo=apple)
![Monterey](https://img.shields.io/badge/Monterey-12-7b3fa0?style=for-the-badge&logo=apple)
![Ventura](https://img.shields.io/badge/Ventura-13-d9731a?style=for-the-badge&logo=apple)
![Sonoma](https://img.shields.io/badge/Sonoma-14-3f8f4f?style=for-the-badge&logo=apple)
![Sequoia](https://img.shields.io/badge/Sequoia-15-b83b5e?style=for-the-badge&logo=apple)
![Tahoe](https://img.shields.io/badge/Tahoe-26-007aff?style=for-the-badge&logo=apple)

![Status](https://img.shields.io/badge/Status-Stable-success?style=flat-square)
![Bootloader](https://img.shields.io/badge/Bootloader-OpenCore-blue?style=flat-square)
![License](https://img.shields.io/badge/License-Apache_2.0-lightgrey?style=flat-square)

*Smooth in daily basic usage. Better than an actual 2020 MacBook Air.*

[Specs](#-specs) • [Status](#-what-works) • [BIOS](#%EF%B8%8F-bios-settings) • [Install](#-installation) • [Tweaks](#-post-install) • [HP-MacHelper](#-hp-machelper) • [Screenshots](#-screenshots) • [Credits](#-credits)

</div>

---

> [!CAUTION]
> **Back up your data first.** Installing macOS can erase your drive. You use this EFI at your own risk.

> [!IMPORTANT]
> **Replace the serial numbers in `config.plist`.** Generate your own [SMBIOS](#3-generate-your-smbios) before booting.

## 🔧 Specs

| Component | Details |
|:--|:--|
| 🧠 **CPU** | Intel Core i5-7200U / i7-7600U and related |
| 🎨 **Graphics** | Intel HD Graphics 620 |
| 🖥️ **Display** | 13.3" WACOM touchscreen IPS Display |
| 🖱️ **Trackpad** | AlpsAlpine Multitouch Trackpad |
| 📷 **Camera** | HP HD Camera + HP IR Camera |
| 🔊 **Audio** | Conexant CX8200 |
| 📶 **Wi-Fi / BT** | Intel Wireless AC 8265 / 8275 |
| 💾 **SSD** | SanDisk X400 (stock), Samsung 970 EVO Plus (my upgrade) |
| ⚡ **Thunderbolt** | JHL6340 Thunderbolt 3 (Alpine Ridge, C-step) |
| 🗂️ **Card reader** | Realtek RTS522A microSD |




## ✅ What works

| Category | Feature | Details | Status |
|:--|:--|:--|:--:|
| **Graphics** | iGPU acceleration | Intel HD 620 (2048 MB VRAM, up to 4096 MB) | ✅ |
| **Graphics** | Video decoding | Enhanced playback with VPXFixup | ✅ |
| **Graphics** | External display | HDMI 1.4, up to 144 Hz | ✅ |
| **Power** | CPU Turbo Boost | Full Turbo Boost support | ✅ |
| **Power** | Power management | Native CPU power management | ✅ |
| **Power** | Sleep and wake | Sleep, shutdown and restart | ✅ |
| **Power** | Battery | Accurate battery percentage | ✅ |
| **Wireless** | Wi-Fi | Native menu (AirportItlwm) | ✅ |
| **Wireless** | Bluetooth | Persists properly after sleep | ✅ |
| **Network** | Ethernet | Wired connection | ✅ |
| **Network** | USB tethering | Via USB | ✅ |
| **Continuity** | Handoff, AirPlay, AirDrop | Working | ✅ |
| **Continuity** | iPhone Mirroring, Instant Hotspot, Sidecar | Working | ✅ |
| **Input** | Keyboard | Built-in keyboard | ✅ |
| **Input** | Function keys | Brightness and volume | ✅ |
| **Input** | Mute LEDs | Volume mute light, mic mute toggle with light ([HP-MacHelper](#-hp-machelper)) | ✅ |
| **Input** | Side buttons | Physical volume buttons | ✅ |
| **Input** | Wireless LED | F11 wireless light | ✅ |
| **Input** | Trackpad | Native gestures (all 14) | ✅ |
| **Input** | Touchscreen | Multi-touch gestures | ✅ |
| **Audio** | Speakers | All 4 of 4 speakers, with volume boost | ✅ |
| **Audio** | Headphone jack | 3.5 mm | ✅ |
| **Audio** | Microphone | Built-in mic | ✅ |
| **Ports** | USB-A | Standard USB ports | ✅ |
| **Ports** | USB-C / Thunderbolt 3 | Data and [hotplug](#-thunderbolt-3-hotplug) | ✅ |
| **Ports** | SD card reader | microSD | ✅ |
| **Ports** | Smart card slot | Working | ✅ |
| **Camera** | HD camera | Built-in webcam (IR shows as a second camera) | ✅ |
| **2-in-1** | Auto-rotation | Smooth rotate and rotation lock (macOS 13 and 26) | ✅ |
| **Security** | IR face unlock | Through HP-MacHelper (macOS 13+) | ✅ |
| **Extras** | Apple Maps 3D | 3D globe (AdvancedMap) | ✅ |

### ❌ What doesn't

| Feature | Why |
|:--|:--|
| Fingerprint scanner (Synaptics) | No macOS driver |
| ~~Auto-rotation~~ | Now works with [HP-MacHelper](#-hp-machelper) |
| ~~IR face unlock~~ | Now works with [HP-MacHelper](#-hp-machelper) |

**🧪 Not tested:** SIM / WWAN (I don't have a card).

## 🧩 HP-MacHelper

My companion menu bar app, [**HP-MacHelper**](https://github.com/SameerAlSahab/HP-MacHelper), brings the 2-in-1 features to macOS.

<div align="center">
<img src="Resources/HP-App/app1.png" alt="HP-MacHelper menu: auto-rotate, rotation lock, mic mute and HP speaker power" width="330"> <img src="Resources/HP-App/app2.png" alt="HP-MacHelper settings: DIY auto brightness, mic mute shortcut and HP Face Unlock" width="330">
</div>

| Feature | What it does |
|:--|:--|
| 🔄 **Auto-rotate** | Rotates the screen with the laptop, with rotation lock |
| 💡 **DIY Auto Brightness** | This laptop has no ALS sensor, so the camera measures the light and adjusts brightness smoothly |
| 🎙️ **Mic mute** | Menu item or custom shortcut, with indicator light |
| 🔊 **HP Speaker Power** | Applies the amp settings from HP's Windows preset (off by default) |
| 🙂 **Face Unlock** | Unlocks with the IR camera |

### Install

1. Get the latest build from the [HP-MacHelper repository](https://github.com/SameerAlSahab/HP-MacHelper): open **Actions**, pick the newest successful **Build** run and download the `HP-MacHelper` artifact (GitHub sign-in required).
2. Unzip it, open `HP-MacHelper.dmg` and drag the app to **Applications**.
3. Launch it, then enable **Start at Login**.
4. For auto brightness, open **Settings**, tick **DIY Auto Brightness** and choose **HP HD Camera**.

The EFI already includes `IntelISH.kext` and the `alcverbs=1` boot argument the app relies on.

> [!WARNING]
> **Face Unlock is a convenience, not Apple's Face ID.** It saves your login password in the Keychain and types it at the lock screen when it recognises your face. It needs Accessibility permission. Leave it off if the laptop holds sensitive data.
>
> `alcverbs=1` also lets any local program send commands to the audio codec.

<div align="center">
<img src="Resources/HP-App/smooth_rotate.png" alt="macOS rotated to portrait mode on HP EliteBook x360 1030 G2 Hackintosh" width="300">
<br><em>Portrait mode on macOS</em>
</div>

## ⚡ Thunderbolt 3 hotplug

The JHL6340 controller is brought up by `SSDT-TB3HP`, and macOS lists the bus at up to 40 Gb/s. The SSDT is still marked experimental in its source.

<div align="center">
<img src="Resources/thunderbolt/thunderbolt-hotplug.png" alt="macOS System Information showing the Thunderbolt 3 bus at up to 40 Gb/s on a Hackintosh laptop" width="600">
</div>

## ⚙️ BIOS settings

> [!WARNING]
> Dual booting with BitLocker? **Save your recovery key or suspend BitLocker** before changing TPM or Secure Boot, or Windows may lock you out.

- [ ] **TPM**: Disabled
- [ ] **Secure Boot**: Disabled
- [ ] **Legacy Boot**: Disabled
- [ ] **Intel SGX**: Disabled
- [ ] **Integrated GPU memory**: 64 MB or higher
- [ ] **Fast Boot**: Off
- [ ] **WLAN, Bluetooth, Touchscreen**: Enabled
- [ ] **Fast Charge**: Either setting is fine
- [ ] **Deep Sleep**: Optional

## 📦 Installation


### 1. Get the EFI

```bash
git clone https://github.com/SameerAlSahab/HP-Elitebook-1030-G2-X360-Hackingtosh-EFI
```

### 2. Make the USB installer

Use a **16 GB or larger** drive. Create a macOS installer using the [Dortania guide](https://dortania.github.io/OpenCore-Install-Guide/installer-guide/), then copy the `EFI` folder to the USB's EFI partition.

### 3. Generate your SMBIOS

| macOS version | SMBIOS model |
|:--|:--|
| High Sierra → Ventura | `MacBookPro14,1` |
| Sonoma | `MacBookPro15,2` |
| Sequoia, Tahoe | `MacBookPro16,2` |

<details>
<summary><b>📖 Step by step with OCAuxiliaryTools (click to open)</b></summary>

<br>

1. Download [OCAuxiliaryTools](https://github.com/ic005k/OCAuxiliaryTools/releases) and open `EFI/OC/config.plist` from the USB.
2. Go to **PlatformInfo → Generic**.
3. Pick the model from the table above.
4. Generate. This fills in the serial number, board serial (MLB) and SmUUID.
5. Check that **ROM** is set. Your network adapter's MAC address is the usual choice.
6. Enter the serial on [Apple's coverage checker](https://checkcoverage.apple.com). It should **not** match a real Mac. If it does, generate again.
7. Save.

</details>

> [!WARNING]
> iMessage, FaceTime and other Apple services depend on a unique, unused serial. Never share yours or copy someone else's.

### 4. Install macOS

- [ ] Boot from the USB (press **F9** at startup)
- [ ] In Disk Utility, format the target as **APFS** with **GUID Partition Map**
- [ ] Install macOS, choosing the installer in the boot menu after each restart
- [ ] Copy the `EFI` folder to the SSD's EFI partition so it boots without the USB

## 🎛 Post-install

> [!NOTE]
> Audio, Wi-Fi, Bluetooth and the iGPU work out of the box in every MacOS. **OCLP is not needed even in Tahoe**, except that **Tahoe may need it for iServices**.

> [!IMPORTANT]
> **Do not swap the audio kexts.** This EFI uses my slimmed, modded AppleALC for volume boost, 4/4 speakers and the mic and volume mute indicators.

<details>
<summary><b>📶 Switch to itlwm + HeliPort (optional)</b></summary>

<br>

The EFI uses my slimmed, custom AirportItlwm builds for the 8265/8275, with no root patches needed. To use `itlwm` instead:

1. In `config.plist → Kernel → Add`, disable **all** `AirportItlwm_*` entries.
2. Enable `itlwm.kext`.
3. Install [HeliPort](https://github.com/OpenIntelWireless/HeliPort/releases) to join networks.

Apple wireless features that rely on native Wi-Fi may stop working with itlwm.

</details>

<details>
<summary><b>🔓 Disable Gatekeeper (optional)</b></summary>

<br>

> [!CAUTION]
> This removes a real security protection. For a single blocked app, use **System Settings → Privacy & Security → Open Anyway** instead.

```bash
sudo spctl --master-disable
```

On **Sequoia and Tahoe**, then open **System Settings → Privacy & Security** and select **Anywhere**. If the command is rejected, try `sudo spctl --global-disable`.

</details>

<details>
<summary><b>🔋 Sleep and hibernation tuning (optional)</b></summary>

<br>

> [!WARNING]
> These settings sleep the Mac after **1 minute** idle and write memory to disk, so waking is slower. Use `hibernatemode 3` if you don't want hibernation, and raise `sleep` if 1 minute is too short.

```bash
# Hibernate: save RAM to disk and power it off
sudo pmset -a hibernatemode 25
sudo pmset -a standby 1

# Delay before standby: 15 minutes
sudo pmset -a standbydelayhigh 900
sudo pmset -a standbydelaylow 900

# Timers, in minutes
sudo pmset -a displaysleep 10
sudo pmset -a disksleep 10
sudo pmset -a sleep 1

# Reduce unwanted wakes
sudo pmset -a powernap 0
sudo pmset -a tcpkeepalive 0   # also affects Find My while asleep
sudo pmset -a proximitywake 0
sudo pmset -a ttyskeepawake 0
sudo pmset -a womp 0
```

**Test:** run `pmset sleepnow`, wait 30 seconds, then press a key. To undo everything: `sudo pmset restoredefaults`.

</details>

<details>
<summary><b>🕒 Fix Windows clock when dual booting</b></summary>

<br>

Run in Command Prompt **as Administrator**, then sync the time in Windows settings:

```bat
reg add "HKLM\System\CurrentControlSet\Control\TimeZoneInformation" /v RealTimeIsUniversal /d 1 /t REG_DWORD /f
```

</details>

<details>
<summary><b>👆 Tap to click and scroll direction (optional)</b></summary>

<br>

Used to Windows or Linux? By default, MacOS needs a hard press on the trackpad to click. Go to **System Settings (or Preferences) → Trackpad** to enable **Tap to click** and change **Natural scrolling**.

</details>

## 📸 Screenshots

<details open>
<summary><b>Tahoe 26</b></summary>
<br>
<img src="Resources/Screenshots/Tahoe.png" alt="Tahoe" width="49%"> <img src="Resources/Screenshots/Tahoe2.png" alt="Tahoe, second view" width="49%">
</details>

<details>
<summary><b>Sequoia 15</b></summary>
<br>
<img src="Resources/Screenshots/sequioa.png" alt="Sequoia" width="90%">
</details>

<details>
<summary><b>Sonoma 14</b></summary>
<br>
<img src="Resources/Screenshots/sonoma.png" alt="Sonoma" width="90%">
</details>

<details>
<summary><b>Ventura 13</b></summary>
<br>
<img src="Resources/Screenshots/ventura.png" alt="Ventura" width="49%"> <img src="Resources/Screenshots/Ventura1.png" alt="Ventura, second view" width="49%">
</details>

<details>
<summary><b>Monterey 12</b></summary>
<br>
<img src="Resources/Screenshots/Moneterey1.png" alt="Monterey" width="90%">
</details>

> 🙈 **Big Sur, Catalina, Mojave and High Sierra:** tested and working, but I forgot to take screenshots. Running one of them on this laptop? **Send me yours** through an [issue](https://github.com/SameerAlSahab/HP-Elitebook-1030-G2-X360-Hackingtosh-EFI/issues) or pull request!

## 🐞 Issues

I haven't found any. If you do, [open an issue](https://github.com/SameerAlSahab/HP-Elitebook-1030-G2-X360-Hackingtosh-EFI/issues) with your macOS version, CPU and what happened. **Remove your serials** from any config or log you attach.

## 🏆 Credits
 
<div align="center">
 
**Built on the work of these developers ❤️**
 
</div>
 
| Developer | Contribution |
|:--|:--|
| [**Apple**](https://www.apple.com) | macOS |
| [**yjmd2222**](https://github.com/yjmd2222/IntelISH) · Zhen-zen | IntelISH and YogaSMC rotation code (basis of HP-MacHelper) |
| **Glance** | Face unlock animations and models |
| [**Acidanthera**](https://github.com/acidanthera) | [OpenCore](https://github.com/acidanthera/OpenCorePkg), [Lilu](https://github.com/acidanthera/Lilu), [VirtualSMC](https://github.com/acidanthera/VirtualSMC), [WhateverGreen](https://github.com/acidanthera/WhateverGreen), [AppleALC](https://github.com/acidanthera/AppleALC), [VoodooPS2](https://github.com/acidanthera/VoodooPS2), [VoodooInput](https://github.com/acidanthera/VoodooInput), [BrightnessKeys](https://github.com/acidanthera/BrightnessKeys), [CPUFriend](https://github.com/acidanthera/CPUFriend), [CpuTscSync](https://github.com/acidanthera/CpuTscSync), [FeatureUnlock](https://github.com/acidanthera/FeatureUnlock), [HibernationFixup](https://github.com/acidanthera/HibernationFixup), [IntelMausi](https://github.com/acidanthera/IntelMausi), [NVMeFix](https://github.com/acidanthera/NVMeFix), [RestrictEvents](https://github.com/acidanthera/RestrictEvents), [RTCMemoryFixup](https://github.com/acidanthera/RTCMemoryFixup), [OcBinaryData](https://github.com/acidanthera/OcBinaryData) |
| [**OpenIntelWireless**](https://github.com/OpenIntelWireless) · zxystd | [itlwm](https://github.com/OpenIntelWireless/itlwm), [IntelBluetoothFirmware](https://github.com/OpenIntelWireless/IntelBluetoothFirmware), [HeliPort](https://github.com/OpenIntelWireless/HeliPort) |
| [**retropineaple**](https://github.com/retropineaple/ForbiddenItlwm) | ForbiddenItlwm |
| [**Ersiter**](https://github.com/Ersiter/Eric-AirportItlwm) | Eric-AirportItlwm |
| [**VoodooI2C team**](https://github.com/VoodooI2C/VoodooI2C) | VoodooI2C, HID, GPIO |
| [**blankmac**](https://github.com/blankmac/AlpsHID) | AlpsHID |
| [**laobamac**](https://github.com/laobamac/SimpleHDA) | SimpleHDA |
| [**medkintos**](https://github.com/medkintos/VPXFixUp) | VPXFixup |
| [**notjosh**](https://github.com/notjosh/AdvancedMap) · narcyzzo | AdvancedMap |
| [**1Revenger1**](https://github.com/1Revenger1/ECEnabler) | ECEnabler |
| [**0xFireWolf**](https://github.com/0xFireWolf/RealtekCardReader) | RealtekCardReader and Friend |
| [**RehabMan**](https://github.com/RehabMan) | USBInjectAll, XHCI-unsupported, HPFanReset, ACPI techniques |
| [**sicreative**](https://github.com/sicreative/VoltageShift) | VoltageShift |
| [**Joshua Wise**](https://github.com/jwise/HoRNDIS) | HoRNDIS |
| [**blackosx**](https://github.com/blackosx) | BsxM1 picker icons |
| [**ic005k**](https://github.com/ic005k/OCAuxiliaryTools) | OCAuxiliaryTools |
| [**Dortania**](https://dortania.github.io/OpenCore-Install-Guide/) | Guides and SSDT references |
| [**CorpNewt**](https://github.com/corpnewt) · [**benbaker76**](https://github.com/benbaker76/Hackintool) | GenSMBIOS, USBMap, ProperTree, Hackintool |
 
…and every other developer building for the Hackintosh community.

---

<div align="center">

### Maintained by [Sameer Al Sahab](https://github.com/SameerAlSahab) 🇧🇩

⭐ **Star the repo if it helped you!**

<sub>HP EliteBook x360 1030 G2 Hackintosh · OpenCore EFI · macOS Tahoe, Sequoia, Sonoma, Ventura · Intel Kaby Lake HD 620 · 2-in-1 touchscreen laptop Hackintosh</sub>

</div>