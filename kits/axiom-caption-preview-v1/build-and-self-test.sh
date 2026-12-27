#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
OUT="$(mktemp -d "${TMPDIR:-/tmp}/axiom-caption-preview.XXXXXX")"
APP="$OUT/Axiom Caption Preview.app"
mkdir -p "$APP/Contents/MacOS"
cp "$HERE/Info.plist" "$APP/Contents/Info.plist"
swiftc -swift-version 5 "$HERE/CaptionPreview.swift" -o "$APP/Contents/MacOS/CaptionPreview"
plutil -lint "$APP/Contents/Info.plist"
codesign --force --sign - "$APP"
codesign --verify --strict "$APP"
"$APP/Contents/MacOS/CaptionPreview" --self-test
printf 'Signed scratch app built (not installed or launched): %s\n' "$APP"
