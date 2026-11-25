#!/bin/bash

# Exit on error
set -e

# Setup clean up trap to restore pubspec.yaml on any exit (success, error, or cancel)
cleanup() {
    if [ -f pubspec.yaml.backup ]; then
        echo ""
        echo "Cleanup: Restoring pubspec.yaml from backup..."
        mv pubspec.yaml.backup pubspec.yaml
        flutter pub get > /dev/null 2>&1 || true
        echo "Cleanup complete."
    fi
}
trap cleanup EXIT INT TERM HUP

echo "=== Starting Size-Optimized Mobile Build ==="

# 1. Create a backup of the current pubspec.yaml
echo "1. Backing up pubspec.yaml..."
cp pubspec.yaml pubspec.yaml.backup

# 2. Temporarily remove all assets/web/ references
echo "2. Temporarily removing web-only assets from pubspec.yaml..."
python3 - <<EOF
with open("pubspec.yaml", "r") as f:
    lines = f.readlines()

new_lines = [line for line in lines if "assets/web/" not in line]

with open("pubspec.yaml", "w") as f:
    f.writelines(new_lines)
EOF

# 3. Regenerate asset manifest
echo "3. Updating Flutter dependencies and asset manifest..."
flutter pub get

# 4. Build Size-Optimized Release APKs
# --split-per-abi: Splits into architecture-specific APKs (~120-140 MB each).
# --obfuscate & --split-debug-info: Strips symbols and function names from libapp.so (saves ~15-20 MB).
echo "4. Building Size-Optimized Release APKs (split-per-abi + obfuscation)..."
mkdir -p build/app/outputs/symbols

flutter build apk \
    --release \
    --split-per-abi \
    --obfuscate \
    --split-debug-info=build/app/outputs/symbols \
    --flavor RiviereSales

# Remove the emulator x86_64 apk if generated so only phone APKs remain
rm -f build/app/outputs/flutter-apk/*x86*

# 5. Build Release App Bundle (AAB for Google Play Store)
#echo ""
#echo "5. Building Release App Bundle (.aab) with obfuscation..."
#flutter build appbundle \
#    --release \
#    --obfuscate \
#    --split-debug-info=build/app/outputs/symbols \
#    --flavor RiviereSales

echo ""
echo "================================================================="
echo "✅ Build Successful!"
echo ""
echo "Optimized APK outputs in build/app/outputs/flutter-apk/:"
echo " • app-rivieresales-arm64-v8a-release.apk  (For modern phones, ~130-145 MB)"
echo " • app-rivieresales-armeabi-v7a-release.apk (For older 32-bit phones, ~115-125 MB)"
echo ""
echo "App Bundle (.aab) output in build/app/outputs/bundle/:"
echo " • build/app/outputs/bundle/rivieresalesRelease/app-rivieresales-release.aab"
echo ""
echo "NOTE:"
echo "• The AAB bundle is for Google Play Store (delivers ~60-80 MB per user)."
echo "• The 'arm64-v8a' APK is for direct installation on modern devices."
echo "================================================================="
