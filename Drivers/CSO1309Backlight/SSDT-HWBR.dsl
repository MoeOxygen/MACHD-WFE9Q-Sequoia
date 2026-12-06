// MateBook X Pro 2021, local DSDT HUAWEI/TGL-ULT revision 2.
// H_EC._Q0A calls LPCB.HBRT(4), _Q0B calls LPCB.HBRT(3).
// Existing VoodooPS2Keyboard 2.3.7 accepts 0x04xx as extended make+break.
// Only fills the firmware's absent optional hook; no EC query renames.
DefinitionBlock ("", "SSDT", 2, "LOCAL", "HWBR", 1)
{
    External (\_SB.PC00.LPCB, DeviceObj)
    External (\_SB.PC00.LPCB.PS2K, DeviceObj)
    Scope (\_SB.PC00.LPCB)
    {
        Method (HBRT, 1, NotSerialized)
        {
            If (_OSI ("Darwin"))
            {
                If (Arg0 == 0x04) { Notify (PS2K, 0x0405) }
                ElseIf (Arg0 == 0x03) { Notify (PS2K, 0x0406) }
            }
        }
    }
}
