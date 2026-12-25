# Soma Pamoja

A virtual study group app for students in Tanzanian universities, colleges and VETA / vocational training centres. Built with Flutter for **Web and Android**.

## Features
- Study groups: create, join, chat, schedule sessions
- Library: share notes, books, past papers and files (max 20 MB each)
- Practice quizzes, progress tracking and personal goals
- Student profile, verification and activity history
- AI study assistant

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

## Structure
```
lib/core       design tokens and theme
lib/data       models, sample data, app state
lib/widgets    reusable components
lib/features   screens
```
