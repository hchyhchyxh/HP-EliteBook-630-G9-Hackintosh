# Third-party components

The EFI contains a collection of separately licensed components. Each component keeps its upstream license. The two locally modified drivers retain their original notices in [WhateverXe](Sources/WhateverXe/LICENSE.txt) and [IntelHybridCores](Sources/IntelHybridCores/LICENSE).

| EFI component | Upstream source |
| --- | --- |
| OpenCore, BOOTx64, OpenRuntime, OpenHfsPlus 1.0.8 | [acidanthera/OpenCorePkg](https://github.com/acidanthera/OpenCorePkg) |
| Lilu 1.7.2 | [acidanthera/Lilu](https://github.com/acidanthera/Lilu) |
| AMFIAnchor 0.1.2 and AMFIAnchorInjector 1.0.0 | [b00t0x/AMFIAnchor](https://github.com/b00t0x/AMFIAnchor) |
| ForbiddenItlwm 0.7.0 beta.3 and BTLEAdvFixup 0.9.12 | [retropineaple/ForbiddenItlwm v0.7.0-beta.3](https://github.com/retropineaple/ForbiddenItlwm/tree/v0.7.0-beta.3) |
| itlwm 2.3.0 | [OpenIntelWireless/itlwm](https://github.com/OpenIntelWireless/itlwm/tree/v2.3.0) |
| PC711Probe 1.8.1 | [hrx114514x/PC711Probe](https://github.com/hrx114514x/PC711Probe). The current upstream distribution uses the PolyForm Noncommercial license. |
| AppleALC 1.9.8 | [acidanthera/AppleALC](https://github.com/acidanthera/AppleALC) |
| BlueToolFixup 2.7.2 | [acidanthera/BrcmPatchRAM](https://github.com/acidanthera/BrcmPatchRAM) |
| DebugEnhancer 1.1.1 | [acidanthera/DebugEnhancer](https://github.com/acidanthera/DebugEnhancer) |
| ECEnabler 1.0.6 | [1Revenger1/ECEnabler](https://github.com/1Revenger1/ECEnabler) |
| IntelBluetoothFirmware 2.5.1, IntelBTPatcher 2.5.0 and 2.5.1 | [OpenIntelWireless/IntelBluetoothFirmware](https://github.com/OpenIntelWireless/IntelBluetoothFirmware) |
| IntelMausi 1.0.8 | [acidanthera/IntelMausi](https://github.com/acidanthera/IntelMausi) |
| RealtekRTL8111 3.0.0 | [Mieze/RTL8111_driver_for_OS_X](https://github.com/Mieze/RTL8111_driver_for_OS_X) |
| RestrictEvents 1.1.6 | [acidanthera/RestrictEvents](https://github.com/acidanthera/RestrictEvents) |
| VirtualSMC and SMCBatteryManager 1.3.8 | [acidanthera/VirtualSMC](https://github.com/acidanthera/VirtualSMC) |
| VoodooI2C 2.9.1 and bundled plug-ins | [VoodooI2C/VoodooI2C](https://github.com/VoodooI2C/VoodooI2C) |
| VoodooI2CHID 1.0 | [VoodooI2C/VoodooI2CHID](https://github.com/VoodooI2C/VoodooI2CHID) |
| VoodooPS2Controller 2.3.7 and bundled plug-ins | [acidanthera/VoodooPS2](https://github.com/acidanthera/VoodooPS2) |
| S0ixStandby 0.8.2 | [labrouss/S0ixStandby](https://github.com/labrouss/S0ixStandby) |

`HP630USBMap` and `HP630USBMapTahoe` describe the machine's port layout. The ACPI directory contains HP-specific overrides and generic tables, with original OEM identifiers preserved in both AML and ASL. Intel firmware components retain their firmware distribution terms independently of the driver licenses.
