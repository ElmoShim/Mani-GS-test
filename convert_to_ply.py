import argparse
from pathlib import Path
from scene import GaussianModel


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--ckpt", type=Path)
    parser.add_argument("--mesh", type=Path)
    args = parser.parse_args()

    gaussians = GaussianModel(3, render_type="bind")