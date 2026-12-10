// Disassembled from EFI/OC/ACPI/SSDT-HP-RTC.aml with ACPICA iASL 20260408.
DefinitionBlock ("", "SSDT", 2, "HP630", "RTCSTATE", 0x00000001)
{
    External (STAS, FieldUnitObj)

    Method (\XRTC, 0, NotSerialized)
    {
        If (_OSI ("Darwin"))
        {
            Return (One)
        }

        Return (\STAS) /* External reference */
    }
}
