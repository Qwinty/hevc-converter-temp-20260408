#!/usr/bin/env bash

set -euo pipefail

input_dir="${1:-input}"
output_dir="${2:-output}"
size="${OUTPUT_SIZE:-}"

mkdir -p "$output_dir"
shopt -s nullglob
files=("$input_dir"/*.mov)

if [ ${#files[@]} -eq 0 ]; then
  echo "No .mov files found in $input_dir" >&2
  exit 1
fi

vf_args=()
if [ -n "$size" ]; then
  width="${size%x*}"
  height="${size#*x}"
  vf_args=(-vf "scale=${width}:${height}:flags=lanczos")
fi

for input in "${files[@]}"; do
  base_name="$(basename "$input")"
  stem="${base_name%.*}"

  ffmpeg -y -i "$input" \
    "${vf_args[@]}" \
    -c:v hevc_videotoolbox \
    -pix_fmt yuva420p10le \
    -alpha_quality 0.75 \
    -tag:v hvc1 \
    -movflags +faststart \
    -an \
    "$output_dir/${stem}_Safari.mp4"

  ffmpeg -y -i "$input" \
    "${vf_args[@]}" \
    -c:v libvpx-vp9 \
    -pix_fmt yuva420p \
    -b:v 0 \
    -crf 28 \
    -row-mt 1 \
    -an \
    "$output_dir/${stem}_Chrome.webm"
done
