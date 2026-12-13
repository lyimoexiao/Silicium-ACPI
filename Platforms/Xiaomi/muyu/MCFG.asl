/*
 * SM8635 PCIe0 ECAM description.
 *
 * EFI programs iATU CFG0 as a linear ECAM for bus 0..1:
 *
 *   0x60100000 + 0x00200000   bus 0..1   (1 MiB per bus)
 *
 * That range ends at 0x602FFFFF, immediately before the non-prefetchable
 * MMIO32 window at 0x60300000.  It overlaps the unused 0x60200000 I/O
 * window; PCIE.md confirms EFI does not expose that I/O window.
 *
 * EFI uses CPU base 0x60100000, limit 0x601FFFFF and target 0.  Hardware
 * config reads for 00:00.0 and 01:00.0 are validated before the root bridge
 * is published.  This table is linked by AcpiTables.inf.
 */
[0004]                          Signature : "MCFG"
[0004]                       Table Length : 0000003C
[0001]                           Revision : 01
[0001]                           Checksum : 00
[0006]                             Oem ID : "QCOM  "
[0008]                       Oem Table ID : "SM8635 "
[0004]                       Oem Revision : 00000001
[0004]                    Asl Compiler ID : "INTL"
[0004]              Asl Compiler Revision : 20260930

[0008]                           Reserved : 0000000000000000

[0008]                       Base Address : 0000000060100000
[0002]               Segment Group Number : 0000
[0001]                   Start Bus Number : 00
[0001]                     End Bus Number : 01
[0004]                           Reserved : 00000000
