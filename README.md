# HP-Elitebook-1030-G2-X360-Hackingtosh-EFI
HP Elitebook 1030 G2 X360-Hackingtosh [SUCCESS] 
Smooth Performance [Better compared with Macbook Air 2020]

# Laptop Specs
- Processor - Core i5-7200U / i7-7600U and relavent CPUs
- Graphics  - Intel HD Graphics 620 
- Screen    - 13.3" Touchscreen Wacom Display 
- Trackpad  - AlpsAlpine (All 14 gestures working)
- Camera    - HP HD Camera & HP IR Camera
- Speakers  - Conexact CX8200
- WiFi Card - Intel Wireless 8265
- SSD       - Sandisk X400 [Default] / Samsung 970 Evo Plus [MY UPGRADE] (Both working fine)


# Whats Working
- Wi-Fi with Handoff , AirPlay working
- AirDrop, iPhone Mirroring, Hotspot, SideCar
- Bluetooth Working fine + even after sleep
- Intel HD 620 (1536mb) upto 4096mb
- Trackpad upto 14 finger gestures native
- Stereo Speakers + 3.5 mm/AUX
- Intel CPU Turbo Boost + Power Management
- USB C Thunderbolt
- SD Card Reader
- HP HD Camera and IR Camera [IR Useless]
- Microphone
- Touchscreen
- Brightness and Sound keys
- HDMI 1.4 with External Display upto 144hz Refresh Rate
- Battery & Correct Percentage
- Keyboard with all keys working
- Every External USB functions work fine
- Smart Card Reader (Big Smart Card Slot)
- Shutdown , Reboot
- Sleep
- Side Volume buttons (Intel Virtual Button GPIO ACPI Buttons)
- Wireless f11 button light 

# Whats not working (no Kext) 
- Fingerprint Scanner (Synaptics)
- Rotation sensor (MacOS not support auto rotation for tablets)


# Issues
- I found no issues; if you found, submit a issue
  
# Not Tested
- SIM Card (I dont have WAN card, so cant test)
  
# How to Install
Use Gen SMBIOS to generate UUID , SMBIOS , ROM [MacBookPro14,1] on EFI config.plist 
Use 16gb or up USB Drive to boot and install MacOS Normally [Make sure to format disk with APFS GUID Partition]

# BIOS Settings
- TPM Disable
- Secure Boot & Legacy Boot Disable
- Intel SGX Disable
- Integrated GPU Memory -- 64 MB or higher
- Fast Charge off/on 
- Fast Boot off
- Make sure WLAN, Bluetooth & Touchscreen is on
- Deep sleep (optional)
  
# MacOS Versions Tested
  Mojave , Catalina , Big Sur, Ventura , Sonoma , Sequioa, Tahoe

# Screenshots



# Credits 

- [Apple](https://www.apple.com) for macOS.
- [Acidanthera](https://github.com/acidanthera) for most of the kexts.
- [RehabMan](https://github.com/RehabMan) for some ACPI patches.
- [OpenIntelWireless](https://github.com/OpenIntelWireless/itlwm) for Wifi & Bluetooth
- And ofc other Developers who are developing and involved in Hackingtosh

  Tags##
  HP Elitebook 1030 G2 Hackingtosh EFI
  HP Elitebook 1030 G2 MacOS 
