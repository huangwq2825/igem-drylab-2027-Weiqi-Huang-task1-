reinitialize

set bg_rgb, [1,1,1]
set ray_opaque_background, on
set antialias, on
set orthoscopic, on
set ray_shadow, on
set ray_trace_mode, 0
set specular, 0.25
set shininess, 20
set ambient, 0.28
set direct, 0.52
set depth_cue, off
set fog, 0
set cartoon_fancy_helices, 1
set cartoon_smooth_loops, 1
set valence, 0

set_color protein_light, [0.9333333333,0.8470588235,0.9921568627]
set_color protein_pocket, [0.7294117647,0.5921568627,0.8862745098]
set_color ligand_red, [0.95,0.02,0.12]

load D:/Work/iGEM-CP/3PTB.pdb1/protein_obj.pdbqt, protein
load D:/Work/iGEM-CP/3PTB.pdb1/out_ligand_1.pdbqt, ligand

select pocket_zone, byres (protein within 6.5 of ligand)

hide everything
show cartoon, protein
color protein_pocket, protein
set cartoon_transparency, 0.0, protein

set surface_quality, 2
set transparency, 0.50, protein
set surface_color, protein_light, protein
set surface_color, protein_pocket, pocket_zone
show surface, protein

show sticks, ligand
color ligand_red, ligand
set stick_radius, 0.46, ligand
set stick_transparency, 0.0, ligand

orient pocket_zone
center protein
turn y, 25
zoom protein, 3.0
center protein

ray 3000, 3000

python
from pymol import cmd
cmd.png(
    'D:\\Work\\iGEM-CP\\3PTB.pdb1\\figure1_overview\uff082\uff09.png',
    dpi=300,
)
python end
