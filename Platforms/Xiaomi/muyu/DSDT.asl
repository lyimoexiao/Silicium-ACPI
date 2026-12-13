DefinitionBlock ("DSDT.aml", "DSDT", 2, "QCOMM ", "SM8635 ", 4)
{
    Scope (\_SB)
    {
        Name (PSUB, "MTP08635")
        Name (EMUL, 0xFFFFFFFF)

        Device (GPU0)
        {
            Name (_HID, "MYUG0735")
            Name (_UID, Zero)
            Name (_CCA, Zero)
            Name (_DDN, "muyu Adreno 735")
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x03D00000, 0x00040000)
                Memory32Fixed (ReadWrite, 0x03D50000, 0x00010000)
                Memory32Fixed (ReadWrite, 0x03D6A000, 0x00026000)
                Memory32Fixed (ReadWrite, 0x03D90000, 0x0000A000)
                Memory32Fixed (ReadWrite, 0x03D9E000, 0x00001000)
                Memory32Fixed (ReadWrite, 0x03DA0000, 0x00040000)
                Memory32Fixed (ReadWrite, 0x03DE8000, 0x00001000)
                Memory32Fixed (ReadWrite, 0x0B280000, 0x00010000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x014C }
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x0073 }
            })
        }

        Device (DPU0)
        {
            Name (_HID, "MYUD0001")
            Name (_UID, Zero)
            Name (_CCA, Zero)
            Name (_DDN, "muyu Qualcomm DPU dual DSI")
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadOnly, 0x0AE01000, 0x00046000)
                Memory32Fixed (ReadOnly, 0x0AF08000, 0x00002000)
            })
        }

        Device (ADSP)
        {
            Name (_HID, "MYUA0001")
            Name (_UID, Zero)
            Name (_CCA, Zero)
            Name (_STA, 0x0F)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadOnly, 0x81D00000, 0x00200000)
            })
        }

        Device (MPWR)
        {
            Name (_HID, "MYUP0001")
            Name (_UID, Zero)
            Name (_CCA, Zero)
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadOnly, 0x0C400000, 0x00003000)
                Memory32Fixed (ReadWrite, 0x0C440000, 0x00008000)
            })
        }

        Device (AWID)
        {
            Name (_HID, "MYUM0001")
            Name (_UID, Zero)
            Name (_CCA, Zero)
            Name (_DDN, "muyu AW88261 identity diagnostics")
            Name (_DEP, Package () { \_SB.IC11 })
            Name (_CRS, ResourceTemplate ()
            {
                I2cSerialBusV2 (0x0034, ControllerInitiated, 400000, AddressingMode7Bit,
                                "\\_SB.IC11", 0, ResourceConsumer, , Exclusive)
                I2cSerialBusV2 (0x0035, ControllerInitiated, 400000, AddressingMode7Bit,
                                "\\_SB.IC11", 0, ResourceConsumer, , Exclusive)
                I2cSerialBusV2 (0x0036, ControllerInitiated, 400000, AddressingMode7Bit,
                                "\\_SB.IC11", 0, ResourceConsumer, , Exclusive)
                I2cSerialBusV2 (0x0037, ControllerInitiated, 400000, AddressingMode7Bit,
                                "\\_SB.IC11", 0, ResourceConsumer, , Exclusive)
            })
        }

        Device (MBLT)
        {
            Name (_HID, "MYUL0001")
            Name (_UID, Zero)
            Name (_DEP, Package () { \_SB.I2C0, \_SB.IC12 })
            Name (_CRS, ResourceTemplate ()
            {
                I2cSerialBusV2 (0x0011, ControllerInitiated, 400000,
                    AddressingMode7Bit, "\\_SB.I2C0", 0, ResourceConsumer, , Exclusive)
                I2cSerialBusV2 (0x0011, ControllerInitiated, 400000,
                    AddressingMode7Bit, "\\_SB.IC12", 0, ResourceConsumer, , Exclusive)
            })
        }
		
		Device (UFS0)
        {
            Alias (\_SB.EMUL, EMUL)

            Name (_HID, "QCOM24A5")
          //Name (_DEP, Package () { \_SB.PEP0 })
            Name (_UID, 0)
            Name (_CCA, 1)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x01D84000, 0x0001C000)

                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, ) { 0x129 }
            })

            Method (_SUB, 0, NotSerialized) { Return (\_SB.PSUB) }

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Device (DEV0)
            {
                Name (_ADR, 8)
                Name (_RMV, 0)
            }
        }

        //
        // Qualcomm TLMM GPIO controller (SM8650/SM8635).
        //
        Device (GIO0)
        {
            Name (_HID, "QCOM050D")
            Name (_UID, Zero)
            Name (_CCA, Zero)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x0F100000, 0x00300000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 0xF0 }
            })

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }

        Device (HALL)
        {
            Name (_HID, "MYUH0001")
            Name (_UID, Zero)
            Name (_DDN, "Xiaomi Pad 7 Pro lid and tablet sensors")
            Name (_DEP, Package () { \_SB.GIO0 })
            Name (_CRS, ResourceTemplate ()
            {
                GpioIo (Shared, PullDefault, 0, 0, IoRestrictionInputOnly, "\\_SB.GIO0", 0, ResourceConsumer, ,) { 99 }
                GpioIo (Shared, PullDefault, 0, 0, IoRestrictionInputOnly, "\\_SB.GIO0", 0, ResourceConsumer, ,) { 100 }
            })
        }

        Device (TSEN)
        {
            Name (_HID, "MYUT0002")
            Name (_UID, Zero)
            Name (_CCA, Zero)
            Name (_DDN, "SM8635 TSENS v2 thermal monitor")
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadOnly, 0x0C228000, 0x01FF)
                Memory32Fixed (ReadOnly, 0x0C222000, 0x01FF)
                Memory32Fixed (ReadOnly, 0x0C229000, 0x01FF)
                Memory32Fixed (ReadOnly, 0x0C223000, 0x01FF)
                Memory32Fixed (ReadOnly, 0x0C22A000, 0x01FF)
                Memory32Fixed (ReadOnly, 0x0C224000, 0x01FF)
            })
        }

        //
        // SM8635 PCIe0 root complex and the WCN7850 Wi-Fi 7 endpoint.
        //
        // ECAM is deliberately not placed in _CRS.  ACPI describes ECAM with
        // MCFG; listing it here would make Windows treat it as an assignable
        // PCI MMIO window.  EFI programs iATU CFG0 as a linear ECAM for bus
        // 0..1 at 0x60100000 with 1 MiB per bus, and MCFG.aml describes the
        // same range.  See Resources/Drivers/muyu-radio/PCIE.md.
        //
        Device (PCI0)
        {
            Name (_HID, "PNP0A08")
            Name (_CID, "PNP0A03")
            Name (_UID, Zero)
            Name (_SEG, Zero)
            Name (_BBN, Zero)
            Name (_CCA, One)
            Name (_DDN, "SM8635 PCIe0 root complex")
            Name (_DEP, Package () { \_SB.MPWR, \_SB.GIO0 })

            //
            // INTx A..D are GIC SPI 149..152, i.e. ACPI GSIV 181..184
            // (GSIV = SPI + 32).  MSI is the normal path for WCN7850 and is
            // described by IORT.
            //
            Name (_PRT, Package ()
            {
                Package (0x04) { 0xFFFF, Zero, Zero, 0xB5 },
                Package (0x04) { 0xFFFF, One,  Zero, 0xB6 },
                Package (0x04) { 0xFFFF, 0x02, Zero, 0xB7 },
                Package (0x04) { 0xFFFF, 0x03, Zero, 0xB8 }
            })

            Method (_CRS, 0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x60300000, 0x03D00000)
                    // RC0 global interrupt: GIC SPI 140 -> GSIV 172.
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 0xAC }
                    WordBusNumber (ResourceProducer, MinFixed, MaxFixed, PosDecode,
                        0x0000, 0x0000, 0x0001, 0x0000, 0x0002, ,, )
                })
                Return (RBUF)
            }

            Method (_STA, 0, NotSerialized) { Return (0x0F) }

            //
            // Root port 00:00.0.  The WCN7850 sits at 01:00.0.
            //
            Device (RP0)
            {
                Name (_ADR, Zero)
                Name (_DDN, "PCIe0 root port 00:00.0")

                Name (_PRT, Package ()
                {
                    Package (0x04) { Zero, Zero, Zero, 0xB5 },
                    Package (0x04) { Zero, One,  Zero, 0xB6 },
                    Package (0x04) { Zero, 0x02, Zero, 0xB7 },
                    Package (0x04) { Zero, 0x03, Zero, 0xB8 }
                })

                Device (WLAN)
                {
                    Name (_ADR, Zero)
                    Name (_DDN, "Qualcomm WCN7850 Wi-Fi 7 17CB:1107")
                    //
                    // The Windows Qualcomm package matches the PCI-generated
                    // hardware ID PCI\VEN_17CB&DEV_1107.  A PCI child must use
                    // _ADR and must not also carry _HID, so the identity is
                    // exposed through _DDN; PCI enumeration remains the
                    // authoritative source of the device ID.
                    //
                    Name (_STA, 0x0F)
                    //
                    // WLAN_EN is TLMM GPIO 35 and BT_EN is GPIO 156, and the
                    // PMIC rails are documented in PCIE.md.  No ACPI power
                    // resource or GPIO consumer is claimed here because the
                    // Windows driver contract for those rails is not proven;
                    // EFI/board power sequencing must own them until then.
                    //
                }
            }
        }

        //
        // QUPv3 GENI I2C controllers used by muyu.
        //
        OperationRegion (Q0CB, SystemMemory, 0x00123000, 0x1C)
        Field (Q0CB, DWordAcc, NoLock, Preserve)
        {
            Q0MA, 32, Q0SA, 32, Q0CO, 32, Offset (0x18), Q0CX, 32
        }
        OperationRegion (Q0VR, SystemMemory, 0x00152008, 0x04)
        Field (Q0VR, DWordAcc, NoLock, Preserve) { Q0VT, 32 }
        OperationRegion (Q1CB, SystemMemory, 0x00123150, 0x1C)
        Field (Q1CB, DWordAcc, NoLock, Preserve)
        {
            Q1MA, 32, Q1SA, 32, Q1CO, 32, Offset (0x18), Q1CX, 32
        }
        OperationRegion (Q1VR, SystemMemory, 0x00152010, 0x04)
        Field (Q1VR, DWordAcc, NoLock, Preserve) { Q1VT, 32 }
        Method (Q0CK, 0, Serialized)
        {
            If ((Q0MA | Q0SA | Q0CO | Q0CX) & 0xD0000000) { Return (Zero) }
            Return (Q0VT)
        }
        Method (Q1CK, 0, Serialized)
        {
            If ((Q1MA | Q1SA | Q1CO | Q1CX) & 0xD0000000) { Return (Zero) }
            Return (Q1VT)
        }

        Device (I2C0)
        {
            Name (_HID, "MYUI0000")
            Name (_UID, Zero)
            Name (_CCA, Zero)
            Name (_DDN, "muyu QUP0 SE0 I2C KTZ8866 and WCD939x")
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x00A80000, 0x00004000)
                Memory32Fixed (ReadOnly,  0x00118004, 0x00000048)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x181 }
            })
            Method (GCLK, 0, NotSerialized) { Return (\_SB.Q0CK ()) }
        }

        Device (I2C3)
        {
            Name (_HID, "MYUI0003")
            Name (_UID, 0x03)
            Name (_CCA, Zero)
            Name (_DDN, "muyu QUP0 SE3 I2C diagnostics")
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x00A8C000, 0x00004000)
                Memory32Fixed (ReadOnly,  0x00118284, 0x00000048)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x184 }
            })
            Method (GCLK, 0, NotSerialized) { Return (\_SB.Q0CK ()) }
            Device (NANO)
            {
                Name (_HID, "MYUK0001")
                Name (_UID, Zero)
                Name (_DDN, "muyu Nanosic 803 frame diagnostics")
                Name (_CRS, ResourceTemplate ()
                {
                    I2cSerialBusV2 (0x004C, ControllerInitiated, 400000,
                        AddressingMode7Bit, "\\_SB.I2C3", 0, ResourceConsumer, , Exclusive)
                })
            }
        }

        Device (I2C8)
        {
            Name (_HID, "MYUI0008")
            Name (_UID, 0x08)
            Name (_CCA, Zero)
            Name (_DDN, "muyu QUP1 SE0 I2C OV32D40 and EEPROM")
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x00880000, 0x00004000)
                Memory32Fixed (ReadOnly,  0x0011E004, 0x00000048)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x195 }
            })
            Method (GCLK, 0, NotSerialized) { Return (\_SB.Q1CK ()) }
        }

        Device (IC11)
        {
            Name (_HID, "MYUI000B")
            Name (_UID, 0x0B)
            Name (_CCA, Zero)
            Name (_DDN, "muyu QUP1 SE3 I2C AW88261 x4")
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x0088C000, 0x00004000)
                Memory32Fixed (ReadOnly,  0x0011E3AC, 0x00000048)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x269 }
            })
            Method (GCLK, 0, NotSerialized) { Return (\_SB.Q1CK ()) }
        }

        Device (IC12)
        {
            Name (_HID, "MYUI000C")
            Name (_UID, 0x0C)
            Name (_CCA, Zero)
            Name (_DDN, "muyu QUP1 SE4 I2C KTZ8866 and FM19511")
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x00890000, 0x00004000)
                Memory32Fixed (ReadOnly,  0x0011E4E4, 0x00000048)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x26A }
            })
            Method (GCLK, 0, NotSerialized) { Return (\_SB.Q1CK ()) }
        }

        //
        // QUPv3 GENI SPI controller for the Novatek NT36532E touch panel.
        // The Qualcomm WOA qcspi driver matches QCOM060E as a hardware ID.
        //
        Device (SPI4)
        {
            Name (_HID, "QCOM060E")
            Name (_UID, 0x04)
            Name (_STR, Unicode ("QUP_1_SE_4"))
            Name (_CCA, Zero)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x00A90000, 0x00004000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x185 }
            })

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Device (TSC0)
            {
                Name (_HID, "NTTS3653")
                Name (_UID, Zero)
                Name (_DDN, "Novatek NT36532 SPI touchscreen")

                Name (_CRS, ResourceTemplate ()
                {
                    SpiSerialBusV2 (0x0000, PolarityLow, FourWireMode, 0x08,
                        ControllerInitiated, 0x0124F800, ClockPolarityLow,
                        ClockPhaseFirst, "\\_SB.SPI4",
                        0x00, ResourceConsumer, , Exclusive,
                        )
                })
            }
        }

        //
        // Debug UART (QUPv3 SE5).
        //
        Device (UR10)
        {
            Name (_HID, "MYUU0010")
            Name (_UID, 0x0A)
            Name (_CCA, Zero)
            Name (_DDN, "SM8635 QUPv3 UART10 Bluetooth transport")
            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x00888000, 0x00004000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x0268 }
            })
        }

        Device (URT5)
        {
            Name (_HID, "QCOM0616")
            Name (_CID, "QCOMFFED")
            Name (_UID, 0x05)
            Name (_CCA, Zero)

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x00A94000, 0x00004000)
                Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive) { 0x186 }
            })

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }
		
        Device (CPU0)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 0)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU1)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 1)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU2)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 2)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU3)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 3)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU4)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 4)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU5)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 5)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU6)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 6)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }

        Device (CPU7)
        {
            Name (_HID, "ACPI0007")
            Name (_UID, 7)

            Method (_STA, 0, NotSerialized) { Return (0x0F) }
        }
		
		Name (QUFN, Zero)
		Name (DPP0, Buffer (One)
		{
			 0x00                                             // .
		})
		Name (DPP1, Buffer (One)
		{
			 0x00                                             // .
		})
		Name (MPP0, Buffer (One)
		{
			 0x00                                             // .
		})
		Name (MPP1, Buffer (One)
		{
			 0x00                                             // .
		})
		Name (HPDB, Zero)
		Name (HPDS, Buffer (One)
		{
			 0x00                                             // .
		})
		Name (PINA, Zero)
		Name (DPPN, 0x0D)
		Name (CCST, Buffer (One)
		{
			 0x02                                             // .
		})
		Name (PORT, Buffer (One)
		{
			 0x02                                             // .
		})
		Name (HIRQ, Buffer (One)
		{
			 0x00                                             // .
		})
		Name (HSFL, Buffer (One)
		{
			 0x00                                             // .
		})
		Name (USBC, Buffer (One)
		{
			 0x0B                                             // .
		})
		Name (MUXC, Buffer (One)
		{
			 0x00                                             // .
		})
		Device (URS0)
		{
			Name (_HID, "QCOM0497")  // _HID: Hardware ID
			Name (_CID, "PNP0CA1")  // _CID: Compatible ID
			Alias (PSUB, _SUB)
			Name (_UID, Zero)  // _UID: Unique ID
			Name (_CCA, Zero)  // _CCA: Cache Coherency Attribute
			Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
			{
				Memory32Fixed (ReadWrite,
					0x0A600000,         // Address Base
					0x00100000,         // Address Length
					)
			})
			Device (USB0)
			{
				Name (_ADR, Zero)  // _ADR: Address
				Name (_S0W, Zero)
				OperationRegion (DWC3, SystemMemory, 0x0A60C100, 0x0200)
				Field (DWC3, DWordAcc, NoLock, Preserve)
				{
					Offset (0x10),
					GCTL, 32,
					Offset (0x100),
					GU2P, 32,
					Offset (0x1C0),
					GU3P, 32
				}

				Method (HRES, 0, Serialized)
				{
					Local0 = GCTL
					If ((Local0 & 0x3800) != 0x1000)
					{
						Return (One)
					}
					Local1 = GU2P
					Local2 = GU3P
					If (((Local1 | Local2) & 0x80000000) != Zero)
					{
						Return (One)
					}
					If ((GCTL != Local0) || (GU2P != Local1) || (GU3P != Local2))
					{
						Return (One)
					}
					If ((Local0 & 0x05) != 0x05) { GCTL = Local0 | 0x05 }
					If (Local1 & 0x0140) { GU2P = Local1 & 0xFFFFFEBF }
					If ((Local2 & 0x08000400) != 0x08000400) { GU3P = Local2 | 0x08000400 }
					If (((GCTL & 0x3805) != 0x1005) || (GU2P & 0x80000140) ||
					    ((GU3P & 0x88000400) != 0x08000400))
					{
						Return (One)
					}
					Return (Zero)
				}
				Name (_PLD, Package (0x01)  // _PLD: Physical Location of Device
				{
					ToPLD (
						PLD_Revision           = 0x2,
						PLD_IgnoreColor        = 0x1,
						PLD_Red                = 0x0,
						PLD_Green              = 0x0,
						PLD_Blue               = 0x0,
						PLD_Width              = 0x0,
						PLD_Height             = 0x0,
						PLD_UserVisible        = 0x1,
						PLD_Dock               = 0x0,
						PLD_Lid                = 0x0,
						PLD_Panel              = "BACK",
						PLD_VerticalPosition   = "CENTER",
						PLD_HorizontalPosition = "LEFT",
						PLD_Shape              = "VERTICALRECTANGLE",
						PLD_GroupOrientation   = 0x0,
						PLD_GroupToken         = 0x0,
						PLD_GroupPosition      = 0x0,
						PLD_Bay                = 0x0,
						PLD_Ejectable          = 0x0,
						PLD_EjectRequired      = 0x0,
						PLD_CabinetNumber      = 0x0,
						PLD_CardCageNumber     = 0x0,
						PLD_Reference          = 0x0,
						PLD_Rotation           = 0x0,
						PLD_Order              = 0x0,
						PLD_VerticalOffset     = 0xFFFF,
						PLD_HorizontalOffset   = 0xFFFF)

				})
				Name (_UPC, Package (0x04)  // _UPC: USB Port Capabilities
				{
					One, 
					0x09, 
					Zero, 
					Zero
				})
				Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
				{
					Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, ,, )
					{
						0x000000A5,
					}
					Interrupt (ResourceConsumer, Level, ActiveHigh, SharedAndWake, ,, )
					{
						0x000000A2,
					}
					Interrupt (ResourceConsumer, Level, ActiveHigh, SharedAndWake, ,, )
					{
						0x00000211,
					}
					Interrupt (ResourceConsumer, Edge, ActiveHigh, SharedAndWake, ,, )
					{
						0x0000020F,
					}
					Interrupt (ResourceConsumer, Edge, ActiveHigh, SharedAndWake, ,, )
					{
						0x0000020E,
					}
				})
				Method (_STA, 0, NotSerialized)  // _STA: Status
				{
					Return (0x0F)
				}

				Device (RHUB)
				{
					Name (_ADR, Zero)  // _ADR: Address

					Method (ULPM, 3, NotSerialized)
					{
						If (Arg0 == ToUUID ("ce2ee385-00e6-48cb-9f05-2edb927c4899"))
						{
							If (Arg2 == Zero)
							{
								If (Arg1 == Zero) { Return (Buffer () { 0x21 }) }
								Return (Buffer () { 0x01 })
							}
							If ((Arg1 == Zero) && (Arg2 == 0x05)) { Return (One) }
						}
						Return (Buffer () { 0x00 })
					}

					Device (PRT1)
					{
						Method (_DSM, 4, Serialized)
						{
							Return (^^ULPM (Arg0, Arg1, Arg2))
						}
						Name (_ADR, One)  // _ADR: Address
						Name (_UPC, Package (0x04)  // _UPC: USB Port Capabilities
						{
							One,
							0x09,
							Zero,
							Zero
						})
						Name (_PLD, Package (0x01)  // _PLD: Physical Location of Device
						{
							ToPLD (
								PLD_Revision           = 0x2,
								PLD_IgnoreColor        = 0x1,
								PLD_Red                = 0x0,
								PLD_Green              = 0x0,
								PLD_Blue               = 0x0,
								PLD_Width              = 0x0,
								PLD_Height             = 0x0,
								PLD_UserVisible        = 0x1,
								PLD_Dock               = 0x0,
								PLD_Lid                = 0x0,
								PLD_Panel              = "BACK",
								PLD_VerticalPosition   = "CENTER",
								PLD_HorizontalPosition = "LEFT",
								PLD_Shape              = "VERTICALRECTANGLE",
								PLD_GroupOrientation   = 0x0,
								PLD_GroupToken         = 0x0,
								PLD_GroupPosition      = 0x0,
								PLD_Bay                = 0x0,
								PLD_Ejectable          = 0x0,
								PLD_EjectRequired      = 0x0,
								PLD_CabinetNumber      = 0x0,
								PLD_CardCageNumber     = 0x0,
								PLD_Reference          = 0x0,
								PLD_Rotation           = 0x0,
								PLD_Order              = 0x0,
								PLD_VerticalOffset     = 0xFFFF,
								PLD_HorizontalOffset   = 0xFFFF)
						})
					}

					Device (PRT2)
					{
						Name (_ADR, 0x02)
						Name (_UPC, Package () { One, 0x09, Zero, Zero })
						Method (_PLD, 0, NotSerialized) { Return (\_SB.URS0.USB0.RHUB.PRT1._PLD) }
						Method (_DSM, 4, Serialized)
						{
							Return (^^ULPM (Arg0, Arg1, Arg2))
						}
					}
				}

				Method (DPM0, 1, NotSerialized)
				{
					DPP0 = Arg0
				}

				Method (CCVL, 0, NotSerialized)
				{
					Return (CCST) /* \_SB_.CCST */
				}

				Method (HSEN, 0, NotSerialized)
				{
					Return (HSFL) /* \_SB_.HSFL */
				}

				Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
				{
					If (Arg0 == ToUUID ("ce2ee385-00e6-48cb-9f05-2edb927c4899"))
					{
						If (Arg2 == Zero)
						{
							If (Arg1 == Zero) { Return (Buffer () { 0x1F }) }
							Return (Buffer () { 0x01 })
						}
						If ((Arg1 == Zero) && (Arg2 == One)) { Return (HRES ()) }
						If ((Arg2 == 0x02) || (Arg2 == 0x03)) { Return (Zero) }
						If (Arg2 == 0x04) { Return (0x02) }
					}
					Return (Buffer () { 0x00 })
				}

				Method (PHYC, 0, NotSerialized)
				{
					Return (Package () {})
				}
			}

			Device (UFN0)
			{
				Name (_ADR, One)  // _ADR: Address
				Name (_S0W, 0x03)  // _S0W: S0 Device Wake State
				Name (_PLD, Package (0x01)  // _PLD: Physical Location of Device
				{
					ToPLD (
						PLD_Revision           = 0x2,
						PLD_IgnoreColor        = 0x1,
						PLD_Red                = 0x0,
						PLD_Green              = 0x0,
						PLD_Blue               = 0x0,
						PLD_Width              = 0x0,
						PLD_Height             = 0x0,
						PLD_UserVisible        = 0x1,
						PLD_Dock               = 0x0,
						PLD_Lid                = 0x0,
						PLD_Panel              = "BACK",
						PLD_VerticalPosition   = "CENTER",
						PLD_HorizontalPosition = "LEFT",
						PLD_Shape              = "VERTICALRECTANGLE",
						PLD_GroupOrientation   = 0x0,
						PLD_GroupToken         = 0x0,
						PLD_GroupPosition      = 0x0,
						PLD_Bay                = 0x0,
						PLD_Ejectable          = 0x0,
						PLD_EjectRequired      = 0x0,
						PLD_CabinetNumber      = 0x0,
						PLD_CardCageNumber     = 0x0,
						PLD_Reference          = 0x0,
						PLD_Rotation           = 0x0,
						PLD_Order              = 0x0,
						PLD_VerticalOffset     = 0xFFFF,
						PLD_HorizontalOffset   = 0xFFFF)

				})
				Name (_UPC, Package (0x04)  // _UPC: USB Port Capabilities
				{
					One, 
					0x09, 
					Zero, 
					Zero
				})
				Name (_CRS, ResourceTemplate ()  // _CRS: Current Resource Settings
				{
					Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, ,, )
					{
						0x000000A5,
					}
					Interrupt (ResourceConsumer, Level, ActiveHigh, SharedAndWake, ,, )
					{
						0x000000A2,
					}
				})
				Method (CCVL, 0, NotSerialized)
				{
					Return (CCST) /* \_SB_.CCST */
				}

				Method (_DSM, 4, Serialized)  // _DSM: Device-Specific Method
				{
					Local0 = (Arg0 == ToUUID ("fe56cfeb-49d5-4378-a8a2-2978dbe54ad2"))
					If (Local0 || (Arg0 == ToUUID ("18de299f-9476-4fc9-b43b-8aeb713ed751")))
					{
						If (Arg2 == Zero)
						{
							If (Arg1 == Zero) { Return (Buffer () { 0x03 }) }
							Return (Buffer () { 0x01 })
						}
						If (Arg2 == One)
						{
							If (Local0) { Return (0x20) }
							Return (0x39)
						}
					}
					Return (Buffer () { 0x00 })
				}

				Method (PHYC, 0, NotSerialized)
				{
					Return (Package () {})
				}
			}
		}
    }	
}
