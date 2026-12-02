# Structure Preparation Notes

## Source

- PDB entry: `3PTB`
- Protein: bovine trypsin
- Crystal ligand: `BEN` (benzamidine)
- Relevant chain: A

## Raw-file composition

The raw `3ptb.pdb1` file contains:

| Component | Atom records |
|---|---:|
| Chain A protein | 1629 |
| `BEN` ligand | 9 |
| Calcium ion `CA` | 1 |
| Water `HOH` | 62 |

Only Chain A is present. The preparation removes water and calcium, then separates
the polymer from `BEN`.

## Prepared files

- `docking/protein_obj.pdb`: 1629 Chain A protein atoms
- `docking/ligand_obj.pdb`: 9 `BEN` heavy atoms
- `docking/ref_ligand.pdb`: crystal `BEN` reference ligand, unchanged coordinates

The extraction can be repeated from the repository root:

```text
pymol prep/extract_3ptb_selections.pml
```

## PDBQT preparation

The included PDBQT files are the exact inputs used for the submitted Vina run.
No coordinates were translated or rotated during preparation.

Before attempting conversion, verify that the installed Open Babel has a PDBQT
writer:

```bat
obabel -L formats | findstr /i pdbqt
```

If no `pdbqt` entry appears, use a complete Open Babel build or AutoDockTools.
Renaming a PDB file to `.pdbqt` does not create a valid Vina receptor or ligand.

With a PDBQT-capable Open Babel build, the commands are:

```bat
obabel docking/ligand_obj.pdb -O docking/ligand_obj.pdbqt -p 7.4 --partialcharge gasteiger
obabel docking/protein_obj.pdb -O docking/protein_obj.pdbqt -xr -h --partialcharge gasteiger
```

Notes:

- The ligand command uses `-p 7.4` to retain a protonation state appropriate for
  the positively charged amidinium group.
- The receptor command uses `-xr` for a rigid Vina receptor.
- Gasteiger partial charges are assigned by `--partialcharge gasteiger`.
- Receptor hydrogens are added with `-h`.
- If AutoDockTools is used instead, prepare the receptor and ligand with the
  corresponding `prepare_receptor4.py` and `prepare_ligand4.py` utilities and keep
  the same coordinates.

## Cleanup performed

- Water molecules removed
- Calcium ion removed
- Ligand separated from the receptor
- Chain A retained
- No protein or ligand atoms were manually moved

