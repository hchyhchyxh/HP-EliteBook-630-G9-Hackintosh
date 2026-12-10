# HP EliteBook 630 G9 (Japanese Model) Hackintosh

[简体中文](README.md) · **English** · [日本語](README.ja.md)

This EFI was developed and tested on the Japanese model of the HP EliteBook 630 G9 with an Intel Core i5-1235U and a 1920×1080 built-in display. The test system ran macOS Tahoe 26.7.3 (25G342) with OpenCore 1.0.8. The configuration enables 2 P-cores, 8 E-cores and 12 logical CPUs.

## Download and boot

1. Download this repository, back up your existing EFI and copy the entire `EFI` folder to the EFI partition of an external drive.
2. Generate your own `MacBookPro16,2` identifiers with [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS). In `EFI/OC/config.plist`, fill in `SystemSerialNumber`, `MLB`, `SystemUUID` and the six-byte `ROM` under `PlatformInfo → Generic`. Validate the configuration with `ocvalidate` from OpenCore 1.0.8.
3. Boot from the external drive in UEFI mode. Check the built-in display, networking, sleep and the touchpad before installing the EFI on an internal drive.

The public EFI includes the BOOT loader, OpenCore configuration, ACPI tables, drivers and kexts. This copy omits machine-specific identifiers and Bluetooth controller state and uses the open-source `OpenHfsPlus.efi` supplied with OpenCore 1.0.8. It passed configuration validation. A boot test on the laptop with the replacement driver is still pending.

## Fixes and hardware tests

| Component | Fixes and test results |
| --- | --- |
| Built-in display and HDMI | WhateverXe fixes 8-bit SDR RGB output, display pipe watermarks and the HDMI SCDC handshake on Alder Lake-U. A directly connected HDMI monitor worked at 2560×1440 at both 120 Hz and 144 Hz and recovered after unplugging and reconnecting the cable. |
| Sleep and wake | The driver restores the graphics command buffer after waking from Deep Idle. Wake tests covered the built-in display on AC and battery, and a 144 Hz HDMI monitor on AC. |
| CPU scheduling and turbo | IntelHybridCores preserves the hybrid CPU topology. On AC, it adjusts macOS XCPM requests for maximum turbo so P-cores use HWP performance levels and preferences supported by the hardware. A single-thread diagnostic measured about 3.99 GHz with all cores enabled. A diagnostic with only one P-core thread online reached a 44× multiplier, about 4.40 GHz. The default EFI enables all 12 logical CPUs. |
| Wi-Fi and Bluetooth | The EFI includes ForbiddenItlwm and BTLEAdvFixup. Wi-Fi connected automatically in testing. AWDL started successfully. AirDrop transfers between Apple devices remain untested. An optional login-time reconnect script is available in [Sources/WiFiRecovery](Sources/WiFiRecovery). |

`-hchwpboost` enables the AC turbo correction and `-hchwpdiag` enables read-only diagnostics. The correction applies to specific processor models, P-cores and matching kernel instructions. When the power-state check detects that AC has been disconnected, the driver restores the requests it modified if they are still under its control. The EFI uses the machine's existing power limits.

## Source code

- [WhateverXe](Sources/WhateverXe) contains the full modified source and the upstream tests. The upstream baseline is `9092eb4` and the local version is `2724dcd`. [b00t0x/WhateverXe](https://github.com/b00t0x/WhateverXe)
- [IntelHybridCores](Sources/IntelHybridCores) contains the full modified source and build scripts. The upstream baseline is `42a6ab1` and the local version is `55f4198`. [rodgod-rr/IntelHybridCores](https://github.com/rodgod-rr/IntelHybridCores)
- [ACPI](Sources/ACPI) contains the ASL decompiled from the bundled SSDTs. The EFI uses the original AML tested on the laptop. ASL that references external platform methods may require the corresponding firmware tables for unambiguous recompilation.
- The 14 local driver fixes were imported in their original order for each driver, with their authors and commit messages preserved. The commit hashes differ in this repository because their paths and parent commits changed.

See each driver's README for build instructions. Third-party EFI components and licenses are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
