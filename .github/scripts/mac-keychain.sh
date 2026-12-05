#!/usr/bin/env bash
# The release's Developer ID (docs/M22.md §3.1): with the secret APPLE_CERTIFICATE (the .p12 in
# base64), imports it into a keychain of the job's own, with a random password, that codesign
# may use without asking, and writes App Store Connect's key (APPLE_API_KEY_P8, the .p8's text)
# to a file only this user reads. Without the certificate it does nothing: the release is signed
# ad hoc. Some of the secrets without the rest is a mistake, and fails.
#
# Writes to $GITHUB_OUTPUT: signed=true|false, and key_path (the .p8's file) when signed.
# `mac-keychain.sh --delete` takes the keychain and the key's file away again.
set -euo pipefail
keychain="$RUNNER_TEMP/beezip-signing.keychain-db"
key_path="$RUNNER_TEMP/beezip-notary/AuthKey.p8"

if [ "${1:-}" = --delete ]; then
  security delete-keychain "$keychain" 2>/dev/null || true
  rm -rf "$(dirname "$key_path")"
  exit 0
fi

names=(APPLE_CERTIFICATE APPLE_CERTIFICATE_PASSWORD APPLE_SIGNING_IDENTITY APPLE_API_ISSUER APPLE_API_KEY APPLE_API_KEY_P8)
given=0
for n in "${names[@]}"; do [ -n "${!n:-}" ] && given=$((given + 1)); done
if [ "$given" -eq 0 ]; then
  echo "no Developer ID: the app and its disk image are signed ad hoc"
  echo "signed=false" >> "$GITHUB_OUTPUT"
  exit 0
fi
if [ "$given" -ne "${#names[@]}" ]; then
  missing=$(for n in "${names[@]}"; do [ -n "${!n:-}" ] || printf '%s ' "$n"; done)
  echo "::error::signing and notarizing need every one of ${names[*]}; missing: $missing"
  exit 1
fi

password=$(openssl rand -hex 24)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
printf '%s' "$APPLE_CERTIFICATE" | base64 --decode > "$work/certificate.p12"

security create-keychain -p "$password" "$keychain"
security set-keychain-settings -lut 21600 "$keychain"
security unlock-keychain -p "$password" "$keychain"
security import "$work/certificate.p12" -k "$keychain" -P "$APPLE_CERTIFICATE_PASSWORD" \
  -T /usr/bin/codesign -T /usr/bin/security
security set-key-partition-list -S apple-tool:,apple:,codesign: -s -k "$password" "$keychain" > /dev/null
# Searched first, before the login keychain, which stays in the list.
existing=$(security list-keychains -d user | tr -d '"')
# shellcheck disable=SC2086 # one keychain per word
security list-keychains -d user -s "$keychain" $existing

# Valid means it chains to Apple's root: the .p12 carries the Developer ID intermediate too.
if ! security find-identity -v -p codesigning "$keychain" | grep -qF "\"$APPLE_SIGNING_IDENTITY\""; then
  security find-identity -p codesigning "$keychain"
  echo "::error::no valid identity named by APPLE_SIGNING_IDENTITY (the list above shows invalid ones and why)"
  exit 1
fi
echo "signing as $APPLE_SIGNING_IDENTITY"

mkdir -p "$(dirname "$key_path")"
chmod 700 "$(dirname "$key_path")"
printf '%s\n' "$APPLE_API_KEY_P8" > "$key_path"
chmod 600 "$key_path"
{ echo "signed=true"; echo "key_path=$key_path"; } >> "$GITHUB_OUTPUT"
