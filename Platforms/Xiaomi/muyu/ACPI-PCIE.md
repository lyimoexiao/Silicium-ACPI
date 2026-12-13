# muyu PCIe0 / WCN7850 ACPI notes

## What is in the tables

- `DSDT.asl` now describes `PCI0` (`PNP0A08` / `PNP0A03`), root port
  `RP0` at `00:00.0`, and `WLAN` at `01:00.0`.
- `PCI0._CRS` publishes bus `0..1` and the non-prefetchable MMIO32
  window `0x60300000 + 0x03D00000`.  It deliberately does not publish
  the unused I/O window at `0x60200000`.
- `PCI0._PRT` and `RP0._PRT` map INTx A..D to GSIV `181..184`
  (DTS GIC SPI `149..152`; ACPI GSIV is SPI + 32).  `PCI0._CRS`
  carries the RC global interrupt at GSIV `172` (DTS SPI 140).
- `IORT.aml` maps RID `0x0000` to APPS SMMU SID `0x1400` and RID
  `0x0100` to SID `0x1401`; the SMMU is an MMU-500 at
  `0x15000000`, and the ITS group is MADT ITS 0 at `0x17140000`.
  `msi-map` DeviceIDs are `0x1400` / `0x1401`.  The root complex
  memory size limit is 32 bits because `pcie0` has no `dma-ranges`.
- `MYUT0002` TSENS is unchanged.  No ACPI `ThermalZone` is exposed
  because the register-to-temperature conversion is owned by
  `uke_tsens` and is not duplicated in ACPI.

ECAM is intentionally not part of `_CRS`.  ACPI describes ECAM with
MCFG; putting it in `_CRS` would let Windows allocate PCI BARs inside
the config window.

## Why MCFG is staged

The current EFI `MuyuLinkConfig.c` programs iATU CFG0 as:

```
CTRL1 = 4
CTRL2 = BIT31
CPU base  = 0x60100000
CPU limit = 0x60100FFF      (4 KiB)
PCI target = 0x01000000     (bus 1, dev 0)
```

That is a 4 KiB window aimed at the WCN7850, not linear ECAM.  A
standard MCFG entry must be linear: bus 0 at `0x60100000`, bus 1 at
`0x60110000`, and 2 MiB total for bus `0..1`.  Publishing MCFG against
the current ATU would make Windows read bus 0 config from the WCN7850.
`MCFG.asl` / `MCFG.aml` therefore stay out of `AcpiTables.inf`.

`0x60100000 + 0x00200000` ends at `0x602FFFFF`, just below the MMIO32
window at `0x60300000`.  It overlaps only the unused I/O window at
`0x60200000`, which EFI does not expose.

## EFI-side prerequisites

1. Call `MuyuLinkProbe()` (defined in
   `Silicon/Silicium/SiliciumPkg/Library/BootManagerLib/MuyuLink.c`)
   after the RC0 power/clock providers are ready.  It currently has no
   caller; `BootManager.c` only calls `MuyuLinkInspect()`, so the log
   still says `LinkTraining=Off`.
2. `MuyuLinkProbe()` leaves bus numbers at `0x010100` and the 4 KiB
   ATU window active.  Before OS handoff, reprogram CFG0 to a linear
   window:
   - CPU base `0x60100000`
   - CPU limit `0x601FFFFF`
   - PCI target `0x00000000`
   Then bus 0 is `0x60100000` and bus 1 is `0x60110000`.
3. Confirm config reads for `00:00.0`, `01:00.0` and an absent bus.
   Only then add `ASL|MCFG.aml` to `AcpiTables.inf`.
4. If the controller cannot pass bus bits through a 2 MiB CFG0
   window, the alternative is a per-access config backend (the
   `MuyuPlanConfigRead` design).  That is not usable by the standard
   Windows PCI bus driver, so a linear ECAM window is the preferred
   fix.
5. Install the UEFI PCI root bridge and host-bridge resource
   protocols after link training.  The diagnostic log currently shows
   `Root=0 Host=0 Enum=0`.

## Remaining unverified items

- Windows must enumerate the endpoint as `PCI\VEN_17CB&DEV_1107`.
  Linux already reports `0000:01:00.0` with that ID.
- The SMMU context-bank GSIV array is not published.  The SMMU global
  interrupt is GSIV `0x61` (SPI 65 + 32), level.  Add the context
  array only after the board's context-bank numbering is verified.
- `WLAN_EN` (TLMM 35), `BT_EN` (TLMM 156) and the PMIC rails are
  documented in `Resources/Drivers/muyu-radio/PCIE.md`, but no ACPI
  power resource or GPIO consumer is claimed until the Windows driver
  contract is proven.

## Validation

```powershell
.\tools\iasl\iasl.exe -p Silicium-ACPI\Platforms\Xiaomi\muyu\DSDT.aml Silicium-ACPI\Platforms\Xiaomi\muyu\DSDT.asl
.\tools\iasl\iasl.exe Silicium-ACPI\Platforms\Xiaomi\muyu\IORT.asl
.\tools\iasl\iasl.exe Silicium-ACPI\Platforms\Xiaomi\muyu\MCFG.asl
.\.venv\Scripts\python.exe -B Silicium-ACPI\tools\check_muyu_acpi.py
.\.venv\Scripts\python.exe -B pe-work\radio\inspect_iort.py Silicium-ACPI\Platforms\Xiaomi\muyu\IORT.aml
```
