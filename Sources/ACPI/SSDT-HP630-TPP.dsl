// Disassembled from EFI/OC/ACPI/SSDT-HP630-TPP.aml with ACPICA iASL 20260408.
DefinitionBlock ("", "SSDT", 2, "HP630", "TPPOLL", 0x00000001)
{
    External (_SB_.PC00.I2C0.I2CX, IntObj)
    External (_SB_.PC00.I2C0.TPD0, DeviceObj)
    External (_SB_.PC00.I2C0.TPD0.BADR, BuffFieldObj)
    External (_SB_.PC00.I2C0.TPD0.SPED, BuffFieldObj)
    External (_SB_.PC00.I2C0.TPD0.XCRS, MethodObj)    // 0 Arguments
    External (_SB_.PC00.I2CM, MethodObj)    // 3 Arguments

    Scope (\_SB.PC00.I2C0.TPD0)
    {
        Method (_CRS, 0, NotSerialized)  // _CRS: Current Resource Settings
        {
            If (_OSI ("Darwin"))
            {
                Return (\_SB.PC00.I2CM (\_SB.PC00.I2C0.I2CX, BADR, SPED))
            }

            Return (XCRS ())
        }
    }
}
