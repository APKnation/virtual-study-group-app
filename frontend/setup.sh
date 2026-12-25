#!/usr/bin/env bash
# Huandaa Web na Android. Endesha: bash setup.sh
set -euo pipefail
cd "$(dirname "$0")"

command -v flutter >/dev/null || { echo "Flutter haijapatikana kwenye PATH."; exit 1; }

# --org huunda package ya Android: tz.go.ega.study_group_app
flutter create . --platforms=android,web --org tz.go.ega

# Jina linaloonekana kwa mtumiaji na rangi ya app.
sed -i 's/android:label="study_group_app"/android:label="Soma Pamoja"/' \
  android/app/src/main/AndroidManifest.xml
sed -i 's|<title>study_group_app</title>|<title>Soma Pamoja</title>|; s/content="study_group_app"/content="Soma Pamoja"/' \
  web/index.html
sed -i 's/"name": "study_group_app"/"name": "Soma Pamoja"/; s/"short_name": "study_group_app"/"short_name": "Soma Pamoja"/; s/"#0175C2"/"#1D4ED8"/g' \
  web/manifest.json

flutter pub get
flutter analyze --no-fatal-infos
flutter test

echo
echo "Tayari. Web:     flutter run -d chrome"
echo "        Android: flutter run   (simu ikiwa imeunganishwa, USB debugging imewashwa)"
