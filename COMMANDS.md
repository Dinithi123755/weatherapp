# 🚀 WeatherHub - Complete Command Reference

All commands for building, running, and deploying your Flutter weather application.

---

## 📋 Table of Contents

1. [Setup Commands](#setup-commands)
2. [Development Commands](#development-commands)
3. [Build Commands](#build-commands)
4. [Testing Commands](#testing-commands)
5. [Deployment Commands](#deployment-commands)
6. [Debugging Commands](#debugging-commands)
7. [Clean & Maintenance](#clean--maintenance)
8. [Doctor & Diagnostics](#doctor--diagnostics)

---

## Setup Commands

### Install Flutter Dependencies
```bash
flutter pub get
```
Installs all packages listed in `pubspec.yaml`

### Upgrade Flutter
```bash
flutter upgrade
```
Updates Flutter to the latest stable version

### Get Latest Pub Packages
```bash
flutter pub upgrade
```
Upgrades all packages to their latest versions

### Add a New Package
```bash
flutter pub add <package_name>
```
Example: `flutter pub add dio`

### Remove a Package
```bash
flutter pub remove <package_name>
```
Example: `flutter pub remove uuid`

### Generate Build Files (Hive)
```bash
flutter pub run build_runner build
```
Generates necessary files for Hive database

### Clean and Regenerate
```bash
flutter pub run build_runner clean
flutter pub run build_runner build
```
Clean previous builds and regenerate

### Watch Mode (Auto-regenerate)
```bash
flutter pub run build_runner watch
```
Continuously watches for changes and regenerates

---

## Development Commands

### Run the App (Default Device)
```bash
flutter run
```
Runs app on connected device or emulator

### Run on Specific Device
```bash
flutter run -d <device_id>
```
Example: `flutter run -d emulator-5554`

### Run in Release Mode
```bash
flutter run --release
```
Runs optimized build (faster performance, can't debug)

### Run in Debug Mode
```bash
flutter run --debug
```
Default mode with debugging capabilities

### Run in Profile Mode
```bash
flutter run --profile
```
Optimized for profiling and performance analysis

### Run with Verbose Logging
```bash
flutter run -v
```
Shows detailed logs for debugging

### List Connected Devices
```bash
flutter devices
```
Shows all available devices/emulators

### Hot Reload (While Running)
```bash
r
```
Press `r` in terminal to reload app with changes

### Hot Restart (While Running)
```bash
R
```
Press `R` in terminal to restart app fully

### Quit Running App
```bash
q
```
Press `q` in terminal to stop the app

---

## Build Commands

### Build APK (Android Release)
```bash
flutter build apk --release
```
Creates optimized APK for Android distribution
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Build APK (Debug)
```bash
flutter build apk --debug
```
Debug APK for testing

### Build AAB (Android App Bundle)
```bash
flutter build appbundle --release
```
Creates optimized AAB for Play Store
Output: `build/app/outputs/bundle/release/app-release.aab`

### Build iOS Release
```bash
flutter build ios --release
```
Builds optimized iOS app
Output: `build/ios/iphoneos/Runner.app`

### Build iOS Debug
```bash
flutter build ios --debug
```
Debug build for iOS

### Build Web Release
```bash
flutter build web --release
```
Builds web version for deployment
Output: `build/web/`

### Build Web Debug
```bash
flutter build web --debug
```
Debug web build

### Build Windows Release
```bash
flutter build windows --release
```
Builds Windows desktop app
Output: `build/windows/runner/Release/`

### Build Linux Release
```bash
flutter build linux --release
```
Builds Linux desktop app
Output: `build/linux/x64/release/bundle/`

### Build macOS Release
```bash
flutter build macos --release
```
Builds macOS desktop app
Output: `build/macos/Build/Products/Release/`

---

## Testing Commands

### Run All Tests
```bash
flutter test
```
Runs all unit and widget tests in `/test` directory

### Run Specific Test File
```bash
flutter test test/widget_test.dart
```
Runs tests from a specific file

### Run Tests with Coverage
```bash
flutter test --coverage
```
Generates coverage report in `coverage/` directory

### Run Tests Verbose
```bash
flutter test -v
```
Shows detailed test output

### Watch Tests (Auto-rerun)
```bash
flutter test --watch
```
Continuously reruns tests on file changes

---

## Deployment Commands

### Deploy to Android Device (Physical)
```bash
adb devices
flutter run -d <device_id>
```
First list devices, then run on specific one

### Deploy APK to Device
```bash
adb install build/app/outputs/flutter-apk/app-release.apk
```
Installs built APK on connected Android device

### Deploy to iOS Device
```bash
flutter run -d <device_id>
cd ios && pod install && cd ..
flutter run -d <device_id>
```
Install pods first, then run

### Deploy to Google Play Store
```bash
# First build AAB
flutter build appbundle --release

# Then upload using Play Console or fastlane
fastlane supply --aab build/app/outputs/bundle/release/app-release.aab
```

### Deploy to App Store (iOS)
```bash
flutter build ios --release
# Then use Xcode or transporter
```

### Deploy Web to Hosting
```bash
flutter build web --release
# Upload contents of build/web/ to your host
```

---

## Debugging Commands

### Enable Debug Logging
```bash
flutter run -v
```
Shows all log output from the app

### Attach Debugger to Running App
```bash
flutter attach
```
Connects debugger to already running app

### Launch with Verbose Logging
```bash
flutter run --verbose
```
Maximum logging detail

### Check Device Logs (Android)
```bash
adb logcat | grep flutter
```
Shows Flutter logs from connected device

### Clear App Data (Android)
```bash
adb shell pm clear com.example.myweatherapp
```
Clears app data and cache

### Launch DevTools
```bash
flutter pub global activate devtools
devtools
```
Opens performance and debugging dashboard

### Open DevTools in Browser
```bash
flutter pub global run devtools --port 9100
```
Then visit: `http://localhost:9100`

---

## Clean & Maintenance

### Clean Build Files
```bash
flutter clean
```
Removes all build artifacts

### Clean and Rebuild
```bash
flutter clean && flutter pub get && flutter run
```
Complete clean slate

### Clean Pub Cache
```bash
flutter pub cache clean
```
Clears package cache

### Get Pub Deps
```bash
flutter pub get
```
Gets all dependencies fresh

### Analyze Code
```bash
flutter analyze
```
Checks for lint issues and errors

### Format Code
```bash
flutter format lib/
```
Formats all Dart files in lib/

### Format Specific File
```bash
flutter format lib/main.dart
```
Formats single file

### Fix Common Issues
```bash
dart fix --apply
```
Auto-fixes common code issues

---

## Doctor & Diagnostics

### Check Flutter Status
```bash
flutter doctor
```
Shows Flutter installation and device status

### Check Detailed Doctor Info
```bash
flutter doctor -v
```
Detailed version information for all tools

### Check Flutter Version
```bash
flutter --version
```
Shows installed Flutter version

### Check Dart Version
```bash
dart --version
```
Shows installed Dart version

### Check All IDE Plugins
```bash
flutter doctor --verbose
```
Detailed information about plugins

### Check Android Setup
```bash
flutter doctor --android-licenses
```
Shows Android SDK license status

### Accept Android Licenses
```bash
flutter doctor --android-licenses --accept
```
Auto-accepts all Android licenses

---

## Useful Command Combinations

### Setup from Scratch
```bash
flutter clean
flutter pub get
flutter pub run build_runner build
flutter run
```

### Build Release APK and Install
```bash
flutter build apk --release && adb install build/app/outputs/flutter-apk/app-release.apk
```

### Development Workflow
```bash
flutter pub get
flutter pub run build_runner watch
# In another terminal:
flutter run -v
```

### Generate and Run
```bash
flutter pub run build_runner clean
flutter pub run build_runner build
flutter run --release
```

### Test and Build
```bash
flutter test
flutter build apk --release
```

### Full Clean and Test
```bash
flutter clean
flutter pub get
flutter test
flutter run --debug
```

---

## Platform-Specific Commands

### Android Emulator

#### List Android Emulators
```bash
emulator -list-avds
```

#### Start Android Emulator
```bash
emulator -avd <emulator_name>
```
Example: `emulator -avd Pixel_4_API_30`

#### List Connected Devices
```bash
adb devices
```

#### Restart ADB
```bash
adb kill-server
adb start-server
```

### iOS Simulator

#### List iOS Simulators
```bash
xcrun simctl list
```

#### Start iOS Simulator
```bash
open -a Simulator
```

#### Kill iOS Simulator
```bash
killall "Simulator"
```

### Web Development

#### Serve Web App Locally
```bash
flutter run -d web-server
```

#### Build Web and Serve
```bash
flutter build web --release
python -m http.server 8000 --directory build/web
```

---

## Performance & Profiling

### Profile App Performance
```bash
flutter run --profile
```

### Generate Performance Timeline
```bash
flutter run --profile -v
```

### Check App Size
```bash
flutter build appbundle --release --analyze-size
```

### Trace App Performance
```bash
flutter trace
```

---

## Useful Aliases (Optional Setup)

Add to your shell profile (`~/.bashrc` or `~/.zshrc`):

```bash
# Flutter development
alias fdr='flutter pub run build_runner build'
alias fdw='flutter pub run build_runner watch'
alias frun='flutter run'
alias fdebug='flutter run --debug'
alias frelease='flutter run --release'
alias fclean='flutter clean'
alias fget='flutter pub get'
alias fupgrade='flutter pub upgrade'
alias ftest='flutter test'
alias fdoctor='flutter doctor -v'
alias fformat='flutter format lib/'
alias fanalyze='flutter analyze'

# Android
alias adbdevices='adb devices'
alias adblogcat='adb logcat | grep flutter'
alias emulators='emulator -list-avds'
```

Then use: `frun`, `fclean`, `ftest`, etc.

---

## Command Troubleshooting

### "Command not found: flutter"
- Ensure Flutter is in your PATH
- Linux/Mac: Add to `~/.bashrc` or `~/.zshrc`
  ```bash
  export PATH="$PATH:~/flutter/bin"
  ```
- Windows: Add Flutter/bin to System PATH

### "No connected devices"
- Check: `flutter devices`
- For Android: Connect device via USB or start emulator
- For iOS: Open Simulator with `open -a Simulator`

### "Build failed"
- Run: `flutter clean && flutter pub get`
- Run: `flutter pub run build_runner clean && flutter pub run build_runner build`
- Check: `flutter doctor -v`

### "Pub get failed"
```bash
flutter pub cache clean
flutter pub get
```

### "Device offline"
```bash
adb kill-server
adb start-server
flutter devices
```

---

## Quick Start Command (All-in-One)

Copy and paste this for quick start:

**First Time:**
```bash
flutter pub get
flutter pub run build_runner build
flutter run
```

**Daily Development:**
```bash
flutter run
# Press 'r' to hot reload, 'R' to restart, 'q' to quit
```

**Before Submission:**
```bash
flutter clean
flutter pub get
flutter pub run build_runner build
flutter test
flutter build apk --release
```

---

## Emergency Reset

If everything is broken:

```bash
flutter clean
flutter pub cache clean
rm -rf ios/Pods ios/Podfile.lock (macOS/Linux)
del ios\Pods ios\Podfile.lock (Windows)
flutter pub get
flutter pub run build_runner clean
flutter pub run build_runner build
flutter run
```

---

## Documentation References

- **[BUILD_AND_RUN.md](./BUILD_AND_RUN.md)** - Detailed setup guide
- **[QUICK_START.md](./QUICK_START.md)** - Quick reference
- **[Official Flutter Docs](https://flutter.dev/docs)** - Complete documentation
- **[Dart Documentation](https://dart.dev/guides)** - Dart language docs

---

## Summary Table

| Task | Command |
|------|---------|
| Setup | `flutter pub get` |
| Run | `flutter run` |
| Hot reload | `r` (while running) |
| Test | `flutter test` |
| Build APK | `flutter build apk --release` |
| Build AAB | `flutter build appbundle --release` |
| Clean | `flutter clean` |
| Format | `flutter format lib/` |
| Analyze | `flutter analyze` |
| Doctor | `flutter doctor -v` |
| Generate | `flutter pub run build_runner build` |
| Watch | `flutter pub run build_runner watch` |
| Devices | `flutter devices` |

---

**Last Updated:** December 2024  
**Version:** 1.0.0  
**For:** WeatherHub Flutter Application
