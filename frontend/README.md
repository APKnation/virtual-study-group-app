# Soma Pamoja

A virtual study group app for students in Tanzanian universities, colleges and VETA / vocational training centres. Built with Flutter for **Web and Android**.

> **Status:** frontend prototype only. There is no backend or database yet; all data is sample data and is lost when the app closes.

## Features
- Study groups: create, join, chat, schedule sessions
- Library: share notes, books, past papers and files (max 20 MB each)
- Practice quizzes, progress tracking and personal goals
- Student profile, verification and activity history
- AI study assistant (placeholder screen)

## Requirements
Flutter 3.41 or newer. For Android, also the Android SDK.

## Run
```bash
cd frontend
bash setup.sh           # first time only: creates android/ and web/, then analyzes and tests
flutter pub get         # after dependencies change
flutter run -d chrome   # Web
flutter run             # Android device or emulator
```

## Build
```bash
flutter build web --release   # output: build/web/
flutter build apk --release   # output: build/app/outputs/flutter-apk/app-release.apk
```
The APK is signed with a debug key. Add your own signing key before publishing.

## Demo login
Any valid email and any password of 8+ characters, e.g. `asha@test.com` / `test12345`.

To unlock posting: **Profile > verify student status**, upload any test image or PDF, then tap the demo approve button (debug builds only).

## Structure
```
lib/core       design tokens and theme
lib/data       models, sample data, app state
lib/widgets    reusable components
lib/features   screens
```

## Before real use
The backend must handle authentication, student verification, permissions, file storage and official activity logs. Checks inside the app can be bypassed, and student data must be protected under Tanzania's Personal Data Protection Act, 2022.
