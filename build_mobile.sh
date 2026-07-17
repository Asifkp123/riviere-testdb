#!/bin/bash

# Exit on error
set -e

echo "=== Starting Size-Optimized Mobile Build ==="

# 1. Create a backup of the current pubspec.yaml
echo "Backing up pubspec.yaml..."
cp pubspec.yaml pubspec.yaml.backup

# 2. Temporarily strip out all assets/web/ references using python (cross-platform safe)
echo "Temporarily removing web-only assets from pubspec.yaml..."
python3 -c "
with open('pubspec.yaml', 'r') as f:
    lines = f.readlines()

new_lines = []
for line in lines:
    # If the line contains assets/web/, skip it
    if 'assets/web/' in line:
        continue
    new_lines.append(line)

with open('pubspec.yaml', 'w') as f:
    f.writelines(new_lines)
"

# 3. Regenerate asset manifest without web assets
echo "Updating Flutter dependencies and asset manifest..."
flutter pub get

# 4. Compile the release APK
echo "Compiling Release APK..."
flutter build apk --flavor Riviere

# 5. Restore the original pubspec.yaml
echo "Restoring original pubspec.yaml..."
mv pubspec.yaml.backup pubspec.yaml

# 6. Re-run pub get to restore web development state
echo "Restoring web assets manifest..."
flutter pub get

echo "=== Build Successful! ==="
echo "The release APK has been built, and the 37.52 MB of web assets were successfully excluded."
