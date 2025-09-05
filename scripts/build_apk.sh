#!/bin/bash

echo "🏥 Building TeleMedicine Kiosk APK..."

# Clean previous builds
echo "🧹 Cleaning previous builds..."
flutter clean

# Get dependencies
echo "📦 Getting dependencies..."
flutter pub get

# Build APK
echo "🔨 Building APK..."
flutter build apk --release

echo "✅ Build complete!"
echo "📱 APK location: build/app/outputs/flutter-apk/app-release.apk"
echo ""
echo "📋 Installation instructions:"
echo "1. Enable 'Unknown Sources' in Android settings"
echo "2. Transfer APK to device"
echo "3. Install APK"
echo "4. Set as device owner for full kiosk mode"
echo ""
echo "🔐 Demo credentials:"
echo "Username: admin"
echo "Password: kiosk123"
