import argparse
from pathlib import Path
from scene import GaussianModel


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ckpt", type=Path, required=True)
    parser.add_argument("--mesh", type=Path, required=True)
    args = parser.parse_args()

    gaussians = GaussianModel(3, render_type="bind")
    gaussians.create_from_ckpt(args.ckpt, restore_optimizer=False)
    gaussians.load_mesh(args.mesh)

    n_gaussians_per_surface_triangle = 3
    gaussians.adaptive_bind(
        # use_offset=True, # False, free points or (trangle points + free offset)
        use_offset=False, # False, free points or (trangle points + free offset)
        # fix_gaus=True, # False, fixed points, i.e. trangle points
        fix_gaus=False, # False, fixed points, i.e. trangle points
        anchor_field=True, # True, 
        # anchor_field=False, # True, 
        bary_field=False, # need to check
        HP=10,
        use_ckpt=True,
        n_gaussians_per_surface_triangle=n_gaussians_per_surface_triangle
    )

    output_path = args.mesh.parent / f"{args.mesh.stem}_manigs.ply" 
    print(output_path)
    gaussians.save_ply(output_path)