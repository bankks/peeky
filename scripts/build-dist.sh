#!/bin/bash
# Builds Peeky.app ad-hoc signed (no Apple Developer Program account required)
# and packages it as a .zip ready to share.
#
# Ad-hoc signing is the best achievable UX on the free route: Gatekeeper will
# still flag the app as being from an "unidentified developer" on first launch,
# but — unlike an unsigned or corrupted bundle — it offers the standard
# right-click > Open bypass instead of refusing outright as "damaged".
# Notarization (Apple Developer Program, $99/yr) is what removes that prompt
# entirely; see PLAN.md §6.
set -euo pipefail

cd "$(dirname "$0")/.."

DERIVED_DATA=/tmp/peeky-dist-build
DIST_DIR=dist
APP_NAME=Peeky.app
ZIP_NAME=Peeky.zip

rm -rf "$DERIVED_DATA" "$DIST_DIR"
mkdir -p "$DIST_DIR"

if command -v xcodegen >/dev/null 2>&1; then
  echo "==> Regenerating Xcode project"
  xcodegen generate
else
  echo "==> xcodegen not installed, building from the committed Peeky.xcodeproj as-is"
fi

# Swift Package resolution (libcmark_gfm) hits GitHub over the network and is
# flaky on CI runners ("too many retries") — resolve separately with retries
# before the actual build, which doesn't need network access once resolved.
echo "==> Resolving Swift Package dependencies"
for attempt in 1 2 3; do
  if xcodebuild -resolvePackageDependencies -project Peeky.xcodeproj -scheme Peeky; then
    break
  fi
  if [ "$attempt" = 3 ]; then
    echo "==> Package resolution failed after 3 attempts" >&2
    exit 1
  fi
  echo "==> Resolution attempt $attempt failed, retrying in 10s..."
  sleep 10
done

echo "==> Building Release (ad-hoc signed)"
xcodebuild -project Peeky.xcodeproj -scheme Peeky -configuration Release \
  -derivedDataPath "$DERIVED_DATA" \
  CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY="-" \
  CODE_SIGNING_REQUIRED=YES CODE_SIGNING_ALLOWED=YES DEVELOPMENT_TEAM="" \
  clean build

BUILT_APP="$DERIVED_DATA/Build/Products/Release/$APP_NAME"

echo "==> Verifying signature"
codesign --verify --deep --strict --verbose=2 "$BUILT_APP"

echo "==> Packaging as $ZIP_NAME (ditto preserves the code signature)"
ditto -c -k --sequesterRsrc --keepParent "$BUILT_APP" "$DIST_DIR/$ZIP_NAME"

echo ""
echo "==> Done: $DIST_DIR/$ZIP_NAME"
echo "    This app is ad-hoc signed, NOT notarized. Recipients will see a"
echo "    Gatekeeper warning on first launch and must right-click > Open"
echo "    (see README.md 'Installation' for the exact steps)."
