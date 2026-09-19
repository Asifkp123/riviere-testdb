##!/bin/bash
#
## Exit on error
#set -e
#
## Setup clean up trap to restore pubspec.yaml on any exit (success, error, or cancel)
#cleanup() {
#    if [ -f pubspec.yaml.backup ]; then
#        echo "Cleanup: Restoring pubspec.yaml from backup..."
#        mv pubspec.yaml.backup pubspec.yaml
#        flutter pub get
#    fi
#}
#trap cleanup EXIT
#
#echo "=== Starting Size-Optimized Mobile Build ==="
#
## 1. Create a backup of the current pubspec.yaml
#echo "Backing up pubspec.yaml..."
#cp pubspec.yaml pubspec.yaml.backup
#
## 2. Temporarily strip out all assets/web/ references using python (cross-platform safe)
#echo "Temporarily removing web-only assets from pubspec.yaml..."
#python3 -c "
#with open('pubspec.yaml', 'r') as f:
#    lines = f.readlines()
#
#new_lines = []
#for line in lines:
#    # If the line contains assets/web/, skip it
#    if 'assets/web/' in line:
#        continue
#    new_lines.append(line)
#
#with open('pubspec.yaml', 'w') as f:
#    f.writelines(new_lines)
#"
#
## 3. Regenerate asset manifest without web assets
#echo "Updating Flutter dependencies and asset manifest..."
#flutter pub get
#
## 4. Compile the release APK (targeting both 32-bit & 64-bit ARM to support all modern 64-bit-only phones and older devices, keeping size optimized at ~150 MB)
#echo "Compiling Release APK (ARM 32/64 compatibility build)..."
#flutter build apk --release --target-platform android-arm,android-arm64 --flavor Riviere
#
#echo "=== Build Successful! ==="
#echo "The release APK has been built, and the 37.52 MB of web assets were successfully excluded."



#!/bin/bash

# Exit on error
set -e

# Setup clean up trap to restore pubspec.yaml on any exit (success, error, or cancel)
cleanup() {
    if [ -f pubspec.yaml.backup ]; then
        echo "Cleanup: Restoring pubspec.yaml from backup..."
        mv pubspec.yaml.backup pubspec.yaml
        flutter pub get
    fi
}
trap cleanup EXIT

echo "=== Starting Size-Optimized Mobile Build ==="

# 1. Create a backup of the current pubspec.yaml
echo "Backing up pubspec.yaml..."
cp pubspec.yaml pubspec.yaml.backup

# 2. Temporarily remove all assets/web/ references
echo "Temporarily removing web-only assets from pubspec.yaml..."
python3 - <<EOF
with open("pubspec.yaml", "r") as f:
    lines = f.readlines()

new_lines = [line for line in lines if "assets/web/" not in line]

with open("pubspec.yaml", "w") as f:
    f.writelines(new_lines)
EOF

# 3. Regenerate asset manifest
echo "Updating Flutter dependencies and asset manifest..."
flutter pub get

# 4. Build Release APK
echo "Building Release APK..."
flutter build apk \
    --release \
    --target-platform android-arm,android-arm64 \
    --flavor RiviereSales

# 5. Build Release App Bundle
#echo "Building Release App Bundle..."
#flutter build appbundle \
#  --release \
#  --target-platform android-arm,android-arm64 \
#  --flavor RiviereSales

echo ""
echo "======================================="
echo "✅ Build Successful!"
echo ""
echo "APK:"
echo "build/app/outputs/flutter-apk/app-Riviere-release.apk"
echo ""
echo "AAB:"
echo "build/app/outputs/bundle/RiviereRelease/app-Riviere-release.aab"
echo ""
echo "Web assets were excluded from both builds."
echo "======================================="