#!/usr/bin/env python3
"""Ordered my_scene frames, keep every ``step``-th frame for faster COLMAP."""
from pathlib import Path
import shutil

SRC = Path("/home/ray/default/data2/my_scene/images/front_stereo_camera_left")
DST = Path("/home/ray/default/data2/my_scene_colmap_sub4/images")
STEP = 4

DST.mkdir(parents=True, exist_ok=True)
paths = sorted(SRC.glob("*.jpeg"), key=lambda p: int(p.stem))
sel = paths[::STEP]
for i, p in enumerate(sel):
    out = DST / f"seq_{i:06d}.jpeg"
    shutil.copy2(p, out)
print(f"Copied {len(sel)} / {len(paths)} frames (step={STEP}) to {DST}")
