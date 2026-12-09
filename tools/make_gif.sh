#!/usr/bin/env bash
# Make a publication thumbnail GIF (280x158, smooth, small) from a video.
#
#   tools/make_gif.sh IN.mp4 images/<slug>.gif START DUR [FPS] [COLORS] [CROP]
#
#   START, DUR  seconds; keep DUR at 5-8 s
#   FPS         default 15 (use 12 if the file is too big)
#   COLORS      palette size, default 96 (64 for busy, moving scenes)
#   CROP        optional ffmpeg crop applied first, e.g. 1440:810:0:270
#               to cut a 16:9 window out of a 4:3 video below its captions
#
# Prints the size and writes <out>_sheet.png (every 8th frame) to check.
set -euo pipefail
in=$1; out=$2; start=$3; dur=$4; fps=${5:-15}; colors=${6:-96}; crop=${7:-}
pre=""; [ -n "$crop" ] && pre="crop=$crop,"
ffmpeg -v error -y -ss "$start" -t "$dur" -i "$in" -vf \
  "${pre}fps=$fps,scale=280:158:flags=lanczos,split[x][y];[x]palettegen=max_colors=$colors:stats_mode=diff[p];[y][p]paletteuse=dither=bayer:bayer_scale=4:diff_mode=rectangle" \
  "$out"
ffmpeg -v error -y -i "$out" -vf "select='not(mod(n\,8))',tile=5x3" -frames:v 1 "${out%.gif}_sheet.png"
kb=$(( $(stat -c %s "$out") / 1024 ))
echo "$out: ${kb} KB, $fps fps, ${dur} s (sheet: ${out%.gif}_sheet.png, do not commit it)"
[ "$kb" -le 900 ] || echo "TOO BIG: cut DUR, drop FPS to 12, or COLORS to 64"
