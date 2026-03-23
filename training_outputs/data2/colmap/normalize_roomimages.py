#!/usr/bin/env python3
"""Resize all roomimages JPGs to a single resolution for COLMAP single-camera mode."""
from pathlib import Path
from PIL import Image

SRC = Path("/home/ray/default/data2/roomimages_colmap/images")
DST = Path("/home/ray/default/data2/roomimages_colmap_ready/images")
TARGET = (685, 1184)  # majority resolution in this dataset


def main() -> None:
    DST.mkdir(parents=True, exist_ok=True)
    paths = sorted(SRC.glob("*.jpg"))
    if not paths:
        raise SystemExit(f"No jpg in {SRC}")
    for p in paths:
        im = Image.open(p).convert("RGB")
        if im.size != TARGET:
            im = im.resize(TARGET, Image.Resampling.LANCZOS)
        out = DST / p.name
        im.save(out, quality=95)
    print(f"Wrote {len(paths)} images to {DST} at {TARGET}")


if __name__ == "__main__":
    main()
