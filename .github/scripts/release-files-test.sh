#!/usr/bin/env bash
# release-files.sh on made-up artifacts (CI's Linux job), so release.yml's choice of files is
# checked before a tag needs it. The artifacts are every platform's, x64 and ARM64 alike: the
# Store packages of both architectures always go; before 1.0.0 the Windows installers of both
# go, with their latest.json entries, and the portable zips and the other platforms stay; from
# 1.0.0 everything else stays. Platforms naming different versions stop it, as do two naming the
# same update key and a .sig the merged latest.json doesn't name; without any latest.json nothing
# is written.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
fail() { echo "::error::$*"; exit 1; }

# Files in $1, each with its updater signature (.sig).
signed() {
  local d=$1 f
  shift
  for f in "$@"; do
    echo x > "$d/$f"
    echo s > "$d/$f.sig"
  done
}

# A platform's latest.json at $1 for version $2, naming each `key=file` after them.
manifest() {
  local out=$1 v=$2
  shift 2
  printf '%s\n' "$@" | jq -R -n --arg v "$v" --arg b "https://github.com/JoshClose/BeeZip/releases/download/v$v" \
    '{version: $v, notes: "n", pub_date: "2026-11-09T00:00:00Z",
      platforms: ([inputs | split("=") | {key: .[0], value: {signature: "s", url: "\($b)/\(.[1])"}}] | from_entries)}' \
    > "$out"
}

# Every platform's artifacts for version $2, as release.yml downloads them, in $1: Windows and
# Linux for x64 and ARM64, each architecture an artifact of its own, and macOS.
artifacts() {
  local d=$1 v=$2 arch key dir deb rpm
  for arch in x64 arm64; do
    case $arch in
      x64) key=x86_64 dir=windows deb=amd64 rpm=x86_64 ;;
      arm64) key=aarch64 dir=windows-arm64 deb=arm64 rpm=aarch64 ;;
    esac
    mkdir -p "$d/$dir" "$d/${dir/windows/windows-store}"
    echo x > "$d/${dir/windows/windows-store}/BeeZip_${v}_${arch}.msix"
    signed "$d/$dir" "BeeZip_${v}_${arch}-setup.exe" "BeeZip_${v}_${arch}-portable.zip"
    manifest "$d/$dir/latest.json" "$v" \
      "windows-$key-nsis=BeeZip_${v}_${arch}-setup.exe" "windows-$key-portable=BeeZip_${v}_${arch}-portable.zip"

    dir=${dir/windows/linux}
    mkdir -p "$d/$dir"
    signed "$d/$dir" "beezip_${v}_${deb}.deb" "beezip-${v}-1.${rpm}.rpm" "beezip_${v}_${deb/arm64/aarch64}.AppImage"
    manifest "$d/$dir/latest.json" "$v" "linux-$key-deb=beezip_${v}_${deb}.deb" \
      "linux-$key-rpm=beezip-${v}-1.${rpm}.rpm" "linux-$key-appimage=beezip_${v}_${deb/arm64/aarch64}.AppImage"
  done
  mkdir -p "$d/macos"
  echo x > "$d/macos/BeeZip_${v}_aarch64.dmg"
  signed "$d/macos" "BeeZip_${v}_aarch64.app.tar.gz"
  manifest "$d/macos/latest.json" "$v" "darwin-aarch64-app=BeeZip_${v}_aarch64.app.tar.gz"
}

# The files left in $1, by name, one line each.
left() { find "$1" -type f ! -name latest.json -printf '%f\n' | sort; }

# What every release carries, for version $1.
always() {
  local v=$1
  printf '%s\n' "BeeZip_${v}_x64-portable.zip" "BeeZip_${v}_x64-portable.zip.sig" \
    "BeeZip_${v}_arm64-portable.zip" "BeeZip_${v}_arm64-portable.zip.sig" \
    "beezip_${v}_amd64.deb" "beezip_${v}_amd64.deb.sig" "beezip-${v}-1.x86_64.rpm" "beezip-${v}-1.x86_64.rpm.sig" \
    "beezip_${v}_amd64.AppImage" "beezip_${v}_amd64.AppImage.sig" \
    "beezip_${v}_arm64.deb" "beezip_${v}_arm64.deb.sig" "beezip-${v}-1.aarch64.rpm" "beezip-${v}-1.aarch64.rpm.sig" \
    "beezip_${v}_aarch64.AppImage" "beezip_${v}_aarch64.AppImage.sig" \
    "BeeZip_${v}_aarch64.dmg" "BeeZip_${v}_aarch64.app.tar.gz" "BeeZip_${v}_aarch64.app.tar.gz.sig"
}
LINUX_MAC_KEYS='"darwin-aarch64-app","linux-aarch64-appimage","linux-aarch64-deb","linux-aarch64-rpm","linux-x86_64-appimage","linux-x86_64-deb","linux-x86_64-rpm"'

# Before 1.0.0: no installer of either architecture, nor a Store package.
artifacts "$work/early" 0.2.0
bash "$here/release-files.sh" "$work/early" 0.2.0 "$work/early.json" > /dev/null
[ "$(left "$work/early")" = "$(always 0.2.0 | sort)" ] \
  || fail "0.2.0 releases $(left "$work/early" | tr '\n' ' ')"
keys=$(jq -c '.platforms | keys' "$work/early.json")
[ "$keys" = "[$LINUX_MAC_KEYS,\"windows-aarch64-portable\",\"windows-x86_64-portable\"]" ] \
  || fail "0.2.0's latest.json names $keys"
[ "$(jq -r '.version + " " + .pub_date' "$work/early.json")" = "0.2.0 2026-11-09T00:00:00Z" ] \
  || fail "0.2.0's latest.json lost its version or date"

# From 1.0.0: everything but the Store packages.
artifacts "$work/one" 1.0.0
bash "$here/release-files.sh" "$work/one" 1.0.0 "$work/one.json" > /dev/null
want=$( (always 1.0.0; printf '%s\n' BeeZip_1.0.0_x64-setup.exe BeeZip_1.0.0_x64-setup.exe.sig \
  BeeZip_1.0.0_arm64-setup.exe BeeZip_1.0.0_arm64-setup.exe.sig) | sort)
[ "$(left "$work/one")" = "$want" ] || fail "1.0.0 releases $(left "$work/one" | tr '\n' ' ')"
keys=$(jq -c '.platforms | keys' "$work/one.json")
[ "$keys" = "[$LINUX_MAC_KEYS,\"windows-aarch64-nsis\",\"windows-aarch64-portable\",\"windows-x86_64-nsis\",\"windows-x86_64-portable\"]" ] \
  || fail "1.0.0's latest.json names $keys"
for pair in windows-aarch64-nsis=BeeZip_1.0.0_arm64-setup.exe windows-aarch64-portable=BeeZip_1.0.0_arm64-portable.zip \
  windows-x86_64-nsis=BeeZip_1.0.0_x64-setup.exe linux-aarch64-deb=beezip_1.0.0_arm64.deb \
  linux-aarch64-rpm=beezip-1.0.0-1.aarch64.rpm linux-aarch64-appimage=beezip_1.0.0_aarch64.AppImage; do
  url=$(jq -r --arg k "${pair%%=*}" '.platforms[$k].url' "$work/one.json")
  [ "$url" = "https://github.com/JoshClose/BeeZip/releases/download/v1.0.0/${pair#*=}" ] \
    || fail "1.0.0's ${pair%%=*} is $url"
done

# Platforms built from different versions.
artifacts "$work/mixed" 0.2.0
jq '.version = "0.1.9"' "$work/mixed/linux-arm64/latest.json" > "$work/l.json"
mv "$work/l.json" "$work/mixed/linux-arm64/latest.json"
if bash "$here/release-files.sh" "$work/mixed" 0.2.0 "$work/mixed.json" > /dev/null; then
  fail "latest.json files of different versions were merged"
fi

# Two platforms naming one key: an ARM64 build that named its files as x64's.
artifacts "$work/twice" 1.0.0
manifest "$work/twice/windows-arm64/latest.json" 1.0.0 \
  "windows-x86_64-nsis=BeeZip_1.0.0_arm64-setup.exe" "windows-x86_64-portable=BeeZip_1.0.0_arm64-portable.zip"
if bash "$here/release-files.sh" "$work/twice" 1.0.0 "$work/twice.json" > /dev/null; then
  fail "two platforms' windows-x86_64 keys were merged"
fi

# A platform whose latest.json is lost: its .sig files are named nowhere.
artifacts "$work/lost" 1.0.0
rm "$work/lost/linux-arm64/latest.json"
if bash "$here/release-files.sh" "$work/lost" 1.0.0 "$work/lost.json" > /dev/null; then
  fail "the release went on without Linux ARM64's latest.json"
fi

# No updater key: no latest.json anywhere, and none written.
artifacts "$work/nokey" 0.2.0
find "$work/nokey" -name latest.json -delete
bash "$here/release-files.sh" "$work/nokey" 0.2.0 "$work/nokey.json" > /dev/null
[ ! -e "$work/nokey.json" ] || fail "a latest.json was written without any"

echo "release-files.sh: all ok"

# changelog-notes.sh: a version's section, and nothing of the next one; a missing one fails.
cat > "$work/CHANGELOG.md" <<'EOF'
# Changelog

Notes for whoever keeps the file, which mention `## 9.9.9` in passing.

## 0.3.0

A paragraph,
wrapped.

### New

- Three,
  wrapped.

## 0.2.0 (2026-11-20)

- Two.
EOF
notes=$(bash "$here/changelog-notes.sh" "$work/CHANGELOG.md" 0.3.0)
[ "$notes" = $'A paragraph, wrapped.\n\n### New\n\n- Three, wrapped.' ] || fail "0.3.0's notes are: $notes"
notes=$(bash "$here/changelog-notes.sh" "$work/CHANGELOG.md" 0.2.0)
[ "$notes" = "- Two." ] || fail "0.2.0's notes are: $notes"
if bash "$here/changelog-notes.sh" "$work/CHANGELOG.md" 9.9.9 2> /dev/null; then fail "9.9.9 has no section, yet it passed"; fi
bash "$here/changelog-notes.sh" "$here/../../CHANGELOG.md" "$(sed -n 's/^version = "\(.*\)"/\1/p' "$here/../../Cargo.toml" | head -n 1)" > /dev/null \
  || fail "CHANGELOG.md has no section for the workspace's version"
echo "changelog-notes.sh: all ok"
