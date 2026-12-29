/*
 * EXPERIMENTAL, stage 4. HP EliteBook x360 1030 G2, JHL6340 on RP01.
 * macOS only: force-powers the Thunderbolt controller with HP's own
 * \_SB.TBFP method and names the bridge and NHI devices.
 * Also disables ICM and injects the DROM/config from the HP Z2 Mini G4
 * (jqqqqqqqqqq/Hackintosh-HP-Z2-Mini-G4; ICM method credit osy86).
 */
DefinitionBlock ("", "SSDT", 2, "CUSTOM", "TB3STG4", 0x00000001)
{
    External (_SB_.PCI0.GPCB, MethodObj)    // 0 Arguments
    External (_SB_.PCI0.RP01.PXSX, DeviceObj)
    External (_SB_.TBFP, MethodObj)    // 1 Arguments

    If (_OSI ("Darwin"))
    {
        Scope (\_SB.PCI0.RP01.PXSX)
        {
            Device (DSB0)
            {
                Name (_ADR, Zero)

                Method (_INI, 0, NotSerialized)
                {
                    If (CondRefOf (\_SB.TBFP))
                    {
                        \_SB.TBFP (One)
                        Sleep (0x01F4)
                    }
                }

                Method (_RMV, 0, NotSerialized)
                {
                    Return (Zero)
                }

                Method (_DSM, 4, NotSerialized)
                {
                    If ((Arg2 == Zero))
                    {
                        Return (Buffer (One) { 0x03 })
                    }

                    Return (Package ()
                    {
                        "PCIHotplugCapable", One,
                        "PCI-Thunderbolt", One
                    })
                }

                Device (NHI0)
                {
                    Name (_ADR, Zero)
                    Name (_STR, Unicode ("Thunderbolt"))
                    // Diagnostics, visible in ioreg
                    Name (STAT, Zero)        // where the handover stopped
                    Name (BUSN, Zero)
                    Name (VDID, Zero)
                    Name (CMDR, Zero)
                    Name (BARR, Zero)
                    Name (WINR, Zero)        // root port memory window register
                    Name (TMPA, Zero)        // temporary address used
                    Name (ICMB, 0xFFFFFFFF)  // firmware status before
                    Name (ICMA, 0xFFFFFFFF)  // firmware status after

                    // Arg0 = NHI register base
                    Method (HAND, 1, Serialized)
                    {
                        OperationRegion (FWST, SystemMemory, (Arg0 + 0x00039944), 0x04)
                        Field (FWST, DWordAcc, NoLock, Preserve) { ICME, 32 }

                        Local6 = ICME
                        ICMB = Local6
                        ICMA = Local6
                        If ((Local6 == 0xFFFFFFFF))
                        {
                            STAT = 0x04
                        }
                        ElseIf ((Local6 & 0x80000000))
                        {
                            STAT = 0x05
                        }
                        Else
                        {
                            ICME = (Local6 | 0x06)
                            Local7 = 0x03E8
                            While ((Local7 && ((ICME & 0x80000000) == Zero)))
                            {
                                Sleep (One)
                                Local7--
                            }

                            ICMA = ICME
                            If (Local7) { STAT = 0x06 } Else { STAT = 0x07 }
                        }
                    }

                    // Does the 1 MB block at Arg0 overlap the bridge window in Arg1?
                    Method (OVLP, 2, NotSerialized)
                    {
                        Local0 = ((Arg1 & 0xFFF0) << 0x10)
                        Local1 = ((Arg1 & 0xFFF00000) | 0x000FFFFF)
                        If (((Local0 == Zero) || (Local0 > Local1))) { Return (Zero) }
                        If (((Arg0 > Local1) || ((Arg0 + 0x000FFFFF) < Local0))) { Return (Zero) }
                        Return (One)
                    }

                    // NHI has no address yet: map it briefly, hand over, restore.
                    // Arg0 ECAM base, Arg1 upstream bus, Arg2 downstream bus, Arg3 NHI bus
                    Method (TMAP, 4, Serialized)
                    {
                        OperationRegion (RPC, SystemMemory, (Arg0 + 0x000E0000), 0x24)
                        Field (RPC, DWordAcc, NoLock, Preserve) { Offset (0x04), RCMD, 32, Offset (0x20), RWIN, 32 }
                        OperationRegion (UPC, SystemMemory, (Arg0 + (Arg1 << 0x14)), 0x24)
                        Field (UPC, DWordAcc, NoLock, Preserve) { Offset (0x04), UCMD, 32, Offset (0x20), UWIN, 32 }
                        OperationRegion (D0C, SystemMemory, (Arg0 + (Arg2 << 0x14)), 0x24)
                        Field (D0C, DWordAcc, NoLock, Preserve) { Offset (0x04), ACMD, 32, Offset (0x20), AWIN, 32 }
                        OperationRegion (D1C, SystemMemory, ((Arg0 + (Arg2 << 0x14)) + 0x8000), 0x24)
                        Field (D1C, DWordAcc, NoLock, Preserve) { Offset (0x20), BWIN, 32 }
                        OperationRegion (D2C, SystemMemory, ((Arg0 + (Arg2 << 0x14)) + 0x00010000), 0x24)
                        Field (D2C, DWordAcc, NoLock, Preserve) { Offset (0x20), CWIN, 32 }
                        OperationRegion (NHC, SystemMemory, (Arg0 + (Arg3 << 0x14)), 0x14)
                        Field (NHC, DWordAcc, NoLock, Preserve) { Offset (0x04), NCM2, 32, Offset (0x10), NBA2, 32 }

                        WINR = RWIN
                        Local0 = ((WINR & 0xFFF0) << 0x10)
                        Local1 = ((WINR & 0xFFF00000) | 0x000FFFFF)
                        If ((((Local0 == Zero) || (Local0 > Local1)) || (WINR == 0xFFFFFFFF))) { STAT = 0x08  Return (Zero) }

                        // highest 1 MB block not used by the other downstream ports
                        Local2 = (Local1 & 0xFFF00000)
                        Local3 = Zero
                        While ((Local2 >= Local0))
                        {
                            If ((!OVLP (Local2, BWIN) && !OVLP (Local2, CWIN))) { Local3 = Local2  Break }
                            Local2 -= 0x00100000
                        }

                        If ((Local3 == Zero)) { STAT = 0x09  Return (Zero) }
                        TMPA = Local3

                        // save
                        Name (SAVE, Package (0x07) {})
                        SAVE [Zero] = (RCMD & 0xFFFF)
                        SAVE [One] = (UCMD & 0xFFFF)
                        SAVE [0x02] = UWIN
                        SAVE [0x03] = (ACMD & 0xFFFF)
                        SAVE [0x04] = AWIN
                        SAVE [0x05] = (NCM2 & 0xFFFF)
                        SAVE [0x06] = NBA2

                        // map
                        Local4 = ((Local3 >> 0x10) & 0xFFF0)
                        UWIN = WINR
                        AWIN = (Local4 | (Local4 << 0x10))
                        NBA2 = Local3
                        RCMD = (DerefOf (SAVE [Zero]) | 0x02)
                        UCMD = (DerefOf (SAVE [One]) | 0x02)
                        ACMD = (DerefOf (SAVE [0x03]) | 0x02)
                        NCM2 = (DerefOf (SAVE [0x05]) | 0x02)

                        HAND (Local3)

                        // restore
                        NCM2 = DerefOf (SAVE [0x05])
                        NBA2 = DerefOf (SAVE [0x06])
                        ACMD = DerefOf (SAVE [0x03])
                        AWIN = DerefOf (SAVE [0x04])
                        UCMD = DerefOf (SAVE [One])
                        UWIN = DerefOf (SAVE [0x02])
                        RCMD = DerefOf (SAVE [Zero])
                        Return (One)
                    }

                    // Reads the live bus numbers, because macOS renumbers them.
                    // STAT: 1 no bus, 2 wrong ID, 3 no BAR, 4 no status,
                    //       5 already handed over, 6 done, 7 timed out,
                    //       8 no root port memory window, 9 no free 1 MB slot
                    Method (ICMD, 0, Serialized)
                    {
                        Local0 = \_SB.PCI0.GPCB ()

                        // Root port 00:1C.0 -> upstream bridge bus
                        OperationRegion (RPCF, SystemMemory, (Local0 + 0x000E0019), One)
                        Field (RPCF, ByteAcc, NoLock, Preserve) { RSEC, 8 }
                        Local1 = RSEC
                        If (((Local1 == Zero) || (Local1 == 0xFF))) { STAT = One  Return (Zero) }

                        // Upstream bridge -> downstream port bus
                        OperationRegion (UPCF, SystemMemory, ((Local0 + (Local1 << 0x14)) + 0x19), One)
                        Field (UPCF, ByteAcc, NoLock, Preserve) { USEC, 8 }
                        Local2 = USEC
                        If (((Local2 == Zero) || (Local2 == 0xFF))) { STAT = One  Return (Zero) }

                        // DSB0 -> NHI bus
                        OperationRegion (DSCF, SystemMemory, ((Local0 + (Local2 << 0x14)) + 0x19), One)
                        Field (DSCF, ByteAcc, NoLock, Preserve) { DSEC, 8 }
                        Local3 = DSEC
                        BUSN = Local3
                        If (((Local3 == Zero) || (Local3 == 0xFF))) { STAT = One  Return (Zero) }

                        OperationRegion (NCFG, SystemMemory, (Local0 + (Local3 << 0x14)), 0x14)
                        Field (NCFG, DWordAcc, NoLock, Preserve)
                        {
                            NVID,   32,
                            NCMD,   32,
                            Offset (0x10),
                            NBAR,   32
                        }

                        VDID = NVID
                        CMDR = NCMD
                        BARR = NBAR
                        If (((VDID & 0xFFFF) != 0x8086)) { STAT = 0x02  Return (Zero) }
                        Local4 = (BARR & 0xFFFFFFF0)
                        If ((Local4 == 0xFFFFFFF0)) { STAT = 0x03  Return (Zero) }
                        If ((Local4 == Zero)) { TMAP (Local0, Local1, Local2, Local3)  Return (One) }

                        // Turn memory decode on for the access, restore afterwards
                        Local5 = (CMDR & 0xFFFF)
                        NCMD = (Local5 | 0x02)
                        HAND (Local4)
                        NCMD = Local5
                        Return (One)
                    }

                    Method (PUT4, 1, Serialized)
                    {
                        Name (BUFF, Buffer (0x04) {})
                        CreateDWordField (BUFF, Zero, VALU)
                        VALU = Arg0
                        Local0 = BUFF
                        Return (Local0)
                    }

                    Method (_RMV, 0, NotSerialized)
                    {
                        Return (Zero)
                    }

                    Method (_DSM, 4, Serialized)
                    {
                        If ((Arg2 == Zero))
                        {
                            Return (Buffer (One) { 0x03 })
                        }

                        ICMD ()
                        Local0 = Package ()
                        {
                            "built-in", Buffer (One) { 0x01 },
                            "power-save", Buffer (One) { 0x00 },
                            "ThunderboltDROM", Buffer () { 0xF2, 0x00, 0x00, 0x81, 0x19, 0x19, 0x14, 0x45, 0x11, 0x1B, 0xFB, 0x16, 0x0D, 0x01, 0x5A, 0x00, 0xF0, 0x00, 0x57, 0x84, 0x04, 0x01, 0x08, 0x81, 0x80, 0x02, 0x80, 0x00, 0x00, 0x00, 0x08, 0x82, 0x90, 0x01, 0x80, 0x00, 0x00, 0x00, 0x02, 0xC3, 0x02, 0xC4, 0x02, 0x85, 0x0B, 0x86, 0x20, 0x01, 0x00, 0x64, 0x00, 0x00, 0x00, 0x00, 0x00, 0x03, 0x87, 0x80, 0x02, 0xC8, 0x05, 0x89, 0x50, 0x00, 0x00, 0x05, 0x8A, 0x50, 0x00, 0x00, 0x02, 0xCB, 0x0A, 0x01, 0x48, 0x50, 0x20, 0x49, 0x6E, 0x63, 0x2E, 0x00, 0x15, 0x02, 0x5A, 0x32, 0x20, 0x4D, 0x69, 0x6E, 0x69, 0x20, 0x47, 0x34, 0x20, 0x52, 0x65, 0x66, 0x72, 0x65, 0x73, 0x68, 0x00 },
                            "ThunderboltConfig", Buffer () { 0x00, 0x02, 0x1C, 0x00, 0x02, 0x00, 0x05, 0x03, 0x01, 0x00, 0x04, 0x00, 0x05, 0x03, 0x02, 0x00, 0x03, 0x00, 0x05, 0x03, 0x01, 0x00, 0x00, 0x00, 0x03, 0x03, 0x02, 0x00, 0x01, 0x00, 0x02, 0x00 },
                            "linkDetails", Buffer () { 0x08, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00 },
                            "tb-icm-before", Buffer (0x04) {},
                            "tb-icm-after", Buffer (0x04) {},
                            "tb-stat", Buffer (0x04) {},
                            "tb-bus", Buffer (0x04) {},
                            "tb-vdid", Buffer (0x04) {},
                            "tb-cmd", Buffer (0x04) {},
                            "tb-bar0", Buffer (0x04) {},
                            "tb-win", Buffer (0x04) {},
                            "tb-temp", Buffer (0x04) {}
                        }
                        Local0 [0x0B] = PUT4 (ICMB)
                        Local0 [0x0D] = PUT4 (ICMA)
                        Local0 [0x0F] = PUT4 (STAT)
                        Local0 [0x11] = PUT4 (BUSN)
                        Local0 [0x13] = PUT4 (VDID)
                        Local0 [0x15] = PUT4 (CMDR)
                        Local0 [0x17] = PUT4 (BARR)
                        Local0 [0x19] = PUT4 (WINR)
                        Local0 [0x1B] = PUT4 (TMPA)
                        Return (Local0)
                    }
                }
            }
        }
    }
}
