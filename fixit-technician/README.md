# FixIt Technician

Android technician app for FixIt - browse matching repair jobs, accept them, progress their status, chat with customers and receive push notifications.

Shares its visual identity with the customer app: the same teal palette, IBM Plex Sans Arabic font and rounded shapes.

## Requirements

- Android Studio with Android SDK 36
- JDK 17+
- The FixIt backend running

## Setup

1. **API URL** - in `gradle.properties`:

   ```
   BASE_URL=http://192.168.1.6:3000/
   ```

   Use `http://10.0.2.2:3000/` for the Android emulator or your PC's LAN IP for a physical device. The URL must end with `/`.

2. **Firebase** - put `google-services.json` (package `com.bavly.fixit_technician`) in `app/`.

3. **Run** - open the project in Android Studio and press Run, or:

   ```
   ./gradlew assembleDebug
   ```

   Cleartext HTTP is enabled for development in `AndroidManifest.xml`.

## Architecture

- Kotlin + Jetpack Compose + Material 3
- Clean Architecture per feature (`data` / `domain` / `presentation`) with MVVM
- Hilt (KSP), Retrofit + OkHttp + Gson, type-safe Navigation Compose, DataStore, Coil
- Socket.IO for real time, Firebase Messaging for push
- English and Arabic with RTL support

```
app/src/main/java/com/bavly/fixit_technician/
  core/        # api, data, di, navigation, network, push, realtime, theme, utils, components
  features/    # auth, profile, technician, catalog, jobs, chat
```

## Release build

1. Create a keystore and `android/key.properties` (gitignored) with `storeFile`, `storePassword`, `keyAlias`, `keyPassword`.
2. Add a `signingConfigs` block in `app/build.gradle.kts` and use it for the `release` build type.
3. Build:

   ```
   ./gradlew assembleRelease
   # or
   ./gradlew bundleRelease
   ```

## Docs

- `FixIt-Technician-App-Implementation-Plan.md` - phased build plan
- `PROGRESS.md` - phase status, checks and known limitations
