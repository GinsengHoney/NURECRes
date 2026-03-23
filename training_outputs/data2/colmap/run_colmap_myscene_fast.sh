#!/usr/bin/env bash
# Sequential COLMAP with reduced global BA cost (large driving sequences).
set -euo pipefail
export QT_QPA_PLATFORM=offscreen
WORK="$(realpath "$1")"
DB="$WORK/database.db"
SPARSE="$WORK/sparse"

rm -f "$DB"
rm -rf "$SPARSE"
mkdir -p "$SPARSE"

colmap feature_extractor \
  --database_path "$DB" \
  --image_path "$WORK/images" \
  --ImageReader.single_camera 1 \
  --ImageReader.camera_model PINHOLE \
  --SiftExtraction.max_image_size 1600 \
  --SiftExtraction.use_gpu 0

colmap sequential_matcher \
  --database_path "$DB" \
  --SiftMatching.use_gpu 0

colmap mapper \
  --database_path "$DB" \
  --image_path "$WORK/images" \
  --output_path "$SPARSE" \
  --Mapper.ba_global_max_refinements 2 \
  --Mapper.ba_global_max_num_iterations 25 \
  --Mapper.ba_global_images_freq 50 \
  --Mapper.ba_local_max_num_iterations 20

ls -la "$SPARSE/0"
