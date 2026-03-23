#!/usr/bin/env bash
# Export PLY + USDZ from a finished run's ckpt_last.pt (0-step resume, like Garden export).
# Usage: bash export_after_train.sh /path/to/exp_folder/ckpt_parent  /path/to/colmap_dataset_root
set -euo pipefail
RUN_PARENT="$(realpath "$1")"
DATASET="$(realpath "$2")"
CKPT="${RUN_PARENT}/ckpt_last.pt"
OUT_BASE="/home/ray/default/runs/exports_data2"
mkdir -p "$OUT_BASE"
NAME="$(echo "$RUN_PARENT" | tr '/' '_')"
OUT_PLY="${OUT_BASE}/${NAME}.ply"
OUT_USD="${OUT_BASE}/${NAME}.usdz"
cd /home/ray/default/3dgrut
export CUDA_VISIBLE_DEVICES=0
exec /home/ray/anaconda3/envs/3dgrut/bin/python train.py \
  --config-name apps/colmap_3dgut_mcmc.yaml \
  path="$DATASET" \
  out_dir=/home/ray/default/runs \
  experiment_name=export_tmp \
  resume="$CKPT" \
  n_iterations=30000 \
  test_last=false \
  use_wandb=false \
  enable_writer=false \
  export_ply.enabled=true \
  export_ply.path="$OUT_PLY" \
  export_usd.enabled=true \
  export_usd.path="$OUT_USD" \
  export_usd.format=standard
