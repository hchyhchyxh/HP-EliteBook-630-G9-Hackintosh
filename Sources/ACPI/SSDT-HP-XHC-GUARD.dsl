// Disassembled from EFI/OC/ACPI/SSDT-HP-XHC-GUARD.aml with ACPICA iASL 20260408.
DefinitionBlock ("", "SSDT", 2, "HPQOEM", "HP_XHC_P", 0x00000000)
{
    External (_SB_.PC00.LPCB.CRID, IntObj)
    External (_SB_.PC00.TXHC.RHUB.HS01, DeviceObj)
    External (_SB_.PC00.TXHC.RHUB.SS01, DeviceObj)
    External (_SB_.PC00.TXHC.RHUB.SS02, DeviceObj)
    External (_SB_.PC00.TXHC.RHUB.SS03, DeviceObj)
    External (_SB_.PC00.TXHC.RHUB.SS04, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS01, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS02, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS03, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS04, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS05, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS06, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS07, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS08, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS09, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS10, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS11, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS12, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS13, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.HS14, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS01, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS02, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS03, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS04, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS05, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS06, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS07, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS08, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS09, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.SS10, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.USR1, DeviceObj)
    External (_SB_.PC00.XHCI.RHUB.USR2, DeviceObj)
    External (GPLD, MethodObj)    // 2 Arguments
    External (GUPC, MethodObj)    // 2 Arguments
    External (HPID, FieldUnitObj)
    External (PU2C, UnknownObj)
    External (PU3C, UnknownObj)
    External (TPLD, MethodObj)    // 2 Arguments
    External (TUPC, MethodObj)    // 2 Arguments

    If (CondRefOf (PU2C))
    {
        If ((One <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS01)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (Zero, 0xFF))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (Zero, One))
                }

                Device (WCAM)
                {
                    Name (_STA, 0x0F)  // _STA: Status
                    Name (_ADR, One)  // _ADR: Address
                    Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
                    {
                        Name (UPCP, Package (0x04)
                        {
                            Zero,
                            0xFF,
                            Zero,
                            Zero
                        })
                        Return (UPCP) /* \_SB_.PC00.XHCI.RHUB.HS01.WCAM._UPC.UPCP */
                    }

                    Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
                    {
                        Name (PLDP, Package (0x01)
                        {
                            Buffer (0x14)
                            {
                                /* 0000 */  0x82, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0008 */  0x24, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // $.......
                                /* 0010 */  0xC8, 0x00, 0xA0, 0x00                           // ....
                            }
                        })
                        Return (PLDP) /* \_SB_.PC00.XHCI.RHUB.HS01.WCAM._PLD.PLDP */
                    }
                }

                Device (IRCM)
                {
                    Name (_STA, 0x0F)  // _STA: Status
                    Name (_ADR, 0x03)  // _ADR: Address
                    Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
                    {
                        Name (UPCP, Package (0x04)
                        {
                            Zero,
                            0xFF,
                            Zero,
                            Zero
                        })
                        Return (UPCP) /* \_SB_.PC00.XHCI.RHUB.HS01.IRCM._UPC.UPCP */
                    }

                    Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
                    {
                        Name (PLDP, Package (0x01)
                        {
                            Buffer (0x14)
                            {
                                /* 0000 */  0x82, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // ........
                                /* 0008 */  0x24, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,  // $.......
                                /* 0010 */  0xC8, 0x00, 0xA0, 0x00                           // ....
                            }
                        })
                        Return (PLDP) /* \_SB_.PC00.XHCI.RHUB.HS01.IRCM._PLD.PLDP */
                    }
                }
            }
        }

        If ((0x02 <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS02)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (One, 0x09))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (TPLD (One, 0x20))
                }
            }
        }

        If ((0x03 <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS03)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (One, 0x03))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (One, 0x03))
                }
            }
        }

        If ((0x04 <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS04)
            {
                Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
                {
                    Switch (HPID)
                    {
                        Case (Package (0x01)
                            {
                                0x103C00A4
                            }

)
                        {
                            Return (GUPC (Zero, 0xFF))
                        }
                        Case (Package (0x02)
                            {
                                0x103C00A7,
                                0x103C00A6
                            }

)
                        {
                            Return (GUPC (One, 0x03))
                        }
                        Default
                        {
                            Return (GUPC (One, 0x03))
                        }

                    }
                }

                Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
                {
                    Switch (HPID)
                    {
                        Case (Package (0x01)
                            {
                                0x103C00A4
                            }

)
                        {
                            Return (GPLD (Zero, Zero))
                        }
                        Case (Package (0x02)
                            {
                                0x103C00A7,
                                0x103C00A6
                            }

)
                        {
                            Return (GPLD (One, 0x04))
                        }
                        Default
                        {
                            Return (GPLD (Zero, Zero))
                        }

                    }
                }
            }
        }

        If ((0x05 <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS05)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (Zero, 0xFF))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (Zero, 0x05))
                }
            }
        }

        If ((0x06 <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS06)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (One, 0x03))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (One, 0x06))
                }
            }
        }

        If ((0x07 <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS07)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (Zero, 0xFF))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (Zero, 0x07))
                }
            }
        }

        If ((0x08 <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS08)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (Zero, 0xFF))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (Zero, Zero))
                }
            }
        }

        If ((0x09 <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS09)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (Zero, 0xFF))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (Zero, Zero))
                }
            }
        }

        If ((0x0A <= PU2C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.HS10)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (Zero, 0xFF))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (Zero, 0x0A))
                }
            }
        }
    }

    If (CondRefOf (\_SB.PC00.XHCI.RHUB.USR1))
    {
        Scope (\_SB.PC00.XHCI.RHUB.USR1)
        {
            Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
            {
                Return (GUPC (Zero, 0xFF))
            }

            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (GPLD (Zero, Zero))
            }
        }
    }

    If (CondRefOf (\_SB.PC00.XHCI.RHUB.USR2))
    {
        Scope (\_SB.PC00.XHCI.RHUB.USR2)
        {
            Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
            {
                Return (GUPC (Zero, 0xFF))
            }

            Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
            {
                Return (GPLD (Zero, Zero))
            }
        }
    }

    If (CondRefOf (PU3C))
    {
        If ((One <= PU3C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.SS01)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (One, 0x03))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (One, 0x03))
                }
            }
        }

        If ((0x02 <= PU3C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.SS02)
            {
                Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
                {
                    Switch (HPID)
                    {
                        Case (Package (0x01)
                            {
                                0x103C00A4
                            }

)
                        {
                            Return (GUPC (Zero, 0xFF))
                        }
                        Case (Package (0x02)
                            {
                                0x103C00A7,
                                0x103C00A6
                            }

)
                        {
                            Return (GUPC (One, 0x03))
                        }
                        Default
                        {
                            Return (GUPC (One, 0x03))
                        }

                    }
                }

                Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
                {
                    Switch (HPID)
                    {
                        Case (Package (0x01)
                            {
                                0x103C00A4
                            }

)
                        {
                            Return (GPLD (Zero, Zero))
                        }
                        Case (Package (0x02)
                            {
                                0x103C00A7,
                                0x103C00A6
                            }

)
                        {
                            Return (GPLD (One, 0x04))
                        }
                        Default
                        {
                            Return (GPLD (One, 0x04))
                        }

                    }
                }
            }
        }

        If ((0x03 <= PU3C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.SS03)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (One, 0x03))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (One, 0x06))
                }
            }
        }

        If ((0x04 <= PU3C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.SS04)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (Zero, 0xFF))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (Zero, Zero))
                }
            }
        }

        If ((0x05 <= PU3C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.SS05)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (Zero, 0xFF))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (Zero, Zero))
                }
            }
        }

        If ((0x06 <= PU3C))
        {
            Scope (\_SB.PC00.XHCI.RHUB.SS06)
            {
                Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
                {
                    Return (GUPC (Zero, 0xFF))
                }

                Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
                {
                    Return (GPLD (Zero, Zero))
                }
            }
        }
    }

    Scope (\_SB.PC00.TXHC.RHUB.SS01)
    {
        Method (_UPC, 0, Serialized)  // _UPC: USB Port Capabilities
        {
            Return (TUPC (One, 0x09))
        }

        Method (_PLD, 0, Serialized)  // _PLD: Physical Location of Device
        {
            Return (TPLD (One, 0x20))
        }
    }

    Scope (\_SB.PC00.TXHC.RHUB.SS02)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (GUPC (Zero, 0xFF))
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (GPLD (Zero, Zero))
        }
    }

    Scope (\_SB.PC00.TXHC.RHUB.SS03)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (GUPC (Zero, 0xFF))
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (GPLD (Zero, Zero))
        }
    }

    Scope (\_SB.PC00.TXHC.RHUB.SS04)
    {
        Method (_UPC, 0, NotSerialized)  // _UPC: USB Port Capabilities
        {
            Return (GUPC (Zero, 0xFF))
        }

        Method (_PLD, 0, NotSerialized)  // _PLD: Physical Location of Device
        {
            Return (GPLD (Zero, Zero))
        }
    }
}
