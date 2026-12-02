# JLU-CP Dry Lab 2027 - Task 1

## Project

This repository documents a re-docking experiment for the bovine trypsin-benzamidine
complex, PDB entry **3PTB**. The crystal ligand `BEN` was removed from the receptor,
prepared for AutoDock Vina, docked back into the rigid receptor, and compared with the
experimental binding pose.

Final docking result:

| Item | Value |
|---|---:|
| Vina version | 1.2.7 |
| Top-ranked affinity | -6.204 kcal/mol |
| Heavy-atom RMSD in the receptor frame | 0.37686558169547235 A |
| Reproduction criterion | RMSD < 2.0 A |
| Result | Successful reproduction |

The RMSD calculation considers the symmetry-equivalent atoms of benzamidine and does
not perform a separate least-squares fit of the two ligands.

## Repository contents

```text
.
|-- README.md
|-- AI_USAGE.md
|-- environment.yml
|-- pymol/
|   |-- figure1_overview.pml
|   |-- figure2_superposition.pml
|   |-- figure3_pocket.pml
|   `-- RENDER_MANIFEST.md
|-- docking/
|   |-- protein_obj.pdb
|   |-- protein_obj.pdbqt
|   |-- ligand_obj.pdb
|   |-- ligand_obj.pdbqt
|   |-- ref_ligand.pdb
|   |-- config.txt
|   |-- out.pdbqt
|   |-- out_ligand_1.pdbqt ... out_ligand_9.pdbqt
|   |-- vina_run.log
|   |-- docking_summary.md
|   `-- calculate_rmsd.py
`-- prep/
    |-- 3ptb.pdb1
    |-- extract_3ptb_selections.pml
    `-- preparation_notes.md
```

Final figure images belong in `figures/` and are uploaded separately from this
non-image package.

## Software

- Windows CMD / PowerShell
- PyMOL Open-Source 3.1.0 with Python 3.9
- AutoDock Vina 1.2.7
- Open Babel 3.1.1 with PDBQT support
- Python 3 for the RMSD verification script

An Open Babel build must report `pdbqt` in `obabel -L formats`. One portable build
tested during development did not expose the PDBQT writer, so it was not used for the
final files. A complete Open Babel build or AutoDockTools can prepare PDBQT input.

The Vina executables are not redistributed in this repository. Download the official
AutoDock Vina 1.2.7 Windows release and place `vina_1.2.7_win.exe` and
`vina_split_1.2.7_win.exe` in `docking/`, or add them to `PATH`.

## Structure preparation

The raw 3PTB file contains:

- Chain A protein: 1629 atoms
- `BEN` ligand: 9 heavy atoms
- Calcium ion `CA`: 1 atom
- Water `HOH`: 62 oxygen atoms

The prepared receptor contains only the 1629 Chain A protein atoms. The prepared
ligand contains the 9 `BEN` heavy atoms. Raw coordinates were not translated or
rotated.

The exact extraction procedure is recorded in:

```text
prep/extract_3ptb_selections.pml
prep/preparation_notes.md
```

## Reproduction

### 0. Create the software environment

If Conda is available:

```bat
conda env create -f environment.yml
conda activate igem-3ptb-task1
```

If PyMOL is installed in a custom environment, activate that environment before
running the commands below.

### 1. Prepare receptor and ligand

From the repository root, run the preparation script in PyMOL:

```text
pymol prep/extract_3ptb_selections.pml
```

This recreates the receptor and ligand PDB files under `docking/`.

### 2. Confirm PDBQT support

In a CMD or Anaconda Prompt where Open Babel is available:

```bat
obabel -L formats | findstr /i pdbqt
```

The output must contain a `pdbqt` format entry. If it does not, install a complete
Open Babel build or use AutoDockTools.

### 3. Create PDBQT files

The included receptor and ligand PDBQT files already reproduce the submitted run.
To recreate them with Open Babel:

```bat
obabel docking/ligand_obj.pdb -O docking/ligand_obj.pdbqt -p 7.4 --partialcharge gasteiger
obabel docking/protein_obj.pdb -O docking/protein_obj.pdbqt -xr -h --partialcharge gasteiger
```

`-p 7.4` was used for the benzamidine-like ligand to retain a protonation state
appropriate for the positively charged amidinium group. The receptor conversion
keeps the receptor rigid for Vina (`-xr`).

### 4. Grid box

The grid center was calculated from the crystal `BEN` heavy-atom coordinates as the
arithmetic mean of the x, y, and z coordinates:

```text
center_x = -1.7591110467910767
center_y = 14.461000442504883
center_z = 16.91577911376953
size_x = 24
size_y = 24
size_z = 24
```

The complete Vina configuration is in `docking/config.txt`.

### 5. Run Vina

Place the official AutoDock Vina 1.2.7 Windows executable in `docking/` or add it
to `PATH`, then run:

```bat
cd docking
vina_1.2.7_win.exe --config config.txt
```

The submitted log is `docking/vina_run.log`; the raw poses are in
`docking/out.pdbqt`.

### 6. Split and inspect poses

```bat
vina_split_1.2.7_win.exe --input out.pdbqt
```

This produces `out_ligand_1.pdbqt` through `out_ligand_9.pdbqt`.

### 7. Recalculate RMSD

```bat
python docking/calculate_rmsd.py docking/ref_ligand.pdb docking/out_ligand_1.pdbqt
```

Expected output:

```text
protein-frame heavy-atom RMSD = 0.37686558169547235 A
matched heavy atoms = 9
```

The script compares coordinates directly in the receptor frame. It does not align
or move the ligands. The symmetry correspondence is:

```text
N1 <-> N2
C2 <-> C6
C3 <-> C5
```

### 8. Render figures

The three `.pml` files in `pymol/` preserve the actual commands used for the
submitted image scenes. The Figure 1 and Figure 2 scripts are byte-for-byte copies
of the scripts that produced the final `(2)` renderings. They retain the absolute
Windows paths and Unicode output names from the rendering workstation. If the
repository is reproduced on another machine, update only those paths.

Run each script through PyMOL:

```text
pymol pymol/figure1_overview.pml
pymol pymol/figure2_superposition.pml
pymol pymol/figure3_pocket.pml
```

The original render outputs are:

```text
figure1_overview（2）.png
figure2_superposition（2）.png
figure3_pocket.png
```

The files named `Figure1_Overview_captioned.png`,
`Figure2_Superposition_captioned.png`, and `Figure3_Close-up_captioned.png` are
post-render captioned derivatives of those same scenes. Caption layout was applied
after PyMOL ray tracing and did not alter molecular coordinates.

## Results

| Mode | Affinity (kcal/mol) |
|---:|---:|
| 1 | -6.204 |
| 2 | -6.203 |
| 3 | -5.000 |
| 4 | -4.764 |
| 5 | -4.227 |
| 6 | -4.164 |
| 7 | -4.135 |
| 8 | -3.994 |
| 9 | -3.888 |

## Answers to the three questions

### 1. What is re-docking actually validating?

Re-docking tests whether a docking workflow can recover the experimentally observed
binding pose after the ligand has been removed from a crystal structure. It therefore
validates the receptor and ligand preparation, search box, coordinate frame, scoring,
and conformational search as a combined workflow. Agreement within 2 A gives
confidence that the protocol is suitable for this system, while disagreement can
reveal preparation or search problems as well as limitations of rigid-receptor
docking. It does not prove that the predicted binding affinity is experimentally
correct, nor does it establish biological efficacy.

### 2. What RMSD was obtained, and was the reproduction successful?

The protein-frame, symmetry-aware, heavy-atom RMSD for the top Vina pose is
`0.37686558169547235 A` (9 heavy atoms). The crystal complex and the Vina receptor
have identical Chain A C-alpha coordinates (223 matched atoms, RMSD `0.0 A`), so no
additional protein transform was required. The ligand coordinates were not fitted
to each other; the symmetry-equivalent atoms `N1/N2`, `C2/C6`, and `C3/C5` were
matched according to the molecular graph. Since `0.37686558169547235 A < 2.0 A`,
the top-ranked pose successfully reproduces the crystallographic binding pose.
For transparency, the ligand-only least-squares fit RMSD is
`0.14055384695529938 A`; that value is a shape-similarity measure and is not used
for the success criterion.

### 3. Which step took longest to resolve, and how did you ultimately overcome it?

The longest step was establishing a reproducible and scientifically defensible
PDBQT and RMSD workflow. The first Open Babel build did not expose a PDBQT writer,
and fitting the ligands independently gave a misleadingly low `0.141 A` result.
I switched to a PDBQT-capable preparation path and verified the receptor coordinate
frame before calculating RMSD. I then used symmetry-aware heavy-atom correspondence
without ligand fitting, which produced the reproducible `0.3769 A` result.

## Figure captions

**Figure 1.** Overall view of the protein-ligand complex, showing the ligand-binding
site within the protein structure.

**Figure 2.** Superposition of the Vina-predicted and crystal ligand poses, shown in
orange and blue, respectively. The receptor-frame heavy-atom RMSD is 0.3769 A.

**Figure 3.** Close-up view of the ligand-binding pocket, highlighting the key
residues D189, S190, W215, and G219 and their polar contacts with the ligand.

## Notes and limitations

- Histidine protonation, polar-hydrogen placement, and the benzamidine
  tautomer/protonation state can affect both docking and RMSD.
- The receptor was treated as rigid; induced-fit effects are not modeled.
- Crystallographic waters and the calcium ion were removed for the submitted run.
- Vina uses an empirical scoring function. The reported affinity is a docking score,
  not a measured free energy of binding.
- The Vina `rmsd l.b./u.b.` columns are distances to the best-scoring Vina mode, not
  to the experimental crystal pose.

