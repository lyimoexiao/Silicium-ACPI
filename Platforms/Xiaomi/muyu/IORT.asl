/*
 * SM8635 PCIe0 I/O remapping table.
 *
 * Sources:
 *   - sm8650.dtsi pcie0 iommu-map:
 *       RID 0x0000 -> APPS SMMU SID 0x1400
 *       RID 0x0100 -> APPS SMMU SID 0x1401
 *   - sm8650.dtsi pcie0 msi-map:
 *       RID 0x0000 -> ITS DeviceID 0x1400
 *       RID 0x0100 -> ITS DeviceID 0x1401
 *   - sm8650.dtsi apps_smmu: base 0x15000000, span 0x100000, MMU-500
 *   - Palawan APIC.aml: MADT GIC ITS translation ID 0 at 0x17140000
 *
 * The SMMU global interrupt is GIC SPI 65, i.e. GSIV 97 (0x61), level.
 * Context and PMU interrupt arrays are intentionally empty: the exact
 * context-bank GSIV assignment has not been verified on this board, and
 * Windows does not need them for basic DMA translation.  The ITS node is
 * the MADT ITS 0 group; its DeviceID mapping is the DTS msi-map value.
 */
[0004]                          Signature : "IORT"
[0004]                       Table Length : 00000108
[0001]                           Revision : 03
[0001]                           Checksum : 00
[0006]                             Oem ID : "QCOM  "
[0008]                       Oem Table ID : "SM8635 "
[0004]                       Oem Revision : 00000001
[0004]                    Asl Compiler ID : "INTL"
[0004]              Asl Compiler Revision : 20260930

[0004]                         Node Count : 00000003
[0004]                        Node Offset : 00000030
[0004]                           Reserved : 00000000

/*
 * Root complex node (type 2, revision 0, length 76).
 * PCI segment 0, DMA coherent, two RID -> SMMU SID mappings.
 */
[0001]                               Type : 02
[0002]                             Length : 004C
[0001]                           Revision : 00
[0004]                         Identifier : 00000001
[0004]                      Mapping Count : 00000002
[0004]                     Mapping Offset : 00000024

[0008]                  Memory Properties : [IORT Memory Access Properties]
[0004]                    Cache Coherency : 00000001
[0001]              Hints (decoded below) : 00
                                Transient : 0
                           Write Allocate : 0
                            Read Allocate : 0
                                 Override : 0
[0002]                           Reserved : 0000
[0001]       Memory Flags (decoded below) : 01
                                Coherency : 1
                         Device Attribute : 0
            Ensured Coherency of Accesses : 0
[0004]                      ATS Attribute : 00000000
[0004]                 PCI Segment Number : 00000000
[0001]                  Memory Size Limit : 20
[0002]                 PASID Capabilities : 0000
[0001]                           Reserved : 00

[0004]                         Input base : 00000000
[0004]                           ID Count : 00000001
[0004]                        Output Base : 00001400
[0004]                   Output Reference : 0000007C
[0004]              Flags (decoded below) : 00000000
                           Single Mapping : 0

[0004]                         Input base : 00000100
[0004]                           ID Count : 00000001
[0004]                        Output Base : 00001401
[0004]                   Output Reference : 0000007C
[0004]              Flags (decoded below) : 00000000
                           Single Mapping : 0

/*
 * APPS SMMUv2 node (type 3, revision 0, length 96, MMU-500).
 * Two SID mappings -> ITS DeviceIDs 0x1400..0x1401.  Each ID Count is a
 * count, not an inclusive last ID, so a single SID always uses count 1.
 */
[0001]                               Type : 03
[0002]                             Length : 0074
[0001]                           Revision : 00
[0004]                         Identifier : 00000002
[0004]                      Mapping Count : 00000002
[0004]                     Mapping Offset : 0000004C

[0008]                       Base Address : 0000000015000000
[0008]                               Span : 0000000000100000
[0004]                              Model : 00000003
[0004]              Flags (decoded below) : 00000000
                            DVM Supported : 0
                            Coherent Walk : 0
[0004]            Global Interrupt Offset : 0000003C
[0004]            Context Interrupt Count : 00000000
[0004]           Context Interrupt Offset : 00000000
[0004]                PMU Interrupt Count : 00000000
[0004]               PMU Interrupt Offset : 00000000

[0004]                            NSgIrpt : 00000061
[0004]      NSgIrpt Flags (decoded below) : 00000000
                           Edge Triggered : 0
[0004]                         NSgCfgIrpt : 00000000
[0004]   NSgCfgIrpt Flags (decoded below) : 00000000
                           Edge Triggered : 0

[0004]                         Input base : 00001400
[0004]                           ID Count : 00000001
[0004]                        Output Base : 00001400
[0004]                   Output Reference : 000000F0
[0004]              Flags (decoded below) : 00000000
                           Single Mapping : 0

[0004]                         Input base : 00001401
[0004]                           ID Count : 00000001
[0004]                        Output Base : 00001401
[0004]                   Output Reference : 000000F0
[0004]              Flags (decoded below) : 00000000
                           Single Mapping : 0

/*
 * ITS group node (type 0, revision 1, length 24): MADT ITS 0.
 */
[0001]                               Type : 00
[0002]                             Length : 0018
[0001]                           Revision : 01
[0004]                         Identifier : 00000003
[0004]                      Mapping Count : 00000000
[0004]                     Mapping Offset : 00000000

[0004]                          ItsCount : 00000001
[0004]                        Identifiers : 00000000
