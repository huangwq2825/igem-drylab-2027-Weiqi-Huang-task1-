# AI Usage

## Environment and model

- Environment: Codex desktop application on Windows
- Model: OpenAI Codex, GPT-5 family
- Date of work: 2026-12-02
- Main tools available through the environment: local filesystem, CMD/PowerShell,
  PyMOL, Python, Open Babel, and AutoDock Vina

## How AI was used

AI was used as an interactive technical assistant for:

- Diagnosing Windows PATH, Conda, and Open Babel availability
- Explaining the difference between CMD commands and PyMOL commands
- Writing PyMOL rendering scripts and iterative figure-composition revisions
- Writing and reviewing AutoDock Vina configuration and command-line workflows
- Debugging PDBQT conversion and identifying a build that lacked PDBQT support
- Calculating and auditing receptor-frame, heavy-atom RMSD
- Drafting this README and the AI usage record

The AI did not invent protein atoms, ligand atoms, scores, binding poses, or
interactions. Numerical results were obtained from the local PDB, PDBQT, Vina output,
and PyMOL/Python calculations. The human user supplied the scientific task, checked
the visual outputs, and requested corrections where the figures or interpretation
were not acceptable.

## Human verification

- The 3PTB source file was identified as Chain A protein plus `BEN`, calcium, and
  water.
- The prepared receptor contains 1629 protein atoms; the prepared ligand contains
  9 `BEN` heavy atoms.
- Vina was run with the included `config.txt`.
- The top-ranked pose has affinity `-6.204 kcal/mol`.
- The final reported RMSD uses the receptor frame and symmetry-aware heavy-atom
  correspondence, without ligand fitting.
- Figure layout, labels, colors, clipping, and output resolution were visually
  checked before the final selection.

## Pitfalls encountered

1. **Anaconda Prompt versus CMD:** the string `Anaconda Prompt (miniconda3)` is the
   name of a Start Menu shortcut, not a command to type into CMD. Conda was also not
   on the default PATH, so the full `conda.bat` path was used when necessary.
2. **Missing PDBQT writer:** the first portable Open Babel build listed `pdb` but not
   `pdbqt`. The file extension alone does not create a valid Vina format; a complete
   PDBQT-capable converter or AutoDockTools is required.
3. **PyMOL command confusion:** `get_coord` was not a valid PyMOL command in the
   installed PyMOL 3.1.0 build. The working calculation used `cmd.get_coords()`.
4. **Ligand-fit versus pose RMSD:** separately fitting the two ligands produced
   `0.14055384695529938 A`, which is much lower than the receptor-frame result.
   That number measures shape agreement after fitting, not the original placement
   error in the protein pocket.
5. **Symmetric ligand atom naming:** benzamidine has equivalent atoms. Comparing
   only by PDB atom name produced a misleadingly high result. The submitted result
   uses the valid graph symmetries `N1 <-> N2`, `C2 <-> C6`, and `C3 <-> C5`.
6. **Vina output RMSD columns:** `rmsd l.b.` and `rmsd u.b.` in the Vina table are
   relative to the best Vina mode, not to the crystal ligand.
7. **Figure composition:** initial renders had clipping, overlapping labels, and
   insufficient protein context. The scripts now use explicit camera positions,
   text outlines, margins, and fixed output dimensions.
8. **Windows script encoding:** writing full-width parentheses in a PyMOL `.pml`
   file caused a GBK decoding error. The scripts use ASCII `.pml` content and create
   Unicode output names through Python escapes where needed.

## Most effective prompts

The most useful requests were not single large prompts. The following constraints
worked best:

- "Execute one stage at a time. Print the stage output and a manual checklist, then
  stop and wait for `ok` before continuing."
- "Strictly separate CMD commands from PyMOL commands. Never paste PyMOL syntax into
  CMD."
- "Do not move, rotate, or refit either ligand. Compare heavy atoms in the common
  receptor frame and use valid molecular symmetry correspondence."
- "Check whether the reported RMSD is a receptor-frame pose RMSD or a ligand-fit
  shape RMSD, and report the method explicitly."
- "Render from the molecular structure rather than filtering the old image. Preserve
  all coordinates and show the full protein context."
- "Use explicit output filenames, preserve earlier versions, and verify dimensions,
  DPI, background color, and labels after rendering."

## Reproducibility note

The repository contains the prepared docking files, Vina output, analysis script,
PyMOL rendering scripts, and preparation notes. API keys or private credentials are
not included.

