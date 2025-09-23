#!/bin/bash

# list="chair drums ficus hotdog lego materials mic ship"
source_dir="/mnt/DAS2/proj_3dgs/sugar/A11"
output_dir="/mnt/DAS2/proj_3dgs/sugar/A11/maniGS"


uv run train.py --eval \
-s ${source_dir} \
-t bind \
-m ${output_dir} \
--HP 10 \
--N_tri 3 \
--iteration 20000 \
--lambda_mask_entropy 0.1 \
--densification_interval 500 \
--save_training_vis
done
