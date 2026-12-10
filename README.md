# HP EliteBook 630 G9 日版 Hackintosh

**简体中文** · [English](README.en.md) · [日本語](README.ja.md)

适用于本项目实测的 HP EliteBook 630 G9 日版、Intel Core i5‑1235U、1920×1080 内屏。验证系统为 macOS Tahoe 26.7.3（25G342），引导为 OpenCore 1.0.8。CPU 保留 2 个 P 核、8 个 E 核和 12 个逻辑线程。

## 下载与启动

1. 下载本仓库，先备份原有 EFI，再把整个 `EFI` 文件夹复制到外置盘的 EFI 分区。
2. 用 [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS) 生成自己的 `MacBookPro16,2` 数据。填写 `EFI/OC/config.plist` 中 `PlatformInfo → Generic` 的 `SystemSerialNumber`、`MLB`、`SystemUUID` 和 6 字节 `ROM`，再用 OpenCore 1.0.8 的 `ocvalidate` 校验。
3. 从外置盘以 UEFI 模式启动，先验证内屏、网络、睡眠和触控板，再决定是否安装至内置盘。

公开 EFI 提供 BOOT 引导、OC 配置、ACPI、驱动和 kext。用于发布的副本清除了机器专属标识和蓝牙控制器状态，并使用 OpenCore 1.0.8 随附的开源 `OpenHfsPlus.efi`。它已通过配置校验，包含该替换的公开副本尚待实机启动复验。

## 修正与实测

| 组件 | 修正与覆盖 |
| --- | --- |
| 内屏及 HDMI | WhateverXe 修复 Alder Lake-U 的 SDR RGB 8-bit、显示流水线水位和 HDMI SCDC 握手。直连外屏实测 2560×1440 的 120 Hz、144 Hz，以及拔插恢复。 |
| 睡眠唤醒 | 调整 Deep Idle 唤醒后的图形命令缓冲恢复。已测试接电和电池内屏，以及接电 HDMI 144 Hz 唤醒。 |
| CPU 调度和睿频 | IntelHybridCores 保留混合拓扑。接电时，修正 macOS 的 XCPM 满睿频请求，使 P 核使用硬件支持的 HWP 档位和性能偏好。全核启用时，单线程诊断实测约 3.99 GHz。仅一个 P 核线程在线的诊断中出现 44 倍频，约 4.40 GHz。默认 EFI 启用全部 12 线程。 |
| Wi‑Fi 和蓝牙 | EFI 集成 ForbiddenItlwm 和 BTLEAdvFixup。实测 Wi‑Fi 自动联网。AWDL 可启动，Apple 设备间的 AirDrop 尚无实测。可选的登录重连脚本见 [Sources/WiFiRecovery](Sources/WiFiRecovery)。 |

`-hchwpboost` 为接电睿频修正，`-hchwpdiag` 开启只读观测。修正只处理指定处理器型号、P 核和匹配的内核指令。电源状态检查发现拔掉电源后会恢复由驱动调整过、且仍属于该驱动的请求。此 EFI 沿用机器的功耗限制。

## 源码

- [WhateverXe](Sources/WhateverXe) 是完整的修改后源码及上游测试，来源为 [b00t0x/WhateverXe](https://github.com/b00t0x/WhateverXe)。原始基线 `9092eb4`，本机版本 `2724dcd`。
- [IntelHybridCores](Sources/IntelHybridCores) 是完整的修改后源码和构建脚本，来源为 [rodgod-rr/IntelHybridCores](https://github.com/rodgod-rr/IntelHybridCores)。原始基线 `42a6ab1`，本机版本 `55f4198`。
- [ACPI](Sources/ACPI) 包含随附 SSDT 的反编译 ASL。EFI 使用本机经过测试的原始 AML。带平台外部方法引用的 ASL 可能需要对应固件表才能无歧义地重新编译。
- 两套驱动共 14 笔本机修正，按各自原提交顺序导入，并保留原作者和提交说明。由于路径和父提交不同，仓库中的提交哈希会变化。

驱动的构建方式见各自 README。EFI 中的第三方组件及许可见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。
