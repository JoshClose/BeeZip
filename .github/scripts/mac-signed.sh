#!/usr/bin/env bash
# The release's macOS bundles as macOS judges a download (docs/M22.md §3.1), after `cargo xtask
# dist` signed them with the Developer ID and Apple notarized them: the app and its CLI with the
# hardened runtime and the entitlements, Gatekeeper's verdict on the app and the disk image, the
# tickets stapled to both, and the signed CLI still reading LZMS through Homebrew's wimlib
# (§3.2). Any failure fails the release.
set -euo pipefail
bundle=$(cd "${1:?usage: mac-signed.sh <target/dist/PROFILE/bundle>}" && pwd)
app="$bundle/macos/BeeZip.app"
cli="$app/Contents/MacOS/bin/beezip"
dmg=$(find "$bundle/dmg" -name 'BeeZip_*_aarch64.dmg' | head -n 1)
lzms="$PWD/tests/fixtures/thirdparty/wim/lzms.wim"
fail() { echo "::error::$*"; exit 1; }
[ -d "$app" ] && [ -f "$dmg" ] && [ -f "$lzms" ] || fail "missing: $app, $dmg or $lzms"

echo "== signatures"
codesign --verify --deep --strict --verbose=2 "$app"
for code in "$app" "$cli"; do
  info=$(codesign -dvv "$code" 2>&1)
  echo "$info" | grep -E '^(Identifier|Authority|TeamIdentifier|Timestamp|CodeDirectory)'
  echo "$info" | grep -q '^Authority=Developer ID Application:' || fail "$code isn't signed with a Developer ID"
  echo "$info" | grep -qE '^CodeDirectory .*flags=.*runtime' || fail "$code hasn't the hardened runtime"
  echo "$info" | grep -q '^Timestamp=' || fail "$code has no secure timestamp"
  codesign -d --entitlements - --xml "$code" 2>/dev/null | grep -q 'com.apple.security.cs.disable-library-validation' \
    || fail "$code lacks the entitlement that lets it load wimlib"
done
codesign --verify --strict --verbose=2 "$dmg"

echo "== Gatekeeper"
spctl --assess --type execute --verbose=4 "$app" 2>&1 | tee "$RUNNER_TEMP/spctl-app.txt"
grep -q 'source=Notarized Developer ID' "$RUNNER_TEMP/spctl-app.txt" || fail "Gatekeeper doesn't see the app as notarized"
spctl --assess --type open --context context:primary-signature --verbose=4 "$dmg" 2>&1 | tee "$RUNNER_TEMP/spctl-dmg.txt"
grep -q 'source=Notarized Developer ID' "$RUNNER_TEMP/spctl-dmg.txt" || fail "Gatekeeper doesn't see the disk image as notarized"
if command -v syspolicy_check > /dev/null; then
  syspolicy_check distribution "$app" || fail "syspolicy_check distribution refused the app"
fi

echo "== stapled tickets"
xcrun stapler validate "$app" || fail "the app has no stapled ticket"
xcrun stapler validate "$dmg" || fail "the disk image has no stapled ticket"
# The updater's bundle is the app Tauri packed; a ticket there only spares an update an online
# check, so its absence is shown, not failed.
updatable=$(find "$bundle/macos" -name 'BeeZip_*_aarch64.app.tar.gz' | head -n 1)
if [ -n "$updatable" ]; then
  unpacked=$(mktemp -d)
  tar -xzf "$updatable" -C "$unpacked"
  codesign --verify --deep --strict "$unpacked/BeeZip.app" || fail "the updater's app isn't signed"
  xcrun stapler validate "$unpacked/BeeZip.app" \
    || echo "::warning::the updater's app has no stapled ticket; macOS checks it online"
  rm -rf "$unpacked"
fi

echo "== LZMS through Homebrew's wimlib, from the signed CLI"
"$cli" test "$lzms" || fail "the signed CLI couldn't read LZMS (is the entitlement there, and wimlib installed?)"
echo "signed, notarized and stapled"
