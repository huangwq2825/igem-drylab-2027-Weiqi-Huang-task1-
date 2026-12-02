reinitialize

set bg_rgb, [1,1,1]
set ray_opaque_background, on
set antialias, on
set orthoscopic, on
set ray_shadow, on
set ray_trace_mode, 0
set specular, 0.22
set shininess, 20
set ambient, 0.30
set direct, 0.52
set valence, 0
set label_font_id, 7
set label_size, 16
set label_color, black
set label_outline_color, white

set_color protein_gray, [0.86,0.86,0.89]
set_color vina_orange, [1.00,0.43,0.02]
set_color crystal_blue, [0.04,0.25,0.95]

load D:/Work/iGEM-CP/3PTB.pdb1/protein_obj.pdbqt, receptor
load D:/Work/iGEM-CP/3PTB.pdb1/out_ligand_1.pdbqt, predicted
load D:/Work/iGEM-CP/3PTB.pdb1/ref_ligand.pdb, crystal

select pocket_view, byres (receptor within 12.0 of crystal)

hide everything
show cartoon, receptor
color protein_gray, receptor
set cartoon_transparency, 0.06, receptor

show sticks, predicted and not elem H
color vina_orange, predicted and not elem H
set stick_radius, 0.46, predicted

show sticks, crystal and not elem H
color crystal_blue, crystal and not elem H
set stick_radius, 0.39, crystal
set stick_transparency, 0.18, crystal

orient predicted or crystal or pocket_view
zoom predicted or crystal or pocket_view, 4.0
center predicted or crystal

python
from pymol import cmd
import numpy as np

view = cmd.get_view()
camera_axes = np.asarray(view[:9]).reshape(3, 3, order="F")
right = camera_axes[0, :]
up = camera_axes[1, :]
toward = camera_axes[2, :]
center = np.asarray(cmd.get_coords("predicted or crystal")).mean(axis=0)

def legend_item(obj, text, dx, dy, color="black"):
    pos = center + dx * right + dy * up + 12.0 * toward
    cmd.pseudoatom(obj, pos=pos.tolist())
    cmd.hide("everything", obj)
    cmd.set("label_color", color, obj)
    cmd.label(obj, repr(text))

legend_item("legend_rmsd", "RMSD = 0.3769 A", -9.0, -2.0)
legend_item("legend_vina", "Vina predicted pose", -9.5, -4.7, "vina_orange")
legend_item("legend_crystal", "Crystal pose", -11.0, -6.5, "crystal_blue")
python end

ray 3000, 3000

python
from pymol import cmd
cmd.png(
    'D:\\Work\\iGEM-CP\\3PTB.pdb1\\figure2_superposition\uff082\uff09.png',
    dpi=300,
)
python end
