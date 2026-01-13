# Installation Guide for Windows

## Issue: Flutter Command Not Recognized

The error `'flutter' is not recognized as an internal or external command` means Flutter SDK is not installed or not in your system PATH.

## Solution: Install Flutter SDK

### Step 1: Download Flutter SDK

1. Visit: https://docs.flutter.dev/get-started/install/windows
2. Download the latest Flutter SDK (zip file)
3. Extract to a location like `C:\src\flutter` (avoid spaces in path)
4. **DO NOT** extract to `C:\Program Files\` (requires admin permissions)

### Step 2: Add Flutter to PATH

1. Search for "Environment Variables" in Windows Start menu
2. Click "Edit the system environment variables"
3. Click "Environment Variables" button
4. Under "System variables", find and select "Path", click "Edit"
5. Click "New" and add: `C:\src\flutter\bin` (or your Flutter path)
6. Click "OK" on all dialogs
7. **Restart your terminal/command prompt**

### Step 3: Verify Installation

Open a **new** terminal/command prompt and run:

```bash
flutter --version
flutter doctor
```

### Step 4: Install Required Dependencies

Flutter Doctor will tell you what's missing. For Android development:

#### Java JDK (Required for Android)
- Download JDK 17 or later from: https://www.oracle.com/java/technologies/downloads/
- Or use OpenJDK: https://adoptium.net/
- Install and add to PATH

#### Android Studio (Recommended)
1. Download from: https://developer.android.com/studio
2. Install Android Studio
3. Open Android Studio and complete setup wizard
4. Install Android SDK, Android SDK Platform-Tools
5. Accept Android licenses: `flutter doctor --android-licenses`

#### Android SDK Command-line Tools (Alternative)
- If you don't want full Android Studio
- Download from Android Developer site
- Set ANDROID_HOME environment variable

### Step 5: Run Flutter Doctor

```bash
flutter doctor -v
```

This shows what's installed and what's missing.

## Quick Setup Checklist

- [ ] Flutter SDK downloaded and extracted
- [ ] Flutter added to system PATH
- [ ] Terminal restarted
- [ ] `flutter --version` works
- [ ] Java JDK installed (for Android)
- [ ] Android Studio or Android SDK installed
- [ ] `flutter doctor` shows no critical issues

## After Installation

Once Flutter is installed, navigate to your project and run:

```bash
cd D:\asj
flutter pub get
flutter run
```

## Common Issues

### Issue: "flutter: command not found" after adding to PATH
**Solution**: Restart your terminal/IDE completely. PATH changes require restart.

### Issue: Android licenses not accepted
**Solution**: Run `flutter doctor --android-licenses` and accept all

### Issue: Java version incompatible
**Solution**: Use JDK 17 or later. Check with `java -version`

### Issue: Android SDK not found
**Solution**: 
- Install Android Studio and complete setup
- OR set ANDROID_HOME environment variable to SDK location

## Alternative: Use Android Studio

1. Install Android Studio
2. Open Android Studio
3. File → Open → Select `D:\asj` folder
4. Android Studio will detect Flutter project
5. It will prompt to install Flutter/Dart plugins
6. Install plugins and restart
7. Run from Android Studio

## For This Project Specifically

Since this is a Flutter project (not Java), you need:
- ✅ Flutter SDK (required)
- ✅ Java JDK (required for Android builds)
- ✅ Android Studio or Android SDK (for Android)
- ✅ VS Code or Android Studio (as IDE)

The project uses Dart/Flutter, not Java. Java is only needed as a build tool for Android apps.
