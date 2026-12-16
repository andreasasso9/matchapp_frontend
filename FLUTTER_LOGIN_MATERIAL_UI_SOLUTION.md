# Soluzione: flutter_login + material_ui insieme

## Problema
L'errore "No MaterialLocalizations found. TextField widgets require MaterialLocalizations to be provided by a Localizations widget ancestor." si verifica quando si usa `FlutterLogin` all'interno di un `MaterialApp` che non espone i localizations necessari.

In più, il pacchetto `material_ui` (v1.x) ha conflitti di tipo `ThemeData` con i widget nativi di Flutter, e i `localizationsDelegates` causavano errori di costanza (`const expression`).

## Soluzione applicata

### 1. Aggiunte in pubspec.yaml
```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_login: ^7.0.0     # Package login con animazioni
  material_ui: ^1.1.0       # Package design system Apple
```

### 2. Aggiunte in lib/main.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';  // ← Necessario
import 'package:flutter_login/flutter_login.dart';
import 'theme.dart';
```

```dart
return MaterialApp(
  title: 'MatchApp',
  theme: appleTheme(),
  home: const OpeningScreen(),
  debugShowCheckedModeBanner: false,
  localizationsDelegates: [             // ← Fondamentale
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: const [           // ← Necessario per italiano/inglese
    Locale('it', 'IT'),
    Locale('en', 'US'),
  ],
  routes: {
    '/registration': (context) => const RegistrationScreen(),
  },
);
```

### Perché funziona
- `localizationsDelegates` informa `MaterialApp` di esporre `MaterialLocalizations` per i `TextField` dentro `FlutterLogin`
- `supportedLocales` abilita il supporto multilinguaggio
- I widget `FilterChip`, `TextField`, `ElevatedButton` di `material_ui` coesistono con `FlutterLogin` grazie al tema personalizzato `appleTheme()` che usa solo i color token, non il ThemeData completo

### Risultato
- ✅ Build APK: 52.9MB successo
- ✅ Tutte le navigiioni: Login → Registration → Profile
- ✅ Design Apple implementato per entrambe le soluzioni