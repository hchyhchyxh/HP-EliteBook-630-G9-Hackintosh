// Disassembled from EFI/OC/ACPI/SSDT-DEEPIDLE.aml with ACPICA iASL 20260408.
DefinitionBlock ("", "SSDT", 2, "S0IX", "DEEPIDLE", 0x00001000)
{
    Scope (\_SB)
    {
        Method (LPS0, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Debug = "S0IX: \\_SB.LPS0 evaluated"
                Return (One)
            }

            Return (Zero)
        }
    }

    Scope (\_GPE)
    {
        Method (LXEN, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Debug = "S0IX: \\_GPE.LXEN evaluated"
                Return (One)
            }

            Return (Zero)
        }
    }
}
