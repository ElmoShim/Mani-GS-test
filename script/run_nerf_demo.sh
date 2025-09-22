#!/bin/bash

case="lego"
root_dir="datasets/nerf_synthetic/"
mesh_seq_base="output/NeRF_Syn"

# mesh_seq_dir="final_our_softbody_35K"
# mesh_seq_dir="final_our_local_mani"
mesh_seq_dir="final_our_deform_stretch"
exp_name="3dgs-neus-best-mask-HP10-no-reg"


python train.py --eval --eval_dynamic --dyn_mesh_dir "output/NeRF_Syn/lego/final_our_deform_stretch" -s "datasets/nerf_synthetic/lego" -t bind -m output/NeRF_Syn/lego/3dgs-neus-best-mask-HP10-no-reg -c output/NeRF_Syn/lego/3dgs-neus-best-mask-HP10-no-reg/chkpnt20000.pth --N_tri 3 --HP 10 --iteration 20000

python make_video.py -d output/NeRF_Syn/lego/3dgs-neus-best-mask-HP10-no-reg/eval/final_our_deform_stretch
