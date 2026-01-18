# Pintrst

Pintrst is a Flutter app inspired by Pinterest that showcases feed browsing, pin creation, inbox, profile, and search experiences across Android, iOS, web, and desktop platforms.

## Features
- Infinite scrolling home feed with Riverpod-powered data fetching.
- Search experience with curated categories and chips.
- Create flow for uploading media and adding metadata.
- Profile, inbox, and notification tabs wired into a shared bottom navigation shell.
- Modular architecture: `core` for shared services (routing, theme, network), `features` per domain, and reusable `shared/widgets`.

## Prerequisites
- Flutter 3.38.5 (stable) — install from [flutter.dev](https://docs.flutter.dev/get-started/install).
- Android Studio or VS Code with Flutter/Dart extensions.
- Android SDK 36+, Xcode 15+ (for iOS builds), Chrome/Edge for web.
- A valid [Pexels](https://www.pexels.com/api/) API key for network calls.

## Getting Started
```bash
flutter pub get
flutter analyze
flutter test
```

## Running The App
Provide your API key via a local-only file (ignored by Git):
1. Create `lib/core/constants/api_keys.dart`.
2. Paste: `const String pexelsApiKey = '<YOUR_KEY_HERE>';`
3. Run the desired target, e.g.:
```bash
flutter run --device-id <deviceId>
```
Optional: include `--dart-define=PEXELS_API_KEY=...` to override at runtime.

### Android
```bash
flutter run -d <android-device-id>
```

### iOS (macOS only)
```bash
flutter run -d <ios-device-id>
```

### Web
```bash
flutter run -d chrome
```

## Project Structure
```
lib/
├── core/            # constants, networking, router, theme, utils
├── features/        # auth, home, search, profile, inbox, create
├── shared/widgets/  # reusable components
└── main.dart        # entry point with router + providers
```

## Scripts
- `flutter clean` — remove build artifacts.
- `flutter pub run build_runner build` — regenerate code (if applicable).
- `flutter build apk` / `flutter build ios` — create distributable binaries.

## Contributing
1. Fork the repo and create a feature branch.
2. Run `flutter format . && flutter analyze && flutter test`.
3. Open a pull request describing changes and screenshots if UI-related.

## License
This project is provided as-is for educational purposes.
