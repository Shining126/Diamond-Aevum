#!/bin/bash
# The published app is not signed: whoever installs it signs it with their own
# Apple ID, and the program they use looks for the permissions in the signature.
# A signature without an identity is enough to carry them: without, the widget
# could not read what the app writes.
#
#   tool/keep_ios_entitlements.sh build/ios/iphoneos/Runner.app
set -euo pipefail
app="$1"

find "$app/Frameworks" -maxdepth 1 \( -name '*.framework' -o -name '*.dylib' \) -print0 2>/dev/null |
  while IFS= read -r -d '' item; do codesign --force --sign - "$item"; done
codesign --force --sign - --entitlements ios/AevumWidget/AevumWidget.entitlements \
  "$app/PlugIns/AevumWidget.appex"
codesign --force --sign - --entitlements ios/Runner/Runner.entitlements "$app"

codesign --verify --deep --strict "$app"
for bundle in "$app" "$app/PlugIns/AevumWidget.appex"; do
  codesign -d --entitlements - --xml "$bundle" 2>/dev/null | grep -q application-groups
done
