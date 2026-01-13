# Quick Setup Guide

## Prerequisites Check

```bash
flutter --version  # Should be >=3.0.0
dart --version     # Should be >=3.0.0
```

## Step-by-Step Setup

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Generate JSON Serialization (Optional but Recommended)

The app works without this step, but code generation provides better performance:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Verify Setup

```bash
flutter analyze
flutter test  # If tests are added
```

### 4. Run the App

**Mobile (iOS/Android):**
```bash
flutter run
```

**Web:**
```bash
flutter run -d chrome
```

**Desktop:**
```bash
flutter run -d windows  # or macos, linux
```

## Common Issues

### Issue: JSON Serialization Errors
**Solution:** Run `flutter pub run build_runner build --delete-conflicting-outputs`

### Issue: Database Errors
**Solution:** 
- Clear app data: Uninstall and reinstall
- Check SQLite compatibility
- Verify permissions

### Issue: Build Failures
**Solution:**
```bash
flutter clean
flutter pub get
flutter run
```

### Issue: Missing Dependencies
**Solution:**
```bash
flutter pub upgrade
flutter pub get
```

## Platform-Specific Setup

### Android
- Minimum SDK: 21
- Target SDK: 33+
- Check `android/app/build.gradle`

### iOS
- Minimum iOS: 12.0
- Check `ios/Podfile`
- Run `pod install` in `ios/` directory

### Web
- No additional setup required
- Test in Chrome for best compatibility

## Development Workflow

1. **Make changes** to code
2. **Hot reload**: Press `r` in terminal (or use IDE)
3. **Hot restart**: Press `R` in terminal
4. **Stop**: Press `q` in terminal

## Next Steps

- Review `README.md` for detailed documentation
- Check `ARCHITECTURE.md` for system design
- Explore the codebase structure
- Add tests as needed
- Configure for production deployment
