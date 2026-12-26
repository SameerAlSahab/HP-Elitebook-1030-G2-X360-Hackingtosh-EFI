<div align="center">

<img src="Resources/Device/hpelitebook1030g2.png" alt="HP EliteBook 1030 G2" width="420">

# HP EliteBook 1030 G2 · OpenCore

### ✦ Monterey → Tahoe on a 13" business convertible ✦

![Monterey](https://img.shields.io/badge/Monterey-12.7.6-7b2cbf?style=for-the-badge&logo=apple&logoColor=white)
![Ventura](https://img.shields.io/badge/Ventura-13.7.8-e85d04?style=for-the-badge&logo=apple&logoColor=white)
![Sonoma](https://img.shields.io/badge/Sonoma-14.8.9-2d6a4f?style=for-the-badge&logo=apple&logoColor=white)
![Sequoia](https://img.shields.io/badge/Sequoia-15-0077b6?style=for-the-badge&logo=apple&logoColor=white)
![Tahoe](https://img.shields.io/badge/Tahoe-26.7.5-d6336c?style=for-the-badge&logo=apple&logoColor=white)

[**Specs**](#-specs) · [**Status**](#-status) · [**Gallery**](#-gallery) · [**Install**](#-install) · [**SMBIOS**](#-make-your-own-smbios) · [**EFI**](#-efi-directory) · [**Kexts**](#-kexts) · [**Fixes**](#-troubleshooting) · [**Credits**](#-credits)

</div>

---

> [!CAUTION]
> **This EFI will not work as downloaded.** The SMBIOS fields in `config.plist` are placeholders on purpose. [Generate your own](#-make-your-own-smbios) before the first boot.

> [!WARNING]
> Use it at your own risk. Back up your data, keep a working OpenCore USB stick, and test from USB before you touch the internal EFI partition.

## 💻 Specs

| Part | Hardware |
|:--|:--|
| 🖥️ **Model** | HP EliteBook 1030 G2 |
| 🧠 **CPU** | Intel Core i5-7200U (Kaby Lake, 2C/4T) |
| 🎨 **GPU** | Intel HD Graphics 620 |
| 🧮 **RAM** | 8 GB 2133 MHz |
| 📶 **Wi-Fi / BT** | Intel Wireless 8265 |
| ⚡ **Thunderbolt** | Intel JHL6340 (Alpine Ridge) |
| 💾 **Card reader** | Realtek RTS522A |
| 🔊 **Audio** | Intel HD Audio, `layout-id 3` |
| 🖱️ **Touchpad** | ALPS over I2C |

> [!NOTE]
> A different CPU, Wi-Fi card or touchpad variant needs different settings. Check yours before copying anything.

## ✅ Status

**Confirmed**

- [x] Boots Monterey, Ventura, Sonoma, Sequoia and Tahoe
- [x] Intel HD 620 with 2048 MB
- [x] External display (2560×1440, extended)
- [x] Wi-Fi
- [x] Thunderbolt 3 port

**Configured, not yet verified**

- [ ] Speakers, mic and headphone jack
- [ ] Bluetooth
- [ ] Touchpad gestures and touchscreen
- [ ] Brightness keys and backlight
- [ ] Battery percentage
- [ ] SD card reader
- [ ] Sidecar, AirPlay, Universal Control

**Known issues**

| Issue | Details |
|:--|:--|
| 🐢 Lag after wake | Apps that were already open can lag until you quit and reopen them |
| 🔋 Turbo on battery | With an aftermarket battery, the HP BIOS can grey out *Turbo Boost on DC*, so the CPU stays slower unplugged |
| 🔌 Thunderbolt listing | Hackintool shows the controller only while a device is plugged in |

## 📸 Gallery

<table>
<tr>
<td align="center"><img src="Resources/Screenshots/Tahoe.png" width="420"><br><b>Tahoe</b></td>
<td align="center"><img src="Resources/Screenshots/Tahoe2.png" width="420"><br><b>Tahoe · external display</b></td>
</tr>
<tr>
<td align="center"><img src="Resources/Screenshots/sequioa.png" width="420"><br><b>Sequoia</b></td>
<td align="center"><img src="Resources/Screenshots/sonoma.png" width="420"><br><b>Sonoma</b></td>
</tr>
</table>

<details>
<summary><b>🖼️ Ventura and Monterey</b></summary>
<br>
<table>
<tr>
<td align="center"><img src="Resources/Screenshots/ventura.png" width="420"><br><b>Ventura</b></td>
<td align="center"><img src="Resources/Screenshots/Ventura1.png" width="420"><br><b>Ventura · dark</b></td>
</tr>
<tr>
<td align="center" colspan="2"><img src="Resources/Screenshots/Moneterey1.png" width="420"><br><b>Monterey</b></td>
</tr>
</table>
</details>

## 🚀 Install

```mermaid
flowchart LR
    A[BIOS setup] --> B[macOS USB] --> C[Your SMBIOS] --> D[Boot from USB] --> E[Install] --> F[Copy EFI to disk]
```

<details>
<summary><b>① BIOS settings</b> (press <kbd>F10</kbd> at power on)</summary>
<br>

These follow the usual OpenCore laptop advice. Names differ between BIOS versions.

| Setting | Value |
|:--|:--:|
| Secure Boot | ❌ Disabled |
| Fast Boot | ❌ Disabled |
| Legacy / CSM boot | ❌ Disabled |
| UEFI boot | ✅ Enabled |
| SATA mode | AHCI |

CFG Lock stays locked on this setup; `AppleXcpmCfgLock` handles it.

</details>

<details>
<summary><b>② Create the installer</b></summary>
<br>

1. Follow the [Dortania installer guide](https://dortania.github.io/OpenCore-Install-Guide/installer-guide/) to make a macOS USB stick.
2. Copy the `EFI` folder to the USB stick's EFI partition.
3. In `config.plist`, set `Misc → Boot → ShowPicker` to `true` so you can see the boot menu.

</details>

<details>
<summary><b>③ Boot and install</b></summary>
<br>

1. Press <kbd>F9</kbd> at power on and choose the USB stick.
2. In the picker, choose **Reset NVRAM** once (press <kbd>Space</kbd> if it is hidden).
3. Boot the macOS installer, format the target disk as **APFS / GUID**, and install.
4. After it works, copy `EFI` to the internal disk's EFI partition.

</details>

## 🪪 Make your own SMBIOS

Use [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS) with model **`MacBookPro16,2`**, then fill these fields under `PlatformInfo → Generic`:

| Key in `config.plist` | Placeholder | Put here |
|:--|:--|:--|
| `SystemProductName` | `CHANGE_ME_MODEL` | `MacBookPro16,2` |
| `SystemSerialNumber` | `CHANGE_ME_SERIAL` | GenSMBIOS **Serial** |
| `MLB` | `CHANGE_ME_MLB` | GenSMBIOS **Board Serial** |
| `SystemUUID` | all zeros | GenSMBIOS **SmUUID** |
| `ROM` | `11 22 33 44 55 66` | Your network card's MAC address |

- [ ] Model set
- [ ] Serial, MLB and UUID generated
- [ ] ROM replaced
- [ ] Serial checked on Apple's coverage page (it should **not** belong to a real Mac)

> [!IMPORTANT]
> `USBPorts.kext` and `CPUFriendDataProvider.kext` are made for one Mac model. If you pick another model, rebuild both, or USB ports and power management can break.

> [!CAUTION]
> Never share your filled-in `config.plist` or screenshots showing your serial. Bad or shared serials can get your Apple Account locked out of iMessage and FaceTime.

## 📂 EFI directory

<details open>
<summary><b>Layout expected by <code>config.plist</code></b></summary>

```text
EFI
├── BOOT
│   └── BOOTx64.efi
└── OC
    ├── OpenCore.efi
    ├── config.plist
    ├── ACPI
    │   ├── SSDT-AC.aml            SSDT-ALS0.aml        SSDT-AWAC.aml
    │   ├── SSDT-EC-USBX_Laptop.aml                     SSDT-GPRW.aml
    │   ├── SSDT-HP-PS2.aml        SSDT-HP-VBTN.aml     SSDT-HPETOFF.aml
    │   ├── SSDT-IRCM.aml          SSDT-MCHCSBUS.aml    SSDT-PLUG.aml
    │   ├── SSDT-PNLF.aml          SSDT-PTSWAK.aml      SSDT-RHUB.aml
    │   ├── SSDT-SRAM.aml          SSDT-XOSI.aml
    │   └── (off) SSDT-TABLET.aml  SSDT-TB3.aml         SSDT-UIAC.aml
    ├── Drivers
    │   ├── OpenRuntime.efi        HfsPlus.efi          AudioDxe.efi
    │   └── OpenCanopy.efi         ResetNvramEntry.efi  HPFanReset.efi
    ├── Kexts                      (see table below)
    ├── Resources                  (OpenCanopy theme: blackosx/BsxM1)
    └── Tools
        └── OpenShell.efi          (disabled)
```

</details>

## 🧩 Kexts

OpenCore loads them in the order set in `config.plist`. **Keep Lilu first.**

<details>
<summary><b>⚙️ Core, power and sensors</b></summary>

| Kext | Version | Job |
|:--|:--:|:--|
| Lilu | 1.7.3 | Patching engine for plugins |
| VirtualSMC | 1.3.8 | SMC emulation, required |
| SMCBatteryManager · SMCProcessor · SMCSuperIO | 1.3.8 | Battery, CPU and fan sensors |
| ECEnabler | 1.0.6 | Reads large EC fields |
| CPUFriend + DataProvider | 1.2.9 | CPU power data |
| CpuTscSync | 1.1.0 | TSC sync |
| HibernationFixup | 1.5.2 | Hibernation and wake |
| RTCMemoryFixup | 1.0.7 | Protects CMOS regions |
| VoltageShift | 1.24 | Undervolt and power limit tool |
| RestrictEvents | 1.1.3 | macOS checks and notices |

</details>

<details>
<summary><b>🎨 Graphics, audio and media</b></summary>

| Kext | Version | Job |
|:--|:--:|:--|
| WhateverGreen | 1.7.2 | Graphics patches |
| VPXFixup | 1.0.1 | VP9 / HEVC decoding, Sonoma+ |
| AppleALC | 1.9.8 | Audio codec |
| SimpleHDA | 1.0.3 | Restores AppleHDA audio on Tahoe |
| FeatureUnlock | 1.1.5 | Sidecar, Night Shift, AirPlay |
| AdvancedMap | 5.0.0 | Maps 3D globe (may need a dGPU) |

</details>

<details>
<summary><b>⌨️ Input</b></summary>

| Kext | Version | Job |
|:--|:--:|:--|
| VoodooPS2Controller | 2.3.5 | Keyboard |
| BrightnessKeys | 1.0.3 | Brightness hotkeys |
| VoodooI2C (+ GPIO, Services, Input) | 2.6.5 | I2C bus and gestures |
| VoodooI2CHID | — | I2C HID devices |
| AlpsHID | 1.0.0d1 | ALPS touchpad |

</details>

<details>
<summary><b>📶 Network, USB and storage</b></summary>

| Kext | macOS | Job |
|:--|:--|:--|
| AirportItlwm (one per release) | High Sierra → Tahoe | Intel Wi-Fi |
| itlwm *(off)* | Any | Alternative Wi-Fi, use with HeliPort |
| IntelBluetoothFirmware + Injector | ≤ Big Sur | Bluetooth |
| IntelBTUnified | Monterey+ | Bluetooth |
| BTLEAdvFixup *(off)* | Sequoia+ | AirDrop helper |
| IntelMausi | Any | Intel Ethernet |
| USBPorts | Any | USB port map |
| XHCI-unsupported | Any | USB 3 support |
| USBInjectAll *(off)* | Any | Port mapping only |
| HoRNDIS | Any | Android USB tethering |
| NVMeFix | Any | NVMe power management |
| RealtekCardReader + Friend | Any | SD card reader |

`IntelCPUMonitor` is included but disabled. High Sierra to Big Sur entries exist in the config but are untested here.

</details>

> [!WARNING]
> Do not run `itlwm` and `AirportItlwm` together. Each `AirportItlwm` file matches one macOS range, so do not swap in another build without checking it.

## 🔧 Config notes

<details>
<summary><b>Boot arguments</b></summary>

`ps2rst=1 keepsyms=1 -no_compat_check shdaid=3 darkwake=0`

| Argument | Purpose |
|:--|:--|
| `ps2rst=1` | PS/2 controller reset behaviour |
| `keepsyms=1` | Readable kernel panic logs |
| `-no_compat_check` | Skips the Mac model check |
| `shdaid=3` | Audio layout for SimpleHDA |
| `darkwake=0` | Disables dark wake |

Add `-v` for verbose boot when debugging.

</details>

<details>
<summary><b>Security and boot picker</b></summary>

| Setting | Value |
|:--|:--|
| SIP (`csr-active-config`) | `00000000` (enabled) |
| `SecureBootModel` | `Disabled` |
| `ScanPolicy` | `0` |
| `Vault` | `Optional` |
| Picker | External (OpenCanopy), hidden by default |

</details>

> [!CAUTION]
> **Undervolting and power limits:** wrong `VoltageShift` values can freeze the laptop, corrupt data or overheat it. Change in small steps and stress test.

## 🩺 Troubleshooting

<details>
<summary><b>Black screen or stuck at boot</b></summary>

Add `-v` to boot arguments, reset NVRAM, and check that all SMBIOS placeholders are replaced.

</details>

<details>
<summary><b>No audio on Tahoe</b></summary>

Check the order: Lilu → AppleALC → SimpleHDA. Tahoe removed AppleHDA, so AppleALC alone is not enough.

</details>

<details>
<summary><b>USB or Bluetooth missing</b></summary>

Confirm `SystemProductName` matches the model inside `USBPorts.kext`, or make your own map with [USBMap](https://github.com/corpnewt/USBMap).

</details>

<details>
<summary><b>Black screen after wake</b></summary>

Keep the `ReservedMemory` entry and `HibernationFixup` enabled.

</details>

## 🏆 Credits

None of this exists without these developers. ❤️

| Developer / team | Work used here |
|:--|:--|
| [Acidanthera](https://github.com/acidanthera) | [OpenCore](https://github.com/acidanthera/OpenCorePkg), [Lilu](https://github.com/acidanthera/Lilu), [VirtualSMC](https://github.com/acidanthera/VirtualSMC), [WhateverGreen](https://github.com/acidanthera/WhateverGreen), [AppleALC](https://github.com/acidanthera/AppleALC), [VoodooPS2](https://github.com/acidanthera/VoodooPS2), [VoodooInput](https://github.com/acidanthera/VoodooInput), [BrightnessKeys](https://github.com/acidanthera/BrightnessKeys), [CPUFriend](https://github.com/acidanthera/CPUFriend), [CpuTscSync](https://github.com/acidanthera/CpuTscSync), [FeatureUnlock](https://github.com/acidanthera/FeatureUnlock), [HibernationFixup](https://github.com/acidanthera/HibernationFixup), [IntelMausi](https://github.com/acidanthera/IntelMausi), [NVMeFix](https://github.com/acidanthera/NVMeFix), [RestrictEvents](https://github.com/acidanthera/RestrictEvents), [RTCMemoryFixup](https://github.com/acidanthera/RTCMemoryFixup), [OcBinaryData](https://github.com/acidanthera/OcBinaryData) (HfsPlus, themes) |
| [OpenIntelWireless](https://github.com/OpenIntelWireless) · zxystd | [itlwm / AirportItlwm](https://github.com/OpenIntelWireless/itlwm), [IntelBluetoothFirmware](https://github.com/OpenIntelWireless/IntelBluetoothFirmware) |
| [retropineaple](https://github.com/retropineaple/ForbiddenItlwm) | ForbiddenItlwm |
| [Ersiter](https://github.com/Ersiter/Eric-AirportItlwm) | Eric-AirportItlwm |
| [VoodooI2C team](https://github.com/VoodooI2C/VoodooI2C) | VoodooI2C, VoodooI2CHID, VoodooGPIO |
| [blankmac](https://github.com/blankmac/AlpsHID) | AlpsHID |
| [laobamac](https://github.com/laobamac/SimpleHDA) | SimpleHDA |
| [medkintos](https://github.com/medkintos/VPXFixUp) | VPXFixup |
| [notjosh](https://github.com/notjosh/AdvancedMap) · narcyzzo | AdvancedMap |
| [1Revenger1](https://github.com/1Revenger1/ECEnabler) | ECEnabler |
| [0xFireWolf](https://github.com/0xFireWolf/RealtekCardReader) | RealtekCardReader, [Friend](https://github.com/0xFireWolf/RealtekCardReaderFriend) |
| [RehabMan](https://github.com/RehabMan) | [USBInjectAll, XHCI-unsupported](https://github.com/RehabMan/OS-X-USB-Inject-All), [HPFanReset](https://github.com/RehabMan/HP-ProBook-4x30s-Fan-Reset), ACPI techniques |
| [sicreative](https://github.com/sicreative/VoltageShift) | VoltageShift |
| [jwise](https://github.com/jwise/HoRNDIS) | HoRNDIS |
| [blackosx](https://github.com/blackosx) | BsxM1 picker icons |
| [Dortania](https://dortania.github.io/OpenCore-Install-Guide/) | Install guide and SSDT references |
| [corpnewt](https://github.com/corpnewt) · [benbaker76](https://github.com/benbaker76/Hackintool) | GenSMBIOS, USBMap, ProperTree, Hackintool |

Authors of `IntelBTUnified`, `BTLEAdvFixup`, `IntelCPUMonitor` and some HP-specific SSDTs are not listed yet. If one is yours, open an issue and you will be credited.

---

<div align="center">

**Maintained by [Sameer Al Sahab](https://github.com/SameerAlSahab)** · Dhaka 🇧🇩

⭐ Star the repo if it brought your EliteBook back to life.

<sub>Not affiliated with Apple or HP. macOS is a trademark of Apple Inc.</sub>

</div>
