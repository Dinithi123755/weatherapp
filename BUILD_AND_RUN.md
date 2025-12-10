# WeatherHub - Build & Run Instructions

## 🚀 Prerequisites

Before running the app, ensure you have:

1. **Flutter SDK** (3.9 or higher)
   - Download from: https://flutter.dev/docs/get-started/install

2. **Dart SDK** (3.0 or higher)
   - Included with Flutter

3. **IDE/Editor**
   - Android Studio
   - VS Code with Flutter extension
   - IntelliJ IDEA

4. **Android/iOS SDK**
   - Android SDK for Android development
   - Xcode for iOS development

---

## 📥 Getting the Project

1. Navigate to project directory:
```bash
cd c:\Users\HP\OneDrive\Desktop\myproject\myweatherapp
```

2. Verify Flutter installation:
```bash
flutter --version
dart --version
```

---

## 🔧 Installation Steps

### Step 1: Get Dependencies
```bash
flutter pub get
```

This downloads all required packages from pub.dev:
- provider (state management)
- dio (HTTP client)
- hive (database)
- lottie (animations)
- syncfusion_flutter_charts (charts)
- geolocator (location)
- flutter_local_notifications (notifications)
- And more...

**Expected output:**
```
Running "flutter pub get" in myweatherapp...
Resolving dependencies...
Got dependencies in X seconds.
```

### Step 2: Verify Project
```bash
flutter doctor
```

Check for any issues with your setup. Output should show:
- ✓ Flutter (X.X.X)
- ✓ Android toolchain
- ✓ Xcode (if on macOS)
- ✓ VS Code with Flutter extension

---

## ▶️ Running the App

### On Android Emulator

1. **Start Android Emulator**
```bash
emulator -avd <emulator_name>
# Or use Android Studio
```

2. **Check connected devices**
```bash
flutter devices
```

3. **Run the app**
```bash
flutter run
```

### On Physical Android Device

1. **Enable Developer Mode**
   - Settings > About phone > Tap Build number 7 times
   - Settings > Developer options > Enable USB debugging

2. **Connect via USB**

3. **Check connected devices**
```bash
flutter devices
```

4. **Run the app**
```bash
flutter run
```

### On iOS Simulator

1. **Start iOS Simulator**
```bash
open -a Simulator
```

2. **Run the app**
```bash
flutter run -d iPhone
```

### On Physical iOS Device

1. **Open iOS project**
```bash
open ios/Runner.xcworkspace
```

2. **Sign the app in Xcode**
   - Select team
   - Set bundle identifier

3. **Run from Xcode or Flutter**
```bash
flutter run -d <device_id>
```

### On Web Browser

```bash
flutter run -d web-server
```

Navigate to `http://localhost:5000` in your browser.

---

## 🔨 Build Commands

### Android Build

**Debug APK**
```bash
flutter build apk --debug
```
Output: `build/app/outputs/flutter-app.apk`

**Release APK**
```bash
flutter build apk --release
```
Output: `build/app/outputs/app-release.apk`

**App Bundle** (for Google Play)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/app-release.aab`

### iOS Build

**Debug**
```bash
flutter build ios --debug
```

**Release**
```bash
flutter build ios --release
```

### Web Build

**Release**
```bash
flutter build web --release
```
Output: `build/web/`

---

## 🧪 Development Mode

### Hot Reload
While app is running:
```bash
r - Hot reload
R - Hot restart
h - Help
q - Quit
```

### Debug Mode Output
```bash
flutter run -v
```

Verbose output shows:
- Dart code paths
- Asset loading
- Package loading
- Performance metrics

---

## 📱 Testing

### Run All Tests
```bash
flutter test
```

### Run Specific Test File
```bash
flutter test test/my_test.dart
```

### Test with Coverage
```bash
flutter test --coverage
```

---

## 🧹 Cleaning & Reset

### Clean Build Artifacts
```bash
flutter clean
```

This removes:
- Build directories
- Generated files
- Temporary files

### Get Fresh Dependencies
```bash
flutter pub get
```

### Complete Reset
```bash
flutter clean
flutter pub get
flutter pub cache repair
flutter run
```

---

## 📊 Project Analysis

### Check Project Health
```bash
flutter analyze
```

Shows:
- Code issues
- Lint warnings
- Best practice violations

### Check Package Size
```bash
flutter pub global run tuneup check
```

### Check Dependencies
```bash
flutter pub outdated
```

Shows which packages have updates available.

---

## 🖥️ IDE Setup

### VS Code
1. Install Flutter extension
2. Press `Ctrl+Shift+P` → "Flutter: New Project"
3. Or open project folder directly
4. Use Debug > Start Debugging (F5)

### Android Studio
1. File > New > New Flutter Project
2. Select Flutter Application
3. Select project location
4. Click Run (Shift + F10)

### IntelliJ IDEA
1. Plugins > Flutter (install if needed)
2. File > New > New Flutter Project
3. Run > Run (Shift + F10)

---

## 🔑 Configuration Files

### pubspec.yaml
Main project configuration file
```yaml
name: myweatherapp
description: Flutter weather app
version: 1.0.0+1
```

### analysis_options.yaml
Dart analysis configuration for code quality

### android/build.gradle
Android build configuration

### ios/Podfile
iOS dependency configuration

---

## 📍 File Locations

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/core/services/` | API & storage services |
| `lib/features/*/views/` | UI screens |
| `lib/features/*/viewmodels/` | Business logic |
| `lib/utils/` | Constants & theme |
| `assets/` | Images & animations |
| `pubspec.yaml` | Dependencies |

---

## ⚠️ Common Issues & Solutions

### Issue: "Flutter not found"
**Solution:**
```bash
export PATH="$PATH:/path/to/flutter/bin"
# Or add to .bashrc/.zshrc permanently
```

### Issue: "No devices found"
**Solution:**
```bash
flutter devices
# Start emulator or connect physical device
```

### Issue: "CocoaPods error"
**Solution:**
```bash
cd ios
pod install --repo-update
cd ..
flutter clean
flutter run
```

### Issue: "pub cache corrupted"
**Solution:**
```bash
flutter pub cache repair
flutter pub get
```

### Issue: "Gradle error"
**Solution:**
```bash
flutter clean
cd android
./gradlew clean
cd ..
flutter run
```

---

## 📊 Performance Monitoring

### Frame Rate Analysis
```bash
flutter run --profile
```

In app: `Shift + P` to show performance overlay

### Memory Usage
```bash
flutter run --profile
# Open DevTools: `d` while app running
```

### Build Time Analysis
```bash
flutter build apk --analyze-size
```

---

## 🔐 Security Notes

1. **API Key Security**
   - Currently in source code
   - For production: Use environment variables
   - `.env` file for development

2. **Sensitive Data**
   - Don't commit API keys to version control
   - Use Flutter Secure Storage for tokens
   - Never hardcode passwords

3. **Permissions**
   - Check AndroidManifest.xml
   - Check Info.plist (iOS)
   - Test permission flows

---

## 📦 Deployment Checklist

Before deployment:

- ✅ Run `flutter analyze`
- ✅ Run all tests
- ✅ Verify API key is correct
- ✅ Check all permissions
- ✅ Update version number
- ✅ Update CHANGELOG
- ✅ Test on real device
- ✅ Check all 5 features work
- ✅ Verify notifications work
- ✅ Test offline functionality

---

## 🚀 App Store Submission

### Google Play Store
1. Sign APK/AAB
2. Create app listing
3. Add screenshots
4. Set pricing
5. Submit for review

### Apple App Store
1. Create App ID
2. Create certificates
3. Sign app
4. Add app info
5. Submit for review

---

## 📞 Getting Help

### Documentation
- Flutter: https://flutter.dev/docs
- Dart: https://dart.dev/guides
- Pub.dev: https://pub.dev

### Troubleshooting
- Check `flutter doctor` output
- Review error messages carefully
- Search StackOverflow for errors
- Check GitHub issues for packages

### Project Documentation
- [README.md](./README.md) - Quick overview
- [DOCUMENTATION.md](./DOCUMENTATION.md) - Full guide
- [ARCHITECTURE.md](./ARCHITECTURE.md) - Technical details

---

## 🎓 Development Workflow

### Typical Day
```bash
# Start of day
flutter devices
flutter run

# Make changes
# App hot reloads automatically

# Test changes
flutter test

# End of day
git add .
git commit -m "feature: add new feature"
```

### Release Workflow
```bash
# Prepare
flutter clean
flutter pub get
flutter analyze
flutter test

# Build
flutter build apk --release

# Test APK
# Verify on device

# Deploy
# Upload to Play Store
```

---

## ✅ Verification Checklist

After running the app, verify:

- ✅ App launches successfully
- ✅ Home screen shows weather
- ✅ Search functionality works
- ✅ Forecast tab displays data
- ✅ Can add to favorites
- ✅ Can create alerts
- ✅ Notifications appear
- ✅ No console errors
- ✅ No warning messages
- ✅ Performance is smooth

---

**Happy Coding! 🚀**

Made with ❤️ using Flutter

For questions, refer to documentation files:
- [DOCUMENTATION.md](./DOCUMENTATION.md)
- [ARCHITECTURE.md](./ARCHITECTURE.md)
- [QUICK_START.md](./QUICK_START.md)
