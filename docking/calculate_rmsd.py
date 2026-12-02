#!/usr/bin/env python3
"""Calculate receptor-frame heavy-atom RMSD for 3PTB benzamidine poses.

The script does not superimpose the ligands. It maps symmetry-equivalent
benzamidine atoms and compares the remaining coordinates directly.
"""

from __future__ import annotations

import argparse
import math
from pathlib import Path


SYMMETRY_MAP = {
    "N1": "N2",
    "N2": "N1",
    "C2": "C6",
    "C6": "C2",
    "C3": "C5",
    "C5": "C3",
}


def parse_heavy_atoms(path: Path) -> dict[str, tuple[float, float, float]]:
    atoms: dict[str, tuple[float, float, float]] = {}
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        if not line.startswith(("ATOM  ", "HETATM")):
            continue
        name = line[12:16].strip()
        element = line[76:78].strip().upper()
        if element.startswith("H"):
            continue
        x = float(line[30:38])
        y = float(line[38:46])
        z = float(line[46:54])
        atoms[name] = (x, y, z)
    return atoms


def calculate_rmsd(
    reference: dict[str, tuple[float, float, float]],
    predicted: dict[str, tuple[float, float, float]],
) -> tuple[float, int, list[str]]:
    pairs: list[tuple[str, str]] = []
    for name in predicted:
        target = SYMMETRY_MAP.get(name, name)
        if target in reference:
            pairs.append((name, target))

    if not pairs:
        raise ValueError("No matching heavy atoms were found")

    squared_sum = 0.0
    for predicted_name, reference_name in pairs:
        px, py, pz = predicted[predicted_name]
        rx, ry, rz = reference[reference_name]
        squared_sum += (px - rx) ** 2 + (py - ry) ** 2 + (pz - rz) ** 2

    rmsd = math.sqrt(squared_sum / len(pairs))
    return rmsd, len(pairs), [f"{p}->{r}" for p, r in pairs]


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("reference", type=Path, help="Crystal reference ligand PDB")
    parser.add_argument("predicted", type=Path, help="Vina pose PDBQT")
    args = parser.parse_args()

    reference = parse_heavy_atoms(args.reference)
    predicted = parse_heavy_atoms(args.predicted)
    rmsd, count, pairs = calculate_rmsd(reference, predicted)

    print(f"protein-frame heavy-atom RMSD = {rmsd!r} A")
    print(f"matched heavy atoms = {count}")
    print("atom mapping = " + ", ".join(pairs))


if __name__ == "__main__":
    main()

