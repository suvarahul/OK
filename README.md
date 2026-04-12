# Shiyari App (Flutter + Firebase + Admin Panel)

This repository contains a starter implementation for a **Shiyari/Shayari app** using Flutter and Firebase:

- `mobile/`: user-facing Flutter app (Android/iOS/Web) to browse shayari and save favorites.
- `admin/`: Flutter web admin panel to manage shayari content in Firestore.

## Features

### Mobile App
- Browse latest shayari from Firestore.
- Search shayari by title/body.
- Save/remove favorites per signed-in user.

### Admin Panel
- Admin sign-in with Firebase Auth.
- Create, edit, delete shayari entries.
- Tag/categorize entries.

## Firestore Model

Collection: `shayari`

Document fields:
- `title` (string)
- `body` (string)
- `tags` (array<string>)
- `author` (string)
- `createdAt` (timestamp)
- `updatedAt` (timestamp)

Collection: `users/{uid}/favorites`
- `shayariId` (string)
- `savedAt` (timestamp)

## Quick Start

1. Create a Firebase project.
2. Enable Authentication (Email/Password).
3. Create Firestore database.
4. Add FlutterFire to both `mobile/` and `admin/` apps.
5. Replace `firebase_options.dart` placeholders.
6. Run apps:

```bash
cd mobile && flutter pub get && flutter run
cd admin && flutter pub get && flutter run -d chrome
```

## Build APK

From repository root:

```bash
bash scripts/build_apk.sh
```

What this script does:
- Checks whether Flutter is installed.
- Ensures the `mobile/` project exists.
- Generates Android platform files (via `flutter create .`) if missing.
- Runs `flutter pub get`.
- Builds release APK with `flutter build apk --release`.

Expected output APK path:
- `mobile/build/app/outputs/flutter-apk/app-release.apk`


## Git Version Tags (v1 to v4)

To create local Git tags for versions **v1, v2, v3, v4** on the current commit:

```bash
bash scripts/tag_versions_v1_to_v4.sh
```

If your repository has a remote named `origin`, push those tags with:

```bash
git push origin v1 v2 v3 v4
```

## Security Rules

Use `firestore.rules` as a baseline and refine according to your admin strategy.
