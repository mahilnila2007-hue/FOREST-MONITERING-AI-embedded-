# AGROSPRAY AI

Android-only Flutter application for smart agriculture monitoring, AI disease detection, rover control, spray logs, analytics, and profile management.

## Features

- Firebase Authentication login and register
- Persistent session handling through Firebase Auth
- Dashboard with crop health and rover overview
- AI disease detection from camera or gallery images
- ESP32 rover control with HTTP commands
- Spray, rover, and infection monitoring dashboards
- Gallery history and map-based rover tracking
- Push notification support
- Auto-spray toggle and analytics charts

## Android Setup

1. Install Flutter stable and Android Studio.
2. Run `flutter pub get`.
3. Configure Firebase for Android using FlutterFire:
   - `flutterfire configure`
   - Replace the placeholder values in `lib/firebase_options.dart` or regenerate the file with FlutterFire.
   - Add `android/app/google-services.json`.
4. Add your Google Maps API key in `android/app/src/main/AndroidManifest.xml`.
5. Update the AI API endpoint and ESP32 IP/paths in `lib/utils/constants.dart` and the service classes.
6. Run on an Android device with camera, internet, and location permissions granted.

## Notes

- The project is intentionally Android-only.
- AI detection and rover responses fall back to demo data when the network is unavailable.
- Cleartext HTTP is enabled for local ESP32 communication.