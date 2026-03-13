#!/bin/bash
set -e

echo "Building SolarOS screensaver..."

mkdir -p SolarOS.saver/Contents/MacOS

xcrun swiftc \
  -module-name SolarOS \
  -emit-library \
  -o SolarOS.saver/Contents/MacOS/SolarOS \
  -target arm64-apple-macosx14.0 \
  -sdk "$(xcrun --show-sdk-path)" \
  -framework ScreenSaver \
  -framework AppKit \
  -Xlinker -bundle \
  SolarOSView.swift

echo "Build complete: SolarOS.saver"
echo ""
echo "To install:"
echo "  cp -R SolarOS.saver ~/Library/Screen\\ Savers/"
echo ""
echo "Then open System Settings > Screen Saver and select SolarOS."
