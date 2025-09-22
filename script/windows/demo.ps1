#!/bin/bash



uv run train.py --eval `
--eval_dynamic --dyn_mesh_dir "output/NeRF_Syn/lego/final_our_deform_stretch" `
-s "datasets/nerf_synthetic/lego" `
-t bind `
-m "output/NeRF_Syn/lego/3dgs-neus-best-mask-HP10-no-reg" `
-c "output/NeRF_Syn/lego/3dgs-neus-best-mask-HP10-no-reg/chkpnt20000.pth" `
--N_tri 3 `
--HP 10 `
--iteration 20000

uv run make_video.py -d output/NeRF_Syn/"lego"/"3dgs-neus-best-mask-HP10-no-reg"/eval/"final_our_deform_stretch"