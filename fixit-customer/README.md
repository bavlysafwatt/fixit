# FixIt Customer

Flutter customer app for FixIt - book home repair jobs, track them, chat with the technician and review completed work.

## Requirements

- Flutter 3.50+ (stable)
- An Android emulator/device or iOS simulator/device
- The FixIt backend running (see `../fixit-backend`)

## Setup

1. Install dependencies:

   ```
   flutter pub get
   ```

2. Create `.env` from `.env.example` and set the API URL for your target:

   | Target | `API_BASE_URL` |
   | --- | --- |
   | Physical device (same Wi-Fi) | `http://<YOUR-PC-LAN-IP>:3000/api/v1` |
   | Android emulator | `http://10.0.2.2:3000/api/v1` |
   | iOS simulator / desktop | `http://localhost:3000/api/v1` |
   | Physical device over USB | `adb reverse tcp:3000 tcp:3000` then `http://localhost:3000/api/v1` |

   For a physical device, also allow inbound port 3000 through the Windows firewall
   (Node.js) and make sure the phone and PC are on the same network.
   Cleartext HTTP is enabled for development in `AndroidManifest.xml`
   (`usesCleartextTraffic`); remove it when the API is served over HTTPS.

3. Generate localizations (also runs automatically on build):

   ```
   flutter gen-l10n
   ```

4. Run:

   ```
   flutter run
   ```

## Build for release

1. Set the production API URL in `.env` (it is bundled as an asset, so it must
   be correct before building - it is not a secret, but it is readable from the APK).
2. Configure a signing keystore (the default template signs release with debug keys):
   - create `android/key.properties` (gitignored) with `storeFile`, `storePassword`, `keyAlias`, `keyPassword`
   - add a `signingConfigs` block in `android/app/build.gradle.kts` and use it for `release`
3. Build:

   ```
   flutter build apk --release
   # or
   flutter build appbundle --release
   ```

## Firebase (push notifications)

Not configured yet. Once the Firebase project exists:

```
dart pub global activate flutterfire_cli
flutterfire configure
```

Then add `google-services.json` (Android) / `GoogleService-Info.plist` (iOS).
The app runs without Firebase - push is simply disabled.

## Fonts

IBM Plex Sans Arabic lives in `assets/fonts/` (7 weights) and is declared in
`pubspec.yaml`.

## Project structure

```
lib/
  main.dart                  # bootstrap
  dependency_injection.dart  # get_it registrations
  app/                       # app widget, router, theme
  l10n/                      # ARB files + generated localizations
  core/                      # api, error, storage, localization, utils, widgets
  features/                  # auth, profile, addresses, catalog, jobs, chat
```

Each feature follows Clean Architecture: `data` (datasources, models, repositories),
`domain` (entities, repositories, usecases), `presentation` (cubits, pages, widgets).

## Docs

- `FixIt Customer App Implementation Plan.md` - the phased build plan
- `PROGRESS.md` - phase status and known limitations
