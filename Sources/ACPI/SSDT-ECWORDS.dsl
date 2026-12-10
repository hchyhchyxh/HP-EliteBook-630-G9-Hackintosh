// Disassembled from EFI/OC/ACPI/SSDT-ECWORDS.aml with ACPICA iASL 20260408.
DefinitionBlock ("", "SSDT", 2, "HP630", "ECWORDS", 0x00000001)
{
    /*
     * iASL Warning: There was 1 external control method found during
     * disassembly, but only 0 were resolved (1 unresolved). Additional
     * ACPI tables may be required to properly disassemble the code. This
     * resulting disassembler output file may not compile because the
     * disassembler did not know how many arguments to assign to the
     * unresolved methods. Note: SSDTs can be dynamically loaded at
     * runtime and may or may not be available via the host OS.
     *
     * To specify the tables needed to resolve external control method
     * references, the -e option can be used to specify the filenames.
     * Example iASL invocations:
     *     iasl -e ssdt1.aml ssdt2.aml ssdt3.aml -d dsdt.aml
     *     iasl -e dsdt.aml ssdt2.aml -d ssdt1.aml
     *     iasl -e ssdt*.aml -d dsdt.aml
     *
     * In addition, the -fe option can be used to specify a file containing
     * control method external declarations with the associated method
     * argument counts. Each line of the file must be of the form:
     *     External (<method pathname>, MethodObj, <argument count>)
     * Invocation:
     *     iasl -fe refs.txt -d dsdt.aml
     *
     * The following methods were unresolved and many not compile properly
     * because the disassembler had to guess at the number of arguments
     * required for each:
     */
    External (_SB_.PC00.LPCB.EC0_, DeviceObj)
    External (_SB_.PC00.LPCB.EC0_.ACPR, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.BDC_, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.BDV_, FieldUnitObj)
    External (_SB_.PC00.LPCB.EC0_.ECRM, OpRegionObj)
    External (ACPR, IntObj)
    External (BDC_, IntObj)
    External (BDV_, IntObj)
    External (ECRM, MethodObj)    // Warning: Unknown method, guessing 7 arguments

    Scope (\_SB.PC00.LPCB.EC0)
    {
        Field (ECRM, ByteAcc, NoLock, Preserve)
        {
            Offset (0x89),
            XDCL,   8,
            XDCH,   8,
            Offset (0x95),
            XDVL,   8,
            XDVH,   8,
            Offset (0xF9),
            XAPL,   8,
            XAPH,   8
        }

        Method (XDCW, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Local0 = XDCL /* \_SB_.PC00.LPCB.EC0_.XDCL */
                Local1 = XDCH /* \_SB_.PC00.LPCB.EC0_.XDCH */
                Return ((Local0 | (Local1 << 0x08)))
            }

            Return (BDC) /* External reference */
        }

        Method (XDVW, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Local0 = XDVL /* \_SB_.PC00.LPCB.EC0_.XDVL */
                Local1 = XDVH /* \_SB_.PC00.LPCB.EC0_.XDVH */
                Return ((Local0 | (Local1 << 0x08)))
            }

            Return (BDV) /* External reference */
        }

        Method (XAPW, 0, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                Local0 = XAPL /* \_SB_.PC00.LPCB.EC0_.XAPL */
                Local1 = XAPH /* \_SB_.PC00.LPCB.EC0_.XAPH */
                Return ((Local0 | (Local1 << 0x08)))
            }

            Return (ACPR) /* External reference */
        }
    }
}
