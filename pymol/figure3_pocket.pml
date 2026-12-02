reinitialize

set bg_rgb, [1,1,1]
set ray_opaque_background, on
set antialias, on
set orthoscopic, on
set ray_shadow, on
set specular, 0.3
set label_font_id, 7
set label_size, 16
set label_color, black
set label_outline_color, white
set dash_gap, 0.4
set dash_color, yellow
set dash_radius, 0.08

load D:/Work/iGEM-CP/3PTB.pdb1/protein_obj.pdbqt, protein_obj
load D:/Work/iGEM-CP/3PTB.pdb1/out_ligand_1.pdbqt, out_ligand_1

select pocket_res, chain A and resi 189+190+195+215+219+226

hide everything
show cartoon, protein_obj
color gray80, protein_obj
show sticks, pocket_res
color orange, pocket_res and rep sticks
show sticks, out_ligand_1
color red, out_ligand_1
set stick_radius, 0.22, out_ligand_1

distance hbond_lines, (out_ligand_1 and (elem N or elem O)), (pocket_res and (elem N or elem O)), 3.5
hide labels, hbond_lines
color yellow, hbond_lines

orient pocket_res or out_ligand_1
zoom pocket_res or out_ligand_1, 4.0

python
import numpy as np
from pymol import cmd

view = cmd.get_view()
camera_axes = np.asarray(view[:9]).reshape(3, 3, order="F")
right = camera_axes[0, :]
up = camera_axes[1, :]
toward = camera_axes[2, :]

labels = [
    (189, "D189", -3.0, 2.5),
    (190, "S190", -1.5, -6.0),
    (219, "G219", 0.0, 3.5),
    (215, "W215", 3.5, 0.5),
]

for resi, text, dx, dy in labels:
    ca = np.asarray(
        cmd.get_coords(f"chain A and resi {resi} and name CA")
    )[0]
    pos = ca + dx * right + dy * up + 4.0 * toward
    obj = f"label_{resi}"
    cmd.pseudoatom(obj, pos=pos.tolist())
    cmd.hide("everything", obj)
    cmd.label(obj, repr(text))
python end

ray 2400, 2400

python
from pymol import cmd
cmd.png("D:\\Work\\iGEM-CP\\3PTB.pdb1\\figure3_pocket.png", dpi=300)
python end


