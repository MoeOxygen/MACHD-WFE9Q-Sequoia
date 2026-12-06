# Third-party notices

The project license covers the original configuration, documentation and
locally authored material expressly placed under it. The referenced upstream
terms govern third-party material, including the modified drivers distributed
under those terms. The permissions in those licenses continue to apply.

| Included material | Upstream source and changes | License |
| --- | --- | --- |
| WhateverXe | [0.8.7](https://github.com/b00t0x/WhateverXe/releases/tag/0.8.7). The exact local source snapshot accompanies the binary. It includes the successive eDP AUX / panel training / PLL fixes and VCS0 stall handling. The final PLL change is also supplied as a patch | [Original BSD notice](Licenses/WhateverXe.txt) |
| AppleALC | [1.9.8 revision c44a22fb](https://github.com/acidanthera/AppleALC/tree/c44a22fb41876e9c19a93e89454e2efa18006735). Local CX8070 layout and platform resources for separate tweeter and woofer paths. Updated XML and the changes accompany the binary | [Original BSD notice](Licenses/AppleALC.txt) |
| VoodooI2C and VoodooI2CHID | [VoodooI2C v2.9.1](https://github.com/VoodooI2C/VoodooI2C/tree/v2.9.1). Local Tiger Lake matching and PCI sleep D3 registration. The shipped HID build is the 1.0.1d2 backport, based on VoodooI2CHID a478fd6 and incorporating PR 82 (476c90ac) and PR 78 readiness changes (338ad7f). Source and build scripts are under the two driver directories | [GPLv3 text](Licenses/GPL-3.0.txt) and preserved [VoodooI2C](Licenses/VoodooI2C-upstream-LICENSE.txt) / [HID](Licenses/VoodooI2CHID-upstream-LICENSE.txt) notices. Dependency subdirectories retain their notices |
| VoodooInput build material | [VoodooInput 1.1.6](https://github.com/acidanthera/VoodooInput/releases) source from the build | [GPLv2 text](Licenses/VoodooInput-GPL-2.0.txt) |
| TGLDmic and SOF payload | [TGLDmicEx 0.6.4, ff692a91](https://github.com/qqaoshi888/TGLDmicEx/tree/ff692a9133db9d5ffc40566eed070a0b8fedfe88). Local 0.6.4d1 fixes interpolation overflow and the audio-hook lifetime. Intel production-signed [Sound Open Firmware 2.2](https://github.com/thesofproject/sof-bin) stays unmodified | [TGLDmic license](Licenses/TGLDmic.txt) and [Intel firmware terms](Licenses/TGLDmic-Intel-SOF.txt) |
| CSO1309Backlight and UTBMateBook | Locally authored device-property and USB port injectors. UTBMateBook uses the published [USBToolBox](https://github.com/USBToolBox/kext) property format | [Project license](LICENSE) for original configuration data |

The Voodoo local build scripts use [MacKernelSDK](https://github.com/acidanthera/MacKernelSDK/tree/a2ba595133100d5d3bba02c54819b46b792ed6aa)
and the pinned VoodooInput source supplied with the VoodooI2C source. Set
`MACKERNELSDK` to that SDK directory before running the scripts. WhateverXe
has its own build instructions. TGLDmicEx has its upstream Makefile and
firmware documentation.

The [EFI dependency list](EFI/Dependencies.md) credits the unchanged external
drivers and resources and records the exact variants used. The Graphics
installer is supplied by its publisher. See [Disclaimer](DISCLAIMER.md) for
Apple ownership and use terms.

## Bundled dependencies

- [OpenCorePkg](https://github.com/acidanthera/OpenCorePkg), [upstream license](Licenses/OpenCore-1.0.9.txt).
- [Lilu](https://github.com/acidanthera/Lilu), [upstream license](Licenses/Lilu.txt).
- [AMFIAnchor and its injector](https://github.com/b00t0x/AMFIAnchor), [upstream license](Licenses/AMFIAnchor.txt).
- [BrightnessKeys](https://github.com/acidanthera/BrightnessKeys), [upstream license](Licenses/BrightnessKeys.txt).
- [VirtualSMC and sensor modules](https://github.com/acidanthera/VirtualSMC), [upstream license](Licenses/VirtualSMC.txt).
- [S0ixStandby](https://github.com/labrouss/S0ixStandby), [upstream license](Licenses/S0ixStandby.txt).
- [DeepIdleInputWake](https://github.com/labrouss/S0ixStandby/tree/v0.6.19), [upstream license](Licenses/DeepIdleInputWake.txt) and [WhateverXe attribution](Licenses/DeepIdleInputWake-WhateverXe.txt).
- [Community PM981a NVMeFix source](https://github.com/raihanadf/gl65-9sek-hackintosh/tree/44c8a21c1378261413f872a14b5ace7378be01e0/NVMeFix), [upstream license](Licenses/NVMeFix.txt).
