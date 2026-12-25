# Soma Pamoja: frontend (Flutter)

## Kuendesha
```bash
cd frontend
flutter create . --platforms=android,web   # mara moja tu: huongeza folder za android/ na web/
flutter pub get
flutter run -d chrome                      # au simu iliyounganishwa
flutter test
```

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
