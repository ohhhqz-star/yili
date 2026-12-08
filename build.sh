#!/bin/zsh
set -e
cd "$(dirname "$0")"

APP_NAME="易历"
BUNDLE_ID="com.zhangqing.yili"
BUILD="$PWD/build"
rm -rf "$BUILD"
mkdir -p "$BUILD/$APP_NAME.app/Contents/MacOS" "$BUILD/$APP_NAME.app/Contents/Resources"

swiftc -O -framework Cocoa main.swift -o "$BUILD/$APP_NAME.app/Contents/MacOS/YiLi"
cp "$PWD/resources/immortal.png" "$BUILD/$APP_NAME.app/Contents/Resources/immortal.png"

cat > "$BUILD/$APP_NAME.app/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key><string>YiLi</string>
    <key>CFBundleIdentifier</key><string>com.zhangqing.yili</string>
    <key>CFBundleName</key><string>易历</string>
    <key>CFBundleDisplayName</key><string>易历</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleShortVersionString</key><string>1.0</string>
    <key>CFBundleVersion</key><string>1</string>
    <key>LSMinimumSystemVersion</key><string>13.0</string>
    <key>LSUIElement</key><true/>
    <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST

codesign --force --sign - "$BUILD/$APP_NAME.app" >/dev/null 2>&1
echo "built: $BUILD/$APP_NAME.app"
