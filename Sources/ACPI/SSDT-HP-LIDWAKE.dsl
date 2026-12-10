// Disassembled from EFI/OC/ACPI/SSDT-HP-LIDWAKE.aml with ACPICA iASL 20260408.
DefinitionBlock ("", "SSDT", 2, "S0IX", "LIDWAKE", 0x00000000)
{
    External (_SB_.LID_, DeviceObj)

    Scope (\_SB.LID)
    {
        Method (_PRW, 0, NotSerialized)  // _PRW: Power Resources for Wake
        {
            If (_OSI ("Darwin"))
            {
                Return (Package (0x02)
                {
                    0x6E,
                    0x03
                })
            }

            Return (Package (0x02)
            {
                0x6E,
                Zero
            })
        }
    }
}
