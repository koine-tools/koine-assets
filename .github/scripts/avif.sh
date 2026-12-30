#!/usr/bin/env sh
# Writes the AVIF copies that koine.tools loads, beside each linocut plate:
# `<name>.avif` at full size and `<name>-640.avif` for small screens.
#
# Only missing copies are written, because published files are immutable. The PNG
# stays the master, and serves link previews and browsers without AVIF.
#
# Needs ImageMagick with AVIF support. Usage: .github/scripts/avif.sh
set -eu

cd "$(dirname "$0")/../.."

find graphics/spirit -name '*.png' | sort | xargs -P 6 -I {} sh -c '
  name=${1%.png}
  [ -e "$name.avif" ] || convert "$1" -strip -quality 60 "$name.avif"
  [ -e "$name-640.avif" ] || convert "$1" -strip -resize 640x -quality 60 "$name-640.avif"
' sh {}
