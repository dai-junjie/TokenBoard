#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
APP_NAME="LabforgeMenuBarApp"
DISPLAY_NAME="TokenBoard"
INFO_PLIST="$ROOT_DIR/Packaging/Info.plist"
SCRATCH_DIR="$ROOT_DIR/.build/app"
PACKAGE_DIR="$ROOT_DIR/.build/package"
APP_DIR="$PACKAGE_DIR/$DISPLAY_NAME.app"
CONTENTS_DIR="$APP_DIR/Contents"
MACOS_DIR="$CONTENTS_DIR/MacOS"
RESOURCES_DIR="$CONTENTS_DIR/Resources"
APP_ICON="$ROOT_DIR/Packaging/AppIcon.icns"

rm -rf "$APP_DIR"
mkdir -p "$MACOS_DIR" "$RESOURCES_DIR"

BUILD_ARGS=(
  -c release
  --arch arm64
  --arch x86_64
  --product "$APP_NAME"
  --package-path "$ROOT_DIR"
  --scratch-path "$SCRATCH_DIR"
)
swift build "${BUILD_ARGS[@]}" >&2
RELEASE_BIN="$(swift build "${BUILD_ARGS[@]}" --show-bin-path)/$APP_NAME"
lipo "$RELEASE_BIN" -verify_arch arm64
lipo "$RELEASE_BIN" -verify_arch x86_64

cp "$RELEASE_BIN" "$MACOS_DIR/$APP_NAME"
cp "$INFO_PLIST" "$CONTENTS_DIR/Info.plist"
cp "$APP_ICON" "$RESOURCES_DIR/AppIcon.icns"
chmod +x "$MACOS_DIR/$APP_NAME"

codesign --force --deep --sign - "$APP_DIR" >&2

echo "$APP_DIR"
