# Docking Summary

## Configuration

```text
receptor = protein_obj.pdbqt
ligand = ligand_obj.pdbqt
center_x = -1.7591110467910767
center_y = 14.461000442504883
center_z = 16.91577911376953
size_x = 24
size_y = 24
size_z = 24
exhaustiveness = 8
num_modes = 9
energy_range = 3
out = out.pdbqt
```

## Vina results

| Mode | Affinity (kcal/mol) | RMSD l.b. | RMSD u.b. |
|---:|---:|---:|---:|
| 1 | -6.204 | 0.000 | 0.000 |
| 2 | -6.203 | 0.048 | 1.602 |
| 3 | -5.000 | 2.318 | 3.415 |
| 4 | -4.764 | 2.528 | 3.505 |
| 5 | -4.227 | 2.388 | 3.428 |
| 6 | -4.164 | 2.354 | 3.094 |
| 7 | -4.135 | 2.519 | 3.478 |
| 8 | -3.994 | 3.447 | 4.363 |
| 9 | -3.888 | 9.199 | 9.601 |

The Vina RMSD columns are relative to the best-scoring Vina mode, not to the crystal
ligand.

## Crystal-pose RMSD

Receptor-frame heavy-atom RMSD for `out_ligand_1.pdbqt`:

```text
0.37686558169547235 A
```

Method:

- No translation or rotation was applied to either ligand.
- The crystal complex and Vina receptor have identical Chain A C-alpha coordinates:
  223 matched atoms, RMSD `0.0 A`.
- Heavy atoms only (9 atoms).
- Symmetry correspondence: `N1 <-> N2`, `C2 <-> C6`, `C3 <-> C5`.

For comparison, a ligand-only least-squares fit gives
`0.14055384695529938 A`. That is a shape-similarity metric and is not the RMSD used
for the re-docking success assessment.

