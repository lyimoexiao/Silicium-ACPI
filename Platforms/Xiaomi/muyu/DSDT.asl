DefinitionBlock ("DSDT.aml", "DSDT", 2, "QCOMM ", "SM8635 ", 3)
{
    Scope (\_SB)
    {
        Name (PSUB, "MTP08635")
        Name (EMUL, 0xFFFFFFFF)
		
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
        // QCOM050D is the hardware ID; the in-box qcgpio_i driver matches
        // QCOMFFEB as a compatible ID.
        //
        Device (GIO0)
        {
            Name (_HID, "QCOM050D")
            Name (_CID, "QCOMFFEB")
            Name (_UID, Zero)
            Name (_CCA, Zero)

            Method (_CRS, 0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x0F100000, 0x00300000)
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared, ,, )
                    {
                        0x000000F0,
                    }
                })
                Return (RBUF)
            }

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }

        //
        // QUPv3 GENI I2C controllers used by muyu.
        //
        Device (I2C0)
        {
            Name (_HID, "QCOM0511")
            Name (_CID, "QCOMFFEA")
            Name (_UID, Zero)
            Name (_CCA, Zero)

            Method (_CRS, 0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x00A80000, 0x00004000)
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
                    {
                        0x00000181,
                    }
                })
                Return (RBUF)
            }

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }

        Device (I2C3)
        {
            Name (_HID, "QCOM0511")
            Name (_CID, "QCOMFFEA")
            Name (_UID, 0x03)
            Name (_CCA, Zero)

            Method (_CRS, 0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x00A8C000, 0x00004000)
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
                    {
                        0x00000184,
                    }
                })
                Return (RBUF)
            }

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }

        Device (I2C8)
        {
            Name (_HID, "QCOM0511")
            Name (_CID, "QCOMFFEA")
            Name (_UID, 0x08)
            Name (_CCA, Zero)

            Method (_CRS, 0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x00880000, 0x00004000)
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
                    {
                        0x00000195,
                    }
                })
                Return (RBUF)
            }

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }

        Device (IC11)
        {
            Name (_HID, "QCOM0511")
            Name (_CID, "QCOMFFEA")
            Name (_UID, 0x0B)
            Name (_CCA, Zero)

            Method (_CRS, 0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x0088C000, 0x00004000)
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
                    {
                        0x00000269,
                    }
                })
                Return (RBUF)
            }

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }

        Device (IC12)
        {
            Name (_HID, "QCOM0511")
            Name (_CID, "QCOMFFEA")
            Name (_UID, 0x0C)
            Name (_CCA, Zero)

            Method (_CRS, 0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x00890000, 0x00004000)
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
                    {
                        0x0000026A,
                    }
                })
                Return (RBUF)
            }

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }
        }

        //
        // QUPv3 GENI SPI controller for the Novatek NT36532E touch panel.
        // The Qualcomm WOA qcspi driver matches QCOM060E as a hardware ID.
        //
        Device (SPI4)
        {
            Name (_HID, "QCOM060E")
            Name (_CID, "QCOMFFEC")
            Name (_UID, 0x04)
            Name (_CCA, Zero)

            Method (_CRS, 0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x00A90000, 0x00004000)
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
                    {
                        0x00000185,
                    }
                })
                Return (RBUF)
            }

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Device (TSC0)
            {
                Name (_HID, "NTTS3653")
                Name (_UID, Zero)
                Name (_DDN, "Novatek NT36532 SPI touchscreen")
                Name (_DEP, Package (0x01)
                {
                    \_SB.GIO0
                })

                Name (_CRS, ResourceTemplate ()
                {
                    SpiSerialBusV2 (0x0000, PolarityLow, FourWireMode, 0x08,
                        ControllerInitiated, 0x0124F800, ClockPolarityLow,
                        ClockPhaseFirst, "\\_SB.SPI4",
                        0x00, ResourceConsumer, , Exclusive,
                        )
                    GpioInt (Edge, ActiveHigh, Exclusive, PullNone, 0x0000,
                        "\\_SB.GIO0", 0x00, ResourceConsumer, ,
                        )
                        {
                            0x0036
                        }
                })
            }
        }

        //
        // Debug UART (QUPv3 SE5).
        //
        Device (URT5)
        {
            Name (_HID, "QCOM0616")
            Name (_CID, "QCOMFFED")
            Name (_UID, 0x05)
            Name (_CCA, Zero)

            Method (_CRS, 0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x00A94000, 0x00004000)
                    Interrupt (ResourceConsumer, Level, ActiveHigh, Exclusive, ,, )
                    {
                        0x00000186,
                    }
                })
                Return (RBUF)
            }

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
			Name (_CID, Package (0x02)  // _CID: Compatible ID
			{
				"PNP0CA1",
				"QCOMFFE1"
			})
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

					Device (PRT1)
					{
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
					Switch (ToBuffer (Arg0))
					{
						Case (ToUUID ("ce2ee385-00e6-48cb-9f05-2edb927c4899") /* USB Controller */){                            Switch (ToInteger (Arg2))
							{
								Case (Zero)
								{
									Switch (ToInteger (Arg1))
									{
										Case (Zero)
										{
											Return (Buffer (One)
											{
												 0x1D                                             // .
											})
											Break
										}
										Default
										{
											Return (Buffer (One)
											{
												 0x01                                             // .
											})
											Break
										}

									}

									Return (Buffer (One)
									{
										 0x00                                             // .
									})
									Break
								}
								Case (0x02)
								{
									Return (Zero)
									Break
								}
								Case (0x03)
								{
									Return (Zero)
									Break
								}
								Case (0x04)
								{
									Return (0x02)
									Break
								}
								Default
								{
									Return (Buffer (One)
									{
										 0x00                                             // .
									})
									Break
								}

							}
						}
						Default
						{
							Return (Buffer (One)
							{
								 0x00                                             // .
							})
							Break
						}

					}
				}

				Method (PHYC, 0, NotSerialized)
				{
					Name (CFG0, Package (0x00){})
					Return (CFG0) /* \_SB_.URS0.USB0.PHYC.CFG0 */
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
					Switch (ToBuffer (Arg0))
					{
						Case (ToUUID ("fe56cfeb-49d5-4378-a8a2-2978dbe54ad2") /* Unknown UUID */){                            Switch (ToInteger (Arg2))
							{
								Case (Zero)
								{
									Switch (ToInteger (Arg1))
									{
										Case (Zero)
										{
											Return (Buffer (One)
											{
												 0x03                                             // .
											})
											Break
										}
										Default
										{
											Return (Buffer (One)
											{
												 0x01                                             // .
											})
											Break
										}

									}

									Return (Buffer (One)
									{
										 0x00                                             // .
									})
									Break
								}
								Case (One)
								{
									Return (0x20)
									Break
								}
								Default
								{
									Return (Buffer (One)
									{
										 0x00                                             // .
									})
									Break
								}

							}
						}
						Case (ToUUID ("18de299f-9476-4fc9-b43b-8aeb713ed751") /* Unknown UUID */){                            Switch (ToInteger (Arg2))
							{
								Case (Zero)
								{
									Switch (ToInteger (Arg1))
									{
										Case (Zero)
										{
											Return (Buffer (One)
											{
												 0x03                                             // .
											})
											Break
										}
										Default
										{
											Return (Buffer (One)
											{
												 0x01                                             // .
											})
											Break
										}

									}

									Return (Buffer (One)
									{
										 0x00                                             // .
									})
									Break
								}
								Case (One)
								{
									Return (0x39)
									Break
								}
								Default
								{
									Return (Buffer (One)
									{
										 0x00                                             // .
									})
									Break
								}

							}
						}
						Default
						{
							Return (Buffer (One)
							{
								 0x00                                             // .
							})
							Break
						}

					}
				}

				Method (PHYC, 0, NotSerialized)
				{
					Name (CFG0, Package (0x00){})
					Return (CFG0) /* \_SB_.URS0.UFN0.PHYC.CFG0 */
				}
			}
		}
    }	
}
