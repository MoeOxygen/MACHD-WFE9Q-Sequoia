# MACHD-WFE9Q-Sequoia

[English](README.md)

**Huawei MateBook X Pro 2021（MACHD-WFE9Q）** 嘅 OpenCore 配置。實機測試環境係 macOS Sequoia **15.8.3（24H241）** 同 OpenCore **1.0.9 RELEASE**。

## 硬件

| 部件 | 實測配置 |
| --- | --- |
| 處理器 | Intel Core i7-1165G7，Tiger Lake，4 核心／8 執行緒 |
| 核顯 | Intel Iris Xe，96 EU，PCI ID `8086:9A49` |
| 內置屏幕 | CSO1309，3000 × 2000 |
| 記憶體 | 16 GB |
| SSD | Samsung PM981a 512 GB，`MZVLB512HBJQ-00000` |
| Wi-Fi／藍牙 | Intel AX201 |
| 音效 | Conexant CX11880，codec `14f1:1f86`，四個內置喇叭 |
| 觸控板 | Goodix Precision Touchpad，`27c6:01e0` |

## 工作情況

| 功能 | 狀態 |
| --- | --- |
| Iris Xe／Metal | 正常，Metal 實算通過 |
| 內置 SSD／啟動 | 正常 |
| 觸控板／手勢 | 正常 |
| 喇叭／耳機插孔 | 正常 |
| Wi-Fi | 正常 |
| 藍牙 | 正常 |
| AirDrop | 正常，可雙向收發 |
| 鏡頭 | 正常 |
| 鍵盤 | 正常 |
| HiDPI | 正常 |
| 內置咪高風 | 正常，由 TGLDmic 提供原生輸入 |
| 整機睡眠／喚醒 | 正常，長時間待機功耗未驗證 |
| 觸控屏 | 不可用，未載入觸控屏驅動 |
| 指紋辨識 | 不支援，本專案日後亦唔會提供支援 |
| DRM | 不可用 |
| Thunderbolt 連接埠 | 未測試 |
| 外接屏幕 | 未測試 |

## 已知問題

- GPU 偶爾可能卡頓或令系統卡死。
- 觸控板有時開機後唔工作，重新啟動通常可以恢復。

## 準備 EFI

1. 根據 [依賴及檔案說明](EFI/Dependencies.md) 補齊外部組件，再用 OpenCore 1.0.9 嘅 `ocvalidate` 校驗。公開版 EFI 係組裝範本，保留實測配置，已清除機器識別資料同舊測試檔案。
2. 開機或登入 Apple 服務之前，喺 `PlatformInfo → Generic` 為自己部機生成全新嘅 `SystemSerialNumber`、`MLB`、`SystemUUID` 同 `ROM`。實測用嘅 `SystemProductName` 係 `MacBookPro16,2`，係共用 SMBIOS 型號。
3. 保留原有安裝 U 盤，先用另一個 EFI 測試。使用指定嘅 PM981a NVMeFix 版本，同埋保留配置內嘅儲存修正。
4. 跟 [WhateverXe Graphics 0.4.6](https://github.com/b00t0x/WhateverXe-Graphics/releases/tag/0.4.6) 嘅指引安裝 Sequoia 版本同了解還原步驟。安裝包會喺 `/Library` 加入組件並重建 AuxKC。專案無包含 macOS 安裝程式或 Apple 圖形驅動二進位檔。

## 使用嘅其他專案

| 專案 | 版本同用途 |
| --- | --- |
| [OpenCore](https://github.com/acidanthera/OpenCorePkg)、[OcBinaryData](https://github.com/acidanthera/OcBinaryData) | OpenCore 1.0.9 RELEASE 同開機選單資源 |
| [Lilu](https://github.com/acidanthera/Lilu)、[AMFIAnchor](https://github.com/b00t0x/AMFIAnchor) | Lilu 1.7.2、AMFIAnchor 0.1.2、Injector 1.0.0 |
| [WhateverXe](https://github.com/b00t0x/WhateverXe)、[WhateverXe Graphics](https://github.com/b00t0x/WhateverXe-Graphics) | 基於 WhateverXe 0.8.7 修改 eDP AUX、鏈路訓練、PLL 同 VCS0。配搭 Sequoia 版 Graphics 0.4.6 |
| [NVMeFix](https://github.com/acidanthera/NVMeFix)／[PM981a 社群修改版](https://github.com/raihanadf/gl65-9sek-hackintosh/tree/44c8a21c1378261413f872a14b5ace7378be01e0/NVMeFix) | 固定使用提交 `44c8a21c` 嘅 1.1.4。PM981a 修正係實測配置必需項 |
| [AppleALC](https://github.com/acidanthera/AppleALC) | 基於 1.9.8 提交 `c44a22fb`，修改 CX8070 layout 21 嘅獨立喇叭路徑 |
| [VoodooI2C／VoodooI2CHID](https://github.com/VoodooI2C/VoodooI2C)、[VoodooInput](https://github.com/acidanthera/VoodooInput)、[VoodooPS2](https://github.com/acidanthera/VoodooPS2) | 修改版 VoodooI2C 2.9.1 同 VoodooI2CHID 1.0.1d2 回移版，配搭 VoodooInput 1.1.6、VoodooPS2 2.3.7 |
| [ForbiddenItlwm](https://github.com/retropineaple/ForbiddenItlwm/releases/tag/v0.7.0-beta.2) | Sequoia 版 0.7.0-beta.2 同 BTLEAdvFixup 0.9.11 |
| [IntelBluetoothFirmware](https://github.com/OpenIntelWireless/IntelBluetoothFirmware)、[BrcmPatchRAM](https://github.com/acidanthera/BrcmPatchRAM) | IntelBluetoothFirmware 2.5.3、BlueToolFixup 2.7.2 |
| [VirtualSMC](https://github.com/acidanthera/VirtualSMC)、[BrightnessKeys](https://github.com/acidanthera/BrightnessKeys)、[USBToolBox](https://github.com/USBToolBox/kext)、[USBInjectAll](https://github.com/RehabMan/OS-X-USB-Inject-All) | VirtualSMC 同感測器 1.3.8、BrightnessKeys 1.0.3、USBToolBox 1.2.0 配本機 USB map、XHCI-unsupported 0.9.2 |
| [S0ixStandby](https://github.com/labrouss/S0ixStandby) | 0.6.2 配搭上游 v0.6.19 嘅 DeepIdleInputWake 1.1.1 |
| [TGLDmicEx](https://github.com/qqaoshi888/TGLDmicEx/tree/ff692a9133db9d5ffc40566eed070a0b8fedfe88)、[Sound Open Firmware](https://github.com/thesofproject/sof-bin) | 0.6.4d1 基於 0.6.4 提交 `ff692a91` 修改。SOF 韌體維持原授權 |

原創配置、文件同原創驅動受[專案許可證](LICENSE)約束，第三方組件沿用各自授權。原始碼可閱覽，二次分發同付費服務受限制。詳見[第三方聲明](THIRD_PARTY_NOTICES.md)及[免責聲明](DISCLAIMER.md)。
