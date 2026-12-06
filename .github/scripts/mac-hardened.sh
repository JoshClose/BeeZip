#!/usr/bin/env bash
# The hardened runtime and Homebrew's wimlib (docs/M22.md §3.2), without Apple's certificate,
# which pull requests never get: the CLI from the app is signed again with an identity made on
# this runner, with the hardened runtime, once with packaging/macos/entitlements.plist and once
# without, and each reads an LZMS WIM through wimlib's library, which `brew install wimlib`
# put in /opt/homebrew/lib. With the entitlements it must read it. Without them the hardened
# runtime's library validation should refuse the library; what it did is printed, and a run
# where it didn't is a warning, not a failure: an identity without a team, unlike a Developer
# ID, may not be held to it.
set -euo pipefail
cli=${1:?usage: mac-hardened.sh <BeeZip.app/Contents/MacOS/bin/beezip>}
entitlements="$PWD/packaging/macos/entitlements.plist"
lzms="$PWD/tests/fixtures/thirdparty/wim/lzms.wim"
[ -f "$cli" ] && [ -f "$entitlements" ] && [ -f "$lzms" ] || { echo "::error::missing: $cli, $entitlements or $lzms"; exit 1; }
fail() { echo "::error::$*"; exit 1; }

work=$(mktemp -d)
keychain="$work/hardened.keychain-db"
password=$(openssl rand -hex 16)
cleanup() { security delete-keychain "$keychain" 2> /dev/null || true; rm -rf "$work"; }
trap cleanup EXIT

name="BeeZip CI hardened runtime"
cat > "$work/req.cnf" <<EOF
[req]
distinguished_name = dn
x509_extensions = ext
prompt = no
[dn]
CN = $name
[ext]
basicConstraints = critical, CA:false
keyUsage = critical, digitalSignature
extendedKeyUsage = critical, codeSigning
EOF
/usr/bin/openssl req -x509 -newkey rsa:2048 -nodes -days 1 -config "$work/req.cnf" \
  -keyout "$work/key.pem" -out "$work/cert.pem" 2> /dev/null
/usr/bin/openssl pkcs12 -export -inkey "$work/key.pem" -in "$work/cert.pem" \
  -passout "pass:$password" -out "$work/identity.p12"
security create-keychain -p "$password" "$keychain"
security unlock-keychain -p "$password" "$keychain"
security import "$work/identity.p12" -k "$keychain" -P "$password" -T /usr/bin/codesign
security set-key-partition-list -S apple-tool:,apple:,codesign: -s -k "$password" "$keychain" > /dev/null
# codesign finds identities only in the search list (deleting the keychain takes it out again).
existing=$(security list-keychains -d user | tr -d '"')
# shellcheck disable=SC2086 # one keychain per word
security list-keychains -d user -s "$keychain" $existing
hash=$(security find-certificate -c "$name" -Z "$keychain" | awk '/^SHA-1/ { print $3 }')
[ -n "$hash" ] || fail "the runner's identity wasn't imported"
security find-identity -p codesigning "$keychain"

sign() { # sign <file> [entitlements]
  local args=(--force --sign "$hash" --options runtime --timestamp=none --identifier app.beezip.cli)
  [ -n "${2:-}" ] && args+=(--entitlements "$2")
  codesign "${args[@]}" "$1"
}
cp "$cli" "$work/with"
cp "$cli" "$work/without"
if ! sign "$work/with" "$entitlements"; then
  echo "codesign refused the identity; trusting it for code signing and trying again"
  sudo security add-trusted-cert -d -r trustRoot -p codeSign -k /Library/Keychains/System.keychain "$work/cert.pem"
  security find-identity -p codesigning "$keychain"
  sign "$work/with" "$entitlements"
fi
sign "$work/without"
for f in with without; do
  echo "== $f the entitlements"
  codesign -dvv "$work/$f" 2>&1 | grep -E '^(Identifier|Authority|TeamIdentifier|CodeDirectory)'
  codesign -dvv "$work/$f" 2>&1 | grep -qE '^CodeDirectory .*flags=.*runtime' || fail "$f: no hardened runtime"
done
codesign -d --entitlements - --xml "$work/with" 2> /dev/null | grep -q 'com.apple.security.cs.disable-library-validation' \
  || fail "the entitlement isn't in the signature"

echo "== LZMS with the entitlements"
"$work/with" test "$lzms" || fail "with the entitlements, the hardened CLI couldn't read LZMS through wimlib"
echo "== LZMS without them"
if out=$("$work/without" test "$lzms" 2>&1); then
  echo "$out"
  echo "::warning::without the entitlements, the hardened runtime still loaded Homebrew's wimlib here (an identity without a team); a Developer ID's is held to library validation"
elif grep -q wimlib <<< "$out"; then
  echo "$out"
  echo "without the entitlements the hardened runtime refused Homebrew's wimlib, as docs/M22.md §3.2 says"
else
  echo "$out"
  fail "without the entitlements the CLI failed for another reason than wimlib"
fi
