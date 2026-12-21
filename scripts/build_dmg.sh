#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DIST_DIR="$ROOT_DIR/dist"
APP_DIR="$("$ROOT_DIR/scripts/build_app_bundle.sh")"
APP_NAME="${APP_DIR:t}"
DISPLAY_NAME="${APP_NAME%.app}"
ARTIFACT_NAME="${DISPLAY_NAME// /-}"
STAGING_DIR="$ROOT_DIR/.build/dmg-staging/$ARTIFACT_NAME"
DMG_PATH="$DIST_DIR/$ARTIFACT_NAME.dmg"

rm -rf "$STAGING_DIR"
rm -f "$DMG_PATH"
mkdir -p "$STAGING_DIR" "$DIST_DIR"
cp -R "$APP_DIR" "$STAGING_DIR/$APP_NAME"
ln -s /Applications "$STAGING_DIR/Applications"

hdiutil create \
  -volname "$DISPLAY_NAME" \
  -srcfolder "$STAGING_DIR" \
  -ov \
  -format UDZO \
  "$DMG_PATH"

echo "Created:"
echo "  $DMG_PATH"
