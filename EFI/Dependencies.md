# Assemble the public EFI

The tree in this directory holds the tested OpenCore configuration with the
machine identifiers cleared. The original bootable backup is private.
Use the supplied local drivers in `OC/Kexts` and fill in the remaining paths
from the sources below. [dependencies.sha256.json](dependencies.sha256.json)
records SHA-256 values from the verified configuration, relative to this EFI
directory. Supply complete external bundles and preserve the configured spelling. The rows also identify bundled components for future updates.

| Destination under EFI | Exact source |
| --- | --- |
| `BOOT/BOOTx64.efi`, `OC/OpenCore.efi`, and `OC/Drivers/{OpenCanopy,OpenRuntime,ResetNvramEntry}.efi` | [OpenCore 1.0.9 RELEASE](https://github.com/acidanthera/OpenCorePkg/releases/tag/1.0.9), X64. Retain the supplied files if already present |
| `OC/Drivers/HfsPlus.efi`, `OC/Resources/` | [OcBinaryData](https://github.com/acidanthera/OcBinaryData). Follow the original terms for each download |
| `OC/Kexts/Lilu.kext` | [Lilu 1.7.2](https://github.com/acidanthera/Lilu/releases/tag/1.7.2) |
| `OC/Kexts/AMFIAnchor.kext`, `AMFIAnchorInjector.kext` | [AMFIAnchor 0.1.2](https://github.com/b00t0x/AMFIAnchor/releases), Injector 1.0.0 |
| `OC/Kexts/NVMeFix.kext` | The [exact community bundle](https://github.com/raihanadf/gl65-9sek-hackintosh/tree/44c8a21c1378261413f872a14b5ace7378be01e0/EFI/OC/Kexts/NVMeFix.kext), 1.1.4 |
| `OC/Kexts/BlueToolFixup.kext` | [BrcmPatchRAM 2.7.2](https://github.com/acidanthera/BrcmPatchRAM/releases) |
| `OC/Kexts/IntelBluetoothFirmware.kext` | [IntelBluetoothFirmware 2.5.3](https://github.com/OpenIntelWireless/IntelBluetoothFirmware/releases) |
| `OC/Kexts/BrightnessKeys.kext` | [BrightnessKeys 1.0.3](https://github.com/acidanthera/BrightnessKeys/releases) |
| `OC/Kexts/VirtualSMC.kext`, `SMCBatteryManager.kext`, `SMCLightSensor.kext`, `SMCProcessor.kext`, `SMCSuperIO.kext` | [VirtualSMC 1.3.8](https://github.com/acidanthera/VirtualSMC/releases) |
| `OC/Kexts/USBToolBox.kext` | [USBToolBox 1.2.0](https://github.com/USBToolBox/kext/releases) |
| `OC/Kexts/VoodooI2C.kext/Contents/PlugIns/` | Copy the VoodooI2CServices and VoodooGPIO bundles from [VoodooI2C v2.9.1](https://github.com/VoodooI2C/VoodooI2C/releases/tag/v2.9.1). Match the nested VoodooInput 1.1.6 against the manifest using that release or [VoodooInput 1.1.6](https://github.com/acidanthera/VoodooInput/releases) |
| `OC/Kexts/VoodooPS2Controller.kext` | [VoodooPS2 2.3.7](https://github.com/acidanthera/VoodooPS2/releases), including VoodooPS2Keyboard |
| `OC/Kexts/XHCI-unsupported.kext` | [RehabMan XHCI-unsupported 0.9.2](https://github.com/RehabMan/OS-X-USB-Inject-All) |
| `OC/Kexts/S0ixStandby.kext`, `DeepIdleInputWake.kext` | [S0ixStandby 0.6.2](https://github.com/labrouss/S0ixStandby/releases/tag/v0.6.2), DeepIdleInputWake 1.1.1 from [v0.6.19](https://github.com/labrouss/S0ixStandby/releases/tag/v0.6.19) |
| `OC/Kexts/ForbiddenItlwm-Beta2.kext`, `BTLEAdvFixup.kext` | [Sequoia 0.7.0-beta.2](https://github.com/retropineaple/ForbiddenItlwm/releases/tag/v0.7.0-beta.2) and companion BTLEAdvFixup 0.9.11. Rename only the downloaded ForbiddenItlwm bundle folder to `ForbiddenItlwm-Beta2.kext` |

For the Samsung PM981a keep `nand-io-timeoutms=180000` and the two matching
NVMe device properties. The pinned NVMeFix executable SHA-256 is
`3c65b3edcea5a95e8bde87a2c33e0d3f5156601dae169fbfcbcfa3a40ce33347`.

Generate unique SMBIOS fields as described in [README](../README.md) or
[香港繁體中文](../README_TC.md). Validate the configuration with OpenCore 1.0.9,
check that every enabled path exists, and boot from a separate test medium.
Install [WhateverXe Graphics 0.4.6 for Sequoia](https://github.com/b00t0x/WhateverXe-Graphics/releases/tag/0.4.6)
according to its instructions. EFI recovery and Graphics removal are separate
operations because the package writes into `/Library`.

Drivers beside their sources are copies of the already deployed local builds.
See [third-party notices](../THIRD_PARTY_NOTICES.md) for the source and license
of each local revision.

The repository ships the matching OpenCore 1.0.9 kit from the local validator
distribution. Its binaries differ by hash from the ones in the private running
EFI backup. This public boot combination has passed configuration validation
and has yet to be boot-tested. Leave any supplied dependencies in place.

The tested Xe setup uses the SIP mask `0x0803`, which relaxes untrusted kext,
unrestricted filesystem and authenticated-root protections. It uses AMFIAnchor
for the graphics signer and leaves AMFI enabled. Refer to the upstream Graphics
instructions before changing those settings.
