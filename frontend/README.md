# Soma Pamoja: frontend (Flutter)

## Kuendesha (Web na Android)
```bash
cd frontend
bash setup.sh           # mara moja: huunda android/ na web/, kisha hukagua na ku-test
flutter run -d chrome   # Web
flutter run             # Android (simu au emulator)
```

## Kutoa toleo la kusambaza
```bash
flutter build web --release   # matokeo: build/web/
flutter build apk --release   # matokeo: build/app/outputs/flutter-apk/app-release.apk
```
APK hii husainiwa kwa debug key: inafaa kwa majaribio tu. Kabla ya Play Store weka signing key yako.

## Muundo
```
lib/core       tokens (vipimo vya Tailwind) na theme
lib/data       models, data ya mfano, AppState
lib/widgets    sehemu zinazotumika tena
lib/features   kurasa
```

## Kumbuka
- Data yote ni ya mfano na hupotea ukifunga app.
- Login, AI, na kufungua faili vinasubiri backend. Mahali pa kuunganisha ni `lib/data/app_state.dart`.
- Flutter haitumii CSS, hivyo `lib/core/tokens.dart` inabeba rangi na spacing za Tailwind.
