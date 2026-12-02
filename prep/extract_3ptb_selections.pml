reinitialize

# Run this script from the repository root:
#   pymol prep/extract_3ptb_selections.pml

load prep/3ptb.pdb1, crystal

remove solvent
remove resn CA

create protein_obj, polymer
create ligand_obj, resn BEN

save docking/protein_obj.pdb, protein_obj
save docking/ligand_obj.pdb, ligand_obj
save docking/ref_ligand.pdb, ligand_obj

