#!/bin/sh
set -euo pipefail

USAGE=$(cat <<EOF
Usage: ${0##*/} [-c color] [-o output] border input.png
  -c color  : border color (default: white or none)
  -o output : output file name (default: input-extended.png)
  border    : border size in pixels; WxH for width x height
  input.png : path to input PNG file
EOF
)

while getopts "c:ho:" opt; do
  case "$opt" in
    c) COLOR="$OPTARG" ;;
    o) OUTPUT="$OPTARG" ;;
    h) echo "$USAGE"; exit 0 ;;
    \?) echo "Invalid option: -$OPTARG" >&2; exit 1 ;;
  esac
done
shift $((OPTIND - 1))

BORDER="$1"
INPUT="$2"
if [ "${INPUT##*.}" != "png" ]; then
  echo "Input file must be a PNG"
  exit 1
fi

OUTPUT=${OUTPUT:-"${INPUT%.*}-extended.png"}

if [ -z "${COLOR:-}" ]; then
  COLOR=white
  if [ "$(magick identify -format '%A' "$INPUT")" != "Undefined" ] &&
     [ "$(magick identify -format '%[opaque]' "$INPUT")" = "False" ]
  then
    COLOR=none
  fi
fi

set -x
magick "$INPUT" -bordercolor "$COLOR" -border "$BORDER" "$OUTPUT"
oxipng -q "$OUTPUT"
