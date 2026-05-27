#!/bin/bash

# Exit immediately if any command fails
set -e

# 1. Fetch Firebase Auth Token
echo "🔑 Fetching active Firebase CLI login token..."
firebase_token=$(firebase auth:token | tr -d '\r' | tr -d '\n')

# 2. Run Firestore Auto-Increment
echo "📈 Incrementing Customer Care version in Cloud Firestore..."
node scripts/increment_version.js "$firebase_token"

# 3. Build the Flutter Web application
echo "🛠 Building Flutter Web in release mode..."
flutter build web --release

# 4. Deploy the build to Firebase Hosting
echo "🚀 Deploying to Firebase Hosting..."
firebase deploy --only hosting:riviere-customercarelatest

echo "✨ Success! Web app is built, auto-incremented, and deployed successfully."
