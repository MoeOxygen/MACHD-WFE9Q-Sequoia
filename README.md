# MACHD-WFE9Q-Sequoia

[中文](README_TC.md)

OpenCore configuration for the **Huawei MateBook X Pro 2021 (MACHD-WFE9Q)**. The machine was tested on macOS Sequoia **15.8.3 (24H241)** with OpenCore **1.0.9 RELEASE**.

## Hardware

| Component | Tested configuration |
| --- | --- |
| CPU | Intel Core i7-1165G7, Tiger Lake, 4 cores / 8 threads |
| GPU | Intel Iris Xe, 96 EUs, PCI ID `8086:9A49` |
| Internal display | CSO1309, 3000 × 2000 |
| Memory | 16 GB |
| SSD | Samsung PM981a 512 GB, `MZVLB512HBJQ-00000` |
| Wi-Fi / Bluetooth | Intel AX201 |
| Audio | Conexant CX11880, codec `14f1:1f86`, four internal speakers |
| Trackpad | Goodix Precision Touchpad, `27c6:01e0` |

## Compatibility

| Feature | Status |
| --- | --- |
| Iris Xe / Metal | Working, including a Metal compute test |
| Internal SSD / boot | Working |
| Trackpad / gestures | Working |
| Speakers / headphone jack | Working |
| Wi-Fi | Working |
| Bluetooth | Working |
| AirDrop | Working in both directions |
| Camera | Working |
| Keyboard | Working |
| HiDPI | Working |
| Internal microphone | Working as a native input through TGLDmic |
| System sleep / wake | Working, Long-term standby power draw is unverified |
| Touchscreen | Unavailable. The touchscreen driver is currently not loaded |
| Fingerprint reader | Unsupported. Fingerprint support will not be provided by this project |
| DRM | Unavailable |
| Thunderbolt ports | Untested |
| External displays | Untested |

## Known bugs

- The GPU can occasionally stall or freeze the system.
- The trackpad sometimes fails to initialize at boot. Rebooting usually restores it.

## Prepare the EFI

1. Read the [component and file instructions](EFI/Dependencies.md). Populate the referenced external dependencies and validate with the OpenCore 1.0.9 `ocvalidate` utility. The public EFI is an assembly template. It preserves the tested configuration with the identifiers cleared and previous trial files removed.
2. In `PlatformInfo → Generic`, generate fresh values for `SystemSerialNumber`, `MLB`, `SystemUUID`, and `ROM` before booting or signing in to Apple services. Keep the tested `SystemProductName` of `MacBookPro16,2`. It is the shared SMBIOS profile.
3. Keep the original installation USB intact. Test a separate EFI first. Use the pinned PM981a NVMeFix build and retain the storage settings in this configuration.
4. Follow [WhateverXe Graphics 0.4.6](https://github.com/b00t0x/WhateverXe-Graphics/releases/tag/0.4.6) for the Sequoia Graphics package and its recovery procedure. The package also installs components under `/Library` and rebuilds AuxKC. This repository contains no macOS installer or Apple donor driver binaries.

## Projects used

| Project | Version and use |
| --- | --- |
| [OpenCore](https://github.com/acidanthera/OpenCorePkg) and [OcBinaryData](https://github.com/acidanthera/OcBinaryData) | OpenCore 1.0.9 RELEASE and picker resources |
| [Lilu](https://github.com/acidanthera/Lilu) and [AMFIAnchor](https://github.com/b00t0x/AMFIAnchor) | Lilu 1.7.2, AMFIAnchor 0.1.2 and Injector 1.0.0 |
| [WhateverXe](https://github.com/b00t0x/WhateverXe) and [WhateverXe Graphics](https://github.com/b00t0x/WhateverXe-Graphics) | WhateverXe based on 0.8.7 with local eDP AUX, training, PLL and VCS0 changes. Companion Graphics 0.4.6, Sequoia package |
| [NVMeFix](https://github.com/acidanthera/NVMeFix) / [PM981a community fork](https://github.com/raihanadf/gl65-9sek-hackintosh/tree/44c8a21c1378261413f872a14b5ace7378be01e0/NVMeFix) | Pinned 1.1.4 fork at commit `44c8a21c`. Its PM981a settings are essential to the tested build |
| [AppleALC](https://github.com/acidanthera/AppleALC) | Modified 1.9.8, commit `c44a22fb`, independent speaker paths in CX8070 layout 21 |
| [VoodooI2C / VoodooI2CHID](https://github.com/VoodooI2C/VoodooI2C), [VoodooInput](https://github.com/acidanthera/VoodooInput), [VoodooPS2](https://github.com/acidanthera/VoodooPS2) | Modified VoodooI2C 2.9.1 and VoodooI2CHID 1.0.1d2 backport, VoodooInput 1.1.6, VoodooPS2 2.3.7 |
| [ForbiddenItlwm](https://github.com/retropineaple/ForbiddenItlwm/releases/tag/v0.7.0-beta.2) | Sequoia 0.7.0-beta.2 and BTLEAdvFixup 0.9.11 |
| [IntelBluetoothFirmware](https://github.com/OpenIntelWireless/IntelBluetoothFirmware), [BrcmPatchRAM](https://github.com/acidanthera/BrcmPatchRAM) | IntelBluetoothFirmware 2.5.3 and BlueToolFixup 2.7.2 |
| [VirtualSMC](https://github.com/acidanthera/VirtualSMC), [BrightnessKeys](https://github.com/acidanthera/BrightnessKeys), [USBToolBox](https://github.com/USBToolBox/kext), [USBInjectAll](https://github.com/RehabMan/OS-X-USB-Inject-All) | VirtualSMC and sensors 1.3.8, BrightnessKeys 1.0.3, USBToolBox 1.2.0 with local USB map, and XHCI-unsupported 0.9.2 |
| [S0ixStandby](https://github.com/labrouss/S0ixStandby) | Version 0.6.2, plus DeepIdleInputWake 1.1.1 from upstream v0.6.19 |
| [TGLDmicEx](https://github.com/qqaoshi888/TGLDmicEx/tree/ff692a9133db9d5ffc40566eed070a0b8fedfe88) and [Sound Open Firmware](https://github.com/thesofproject/sof-bin) | Local 0.6.4d1 driver based on 0.6.4, commit `ff692a91`. SOF firmware remains under its upstream terms |

The original configuration, documentation and original drivers use the [project license](LICENSE). Third-party components retain their own licenses. This is a source-available project with redistribution and commercial-service restrictions. For attribution and permitted use, see [Third-party notices](THIRD_PARTY_NOTICES.md) and the [Disclaimer](DISCLAIMER.md).
