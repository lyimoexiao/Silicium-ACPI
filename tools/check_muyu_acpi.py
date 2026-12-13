"""Validate the staged muyu PCIe/TSENS ACPI description.

Checks:
  - DSDT.asl compiles byte-identically to DSDT.aml.
  - PCI0 _HID/_CID/_SEG/_BBN/_UID/_CCA, bus 0..1, MMIO32 window and INTx.
  - WLAN is 01:00.0 behind root port 00:00.0 and does not misuse _HID.
  - MYUT0002 TSENS keeps its six SM8635 register windows.
  - IORT.asl compiles byte-identically to IORT.aml and contains the
    RID 0x0000/0x0100 -> SID 0x1400/0x1401 mappings and ITS 0 group.
  - MCFG.asl compiles byte-identically to MCFG.aml and describes bus 0..1.
  - AcpiTables.inf includes DSDT/IORT/MCFG.
"""

import argparse
import hashlib
import re
import shutil
import struct
import subprocess
import tempfile
from pathlib import Path


HERE = Path(__file__).resolve().parents[1]
PLATFORM = HERE / "Platforms/Xiaomi/muyu"
TSENS_WINDOWS = (
    (0x0C228000, 0x01FF),
    (0x0C222000, 0x01FF),
    (0x0C229000, 0x01FF),
    (0x0C223000, 0x01FF),
    (0x0C22A000, 0x01FF),
    (0x0C224000, 0x01FF),
)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def strip_comments(text):
    return re.sub(r"//[^\n]*|/\*.*?\*/", "", text, flags=re.S)


def balanced(text, start):
    depth = 0
    for index in range(start, len(text)):
        if text[index] == "{":
            depth += 1
        elif text[index] == "}":
            depth -= 1
            if depth == 0:
                return text[start + 1:index]
    raise ValueError("unbalanced braces")


def device(text, name):
    match = re.search(rf"\bDevice\s*\({re.escape(name)}\)\s*\{{", text)
    require(match is not None, f"missing Device({name})")
    return balanced(text, match.end() - 1)


def method(text, name):
    match = re.search(rf"\bMethod\s*\({re.escape(name)}\s*,.*?\)\s*\{{", text, re.S)
    require(match is not None, f"missing Method({name})")
    return balanced(text, match.end() - 1)


def compile_table(iasl, source):
    with tempfile.TemporaryDirectory() as temporary:
        output = Path(temporary) / source.with_suffix(".aml").name
        subprocess.run(
            [str(iasl), "-p", str(output), str(source)],
            check=True,
            capture_output=True,
        )
        return output.read_bytes()


def disassemble(iasl, aml):
    with tempfile.TemporaryDirectory() as temporary:
        local = Path(temporary) / aml.name
        shutil.copyfile(aml, local)
        subprocess.run(
            [str(iasl), "-d", local.name],
            cwd=temporary,
            check=True,
            capture_output=True,
        )
        return (local.with_suffix(".dsl")).read_text()


def check_sync(iasl, source, aml, label):
    compiled = compile_table(iasl, source)
    stored = aml.read_bytes()
    require(
        compiled == stored,
        f"{label}: .asl does not compile to the stored .aml "
        f"({hashlib.sha256(compiled).hexdigest()} != {hashlib.sha256(stored).hexdigest()})",
    )
    return stored


def check_dsdt(text):
    text = strip_comments(text)
    pci = device(text, "PCI0")
    require('"PNP0A08"' in pci, "PCI0 _HID must be PNP0A08")
    require('"PNP0A03"' in pci, "PCI0 _CID must be PNP0A03")
    require(re.search(r"Name\s*\(_SEG,\s*Zero\)", pci), "PCI0 _SEG must be 0")
    require(re.search(r"Name\s*\(_BBN,\s*Zero\)", pci), "PCI0 _BBN must be 0")
    require(re.search(r"Name\s*\(_UID,\s*Zero\)", pci), "PCI0 _UID must be 0")
    require(re.search(r"Name\s*\(_CCA,\s*One\)", pci), "PCI0 _CCA must be 1")

    crs = method(pci, "_CRS")
    bus = re.search(r"WordBusNumber\s*\((.*?)\)", crs, re.S)
    require(bus is not None, "PCI0 _CRS is missing WordBusNumber")
    values = [int(value, 16) for value in re.findall(r"0x[0-9A-Fa-f]+", bus.group(1))][:5]
    require(
        values == [0x0000, 0x0000, 0x0001, 0x0000, 0x0002],
        f"PCI0 bus range must be 0..1, got {values}",
    )
    crs_windows = [
        (int(base, 16), int(length, 16))
        for _, base, length in re.findall(
            r"Memory32Fixed\s*\((\w+),\s*(0x[0-9A-Fa-f]+),\s*(0x[0-9A-Fa-f]+)", crs, re.S
        )
    ]
    require(
        (0x60300000, 0x03D00000) in crs_windows,
        f"PCI0 _CRS is missing the 0x60300000+0x3D00000 MMIO32 window: {crs_windows}",
    )
    require("0x60200000" not in crs, "PCI0 must not expose the unused I/O window")
    require("0x60100000" not in crs, "PCI0 must not put ECAM in _CRS; use MCFG")
    require(
        re.search(
            r"Interrupt\s*\(ResourceConsumer,\s*Level,\s*ActiveHigh,\s*Shared[^)]*\).*?0x0*AC",
            crs,
            re.S,
        ),
        "PCI0 _CRS is missing the RC global interrupt GSIV 0xAC (SPI 140)",
    )

    prt_match = re.search(r"Name\s*\(_PRT,\s*Package\s*\([^)]*\)\s*\{", pci, re.S)
    require(prt_match is not None, "PCI0 _PRT is missing")
    prt = balanced(pci, prt_match.end() - 1)
    for gsi in (0xB5, 0xB6, 0xB7, 0xB8):
        require(
            re.search(rf"0x0*{gsi:02X}\b", prt) is not None,
            f"PCI0 _PRT is missing GSI 0x{gsi:02X}",
        )

    rp = device(pci, "RP0")
    require(re.search(r"Name\s*\(_ADR,\s*Zero\)", rp), "RP0 _ADR must be 0 (00:00.0)")
    wlan = device(rp, "WLAN")
    require(re.search(r"Name\s*\(_ADR,\s*Zero\)", wlan), "WLAN _ADR must be 0 (01:00.0)")
    require("WCN7850" in wlan, "WLAN _DDN does not identify WCN7850")
    require("_HID" not in wlan, "WLAN is a PCI child and must not declare _HID")
    require("17CB" in wlan and "1107" in wlan, "WLAN DT identity 17CB:1107 is missing")

    tsen = device(text, "TSEN")
    require('"MYUT0002"' in tsen, "TSEN must keep MYUT0002")
    windows = [
        (int(base, 16), int(length, 16))
        for _, base, length in re.findall(
            r"Memory32Fixed\s*\((\w+),\s*(0x[0-9A-Fa-f]+),\s*(0x[0-9A-Fa-f]+)\s*,?\s*\)",
            tsen,
            re.S,
        )
    ]
    require(tuple(windows) == TSENS_WINDOWS, f"TSEN windows changed: {windows}")


def check_iort(blob):
    require(blob[:4] == b"IORT", "IORT signature")
    length = struct.unpack_from("<I", blob, 4)[0]
    require(length == len(blob), "IORT length")
    require(sum(blob) % 256 == 0, "IORT checksum")
    count, offset = struct.unpack_from("<II", blob, 36)
    require(count == 3 and offset == 0x30, "IORT must have three nodes at 0x30")
    nodes = {}
    for _ in range(count):
        kind, node_length, revision, identifier, mappings, mapping_offset = struct.unpack_from(
            "<BHBIII", blob, offset
        )
        require(node_length >= 16 and offset + node_length <= len(blob), "IORT node length")
        data = blob[offset:offset + node_length]
        rows = [
            struct.unpack_from("<IIIII", data, mapping_offset + 20 * index)
            for index in range(mappings)
        ]
        nodes[offset] = (kind, revision, identifier, data, rows)
        offset += node_length

    require(0x30 in nodes and nodes[0x30][0] == 2, "IORT root complex node")
    smmu_offsets = [offset for offset, node in nodes.items() if node[0] == 3]
    its_offsets = [offset for offset, node in nodes.items() if node[0] == 0]
    require(len(smmu_offsets) == 1, "IORT must have one SMMUv2 node")
    require(len(its_offsets) == 1, "IORT must have one ITS node")
    smmu_offset = smmu_offsets[0]
    its_offset = its_offsets[0]
    root_rows = nodes[0x30][4]
    require(
        root_rows == [(0x0000, 1, 0x1400, smmu_offset, 0), (0x0100, 1, 0x1401, smmu_offset, 0)],
        f"unexpected IORT root mappings: {root_rows}",
    )
    require(nodes[0x30][3][0x20] == 32, "IORT root memory size limit must be 32 bits")
    smmu = nodes[smmu_offset][3]
    require(struct.unpack_from("<Q", smmu, 16)[0] == 0x15000000, "APPS SMMU base")
    require(struct.unpack_from("<Q", smmu, 24)[0] == 0x00100000, "APPS SMMU span")
    require(struct.unpack_from("<I", smmu, 32)[0] == 3, "APPS SMMU must be MMU-500")
    require(
        nodes[smmu_offset][4] == [
            (0x1400, 1, 0x1400, its_offset, 0),
            (0x1401, 1, 0x1401, its_offset, 0),
        ],
        f"unexpected IORT SMMU mappings: {nodes[smmu_offset][4]}",
    )
    its = nodes[its_offset][3]
    require(struct.unpack_from("<II", its, 16) == (1, 0), "ITS group must reference MADT ITS 0")


def check_mcfg(blob):
    require(blob[:4] == b"MCFG", "MCFG signature")
    length = struct.unpack_from("<I", blob, 4)[0]
    require(length == len(blob) == 60, "MCFG length")
    require(sum(blob) % 256 == 0, "MCFG checksum")
    base = struct.unpack_from("<Q", blob, 44)[0]
    segment, start, end = struct.unpack_from("<HBB", blob, 52)
    require(
        (base, segment, start, end) == (0x60100000, 0, 0, 1),
        f"unexpected MCFG entry: {base:#x} seg {segment} bus {start}..{end}",
    )


def check_inf():
    text = (PLATFORM / "AcpiTables.inf").read_text()
    active = "\n".join(line.split("#", 1)[0] for line in text.splitlines())
    require("ASL|DSDT.aml" in active, "AcpiTables.inf must include DSDT.aml")
    require("ASL|IORT.aml" in active, "AcpiTables.inf must include IORT.aml")
    require("ASL|MCFG.aml" in active, "AcpiTables.inf must include MCFG.aml")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--iasl", type=Path, default=HERE.parent / "tools/iasl/iasl.exe")
    args = parser.parse_args()
    require(args.iasl.exists(), f"iASL not found: {args.iasl}")

    dsdt = check_sync(args.iasl, PLATFORM / "DSDT.asl", PLATFORM / "DSDT.aml", "DSDT")
    iort = check_sync(args.iasl, PLATFORM / "IORT.asl", PLATFORM / "IORT.aml", "IORT")
    mcfg = check_sync(args.iasl, PLATFORM / "MCFG.asl", PLATFORM / "MCFG.aml", "MCFG")
    check_dsdt(disassemble(args.iasl, PLATFORM / "DSDT.aml"))
    check_iort(iort)
    check_mcfg(mcfg)
    check_inf()

    for name, blob in (("DSDT", dsdt), ("IORT", iort), ("MCFG", mcfg)):
        print(f"PASS {name} {len(blob)} bytes SHA256 {hashlib.sha256(blob).hexdigest().upper()}")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        raise SystemExit(str(error))
