#!/usr/bin/env bash
# COLMAP for ~60 images: exhaustive matching (safe for non-sequential captures).
set -euo pipefail
export QT_QPA_PLATFORM=offscreen
WORK="$(realpath "$1")"
DB="$WORK/database.db"
SPARSE="$WORK/sparse"

rm -f "$DB"
rm -rf "$SPARSE"
mkdir -p "$SPARSE"

echo "=== feature_extractor: $WORK ==="
colmap feature_extractor \
  --database_path "$DB" \
  --image_path "$WORK/images" \
  --ImageReader.single_camera 1 \
  --ImageReader.camera_model PINHOLE \
  --SiftExtraction.max_image_size 2048 \
  --SiftExtraction.use_gpu 0

echo "=== exhaustive_matcher: $WORK ==="
colmap exhaustive_matcher \
  --database_path "$DB" \
  --SiftMatching.use_gpu 0

echo "=== mapper: $WORK ==="
colmap mapper \
  --database_path "$DB" \
  --image_path "$WORK/images" \
  --output_path "$SPARSE"

echo "=== done: $WORK ==="
ls -la "$SPARSE/0"
