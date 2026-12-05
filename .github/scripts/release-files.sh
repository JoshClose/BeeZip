#!/usr/bin/env bash
# The files a release carries (release.yml's `release` job), from the platforms' artifacts in
# <dir>: Windows x64 and ARM64, Linux x64 and ARM64, and macOS. The Microsoft Store packages, of
# both architectures, are always taken out: they go to Partner Center, and nothing can install
# them unsigned (docs/M12.md §5). Before 1.0.0 the Windows installers, of both architectures, and
# their .sig files are taken out too: until then Windows gets the portable zips only.
#
# The platforms' latest.json files are merged into <out>, naming only the files left. An update
# key named by two platforms stops it, and so does a .sig whose file the merged latest.json
# doesn't name: an architecture whose manifest went missing would otherwise leave its copies
# without updates. With no latest.json (no updater key), <out> isn't written.
#
# Usage: release-files.sh <dir> <version> <out>
set -euo pipefail
dir=$1
version=$2
out=$3

find "$dir" -name '*.msix' -print -delete
if [ "${version%%.*}" -eq 0 ]; then
  find "$dir" \( -name '*-setup.exe' -o -name '*-setup.exe.sig' \) -print -delete
fi

mapfile -t parts < <(find "$dir" -name latest.json | sort)
if [ ${#parts[@]} -eq 0 ]; then
  echo "no updater manifest: the release has no updater signature"
  exit 0
fi
jq -e -s 'map(.version) | unique | length == 1' "${parts[@]}" > /dev/null \
  || { echo "::error::the platforms' latest.json name different versions"; exit 1; }
twice=$(jq -r -s '[.[].platforms | keys[]] | group_by(.) | map(select(length > 1) | .[0]) | join(", ")' "${parts[@]}")
if [ -n "$twice" ]; then
  echo "::error::two platforms' latest.json name the same update key: $twice"
  exit 1
fi
names=$(find "$dir" -type f ! -name latest.json -printf '%f\n' | jq -R . | jq -s -c .)
jq -s --argjson names "$names" \
  '.[0] + {platforms: (map(.platforms) | add | with_entries(select(.value.url | split("/") | last | IN($names[]))))}' \
  "${parts[@]}" > "$out"
unnamed=$(find "$dir" -type f -name '*.sig' -printf '%f\n' | sed 's/\.sig$//' | jq -R . | jq -s -r --slurpfile latest "$out" \
  '($latest[0].platforms | map(.url | split("/") | last)) as $named | map(select(IN($named[]) | not)) | join(", ")')
if [ -n "$unnamed" ]; then
  echo "::error::latest.json doesn't name $unnamed, whose .sig is there: was a platform's latest.json lost?"
  exit 1
fi
cat "$out"
