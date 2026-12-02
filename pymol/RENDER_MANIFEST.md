# Rendering Manifest

This directory preserves the PyMOL code associated with the submitted figures. The
scripts are not redesigned versions of the final images.

| Submitted image | Base ray-traced image | Repository script | Source of script |
|---|---|---|---|
| `Figure1_Overview_captioned.png` | `figure1_overview（2）.png` | `figure1_overview.pml` | Byte-for-byte copy of `figure1_overview_optimized_v2.pml` |
| `Figure2_Superposition_captioned.png` | `figure2_superposition（2）.png` | `figure2_superposition.pml` | Byte-for-byte copy of `figure2_superposition_optimized_v2.pml` |
| `Figure3_Close-up_captioned.png` | `figure3_pocket.png` | `figure3_pocket.pml` | Exact final PyMOL command sequence reconstructed from the execution log |

## Important notes

- Captions were added after the PyMOL render. The captioned images and the scripts
  describe the same molecular scene, camera, colors, labels, and coordinates.
- Figure 1 and Figure 2 scripts contain the original absolute Windows paths and
  full-width output filenames from the rendering machine. They were copied without
  content changes so that the repository code matches the submitted renders.
- Figure 3 did not have a separately saved `.pml` at the time of rendering. The
  committed script reproduces the exact final command sequence used for that image.
- No molecular coordinates, ligand poses, protein atoms, or interaction definitions
  were changed while organizing the repository.

