// Disassembled from EFI/OC/ACPI/SSDT-PEPFWD.aml with ACPICA iASL 20260408.
DefinitionBlock ("", "SSDT", 2, "S0IX", "PEPFWD", 0x00000010)
{
    External (_SB_.PEPD, DeviceObj)
    External (_SB_.PEPD._DSM, MethodObj)    // 4 Arguments
    External (_SB_.PEPD._STA, MethodObj)    // 0 Arguments

    Scope (\_SB)
    {
        Device (PEPX)
        {
            Name (_HID, "PNP0D80" /* Windows-compatible System Power Management Controller */)  // _HID: Hardware ID
            Name (_UID, "S0IX-FWD")  // _UID: Unique ID
            Method (_STA, 0, NotSerialized)  // _STA: Status
            {
                If (_OSI ("Darwin"))
                {
                    If (CondRefOf (\_SB.PEPD._STA))
                    {
                        If (!\_SB.PEPD._STA ())
                        {
                            Return (0x0F)
                        }
                    }
                }

                Return (Zero)
            }

            Method (_DSM, 4, NotSerialized)  // _DSM: Device-Specific Method
            {
                Return (\_SB.PEPD._DSM (Arg0, Arg1, Arg2, Arg3))
            }
        }
    }
}
