#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MOBILE_DIR="$ROOT_DIR/mobile"

if ! command -v flutter >/dev/null 2>&1; then
  echo "Error: Flutter SDK is not installed or not on PATH."
  echo "Install Flutter and re-run: bash scripts/build_apk.sh"
  exit 1
fi

if [ ! -f "$MOBILE_DIR/pubspec.yaml" ]; then
  echo "Error: $MOBILE_DIR/pubspec.yaml not found."
  exit 1
fi

pushd "$MOBILE_DIR" >/dev/null

if [ ! -d android ]; then
  echo "android/ directory not found; generating platform folders with flutter create ."
  flutter create .
fi

flutter pub get
flutter build apk --release

APK_PATH="$MOBILE_DIR/build/app/outputs/flutter-apk/app-release.apk"
if [ -f "$APK_PATH" ]; then
  echo "APK generated at: $APK_PATH"
else
  echo "Build completed, but APK path not found at expected location: $APK_PATH"
fi

popd >/dev/null
