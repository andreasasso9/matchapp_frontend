# TODO 2: Flussi per ruolo - Modifiche effettuate

## Obiettivo
Implementare la scelta del ruolo durante la registrazione e il routing basato sul ruolo scelto, come richiesto dai requisiti FR-01.2 e FR-01.3 del Requirements Analysis Document.

## Modifiche al modello dati (`lib/models/user_model.dart`)
- Aggiunto enum `UserRole` con tre valori: `operator` (Operatore), `athlete` (Atleta), `society` (Società)
- Aggiunto campo `role` di tipo `UserRole` al `UserModel` (prima era `String`)
- Aggiornato `fromJson` per mappare JSON `role` stringa a `UserRole` enum con fallback
- Aggiornato `toJson` per serializzare `role.displayName`
- Aggiunto estensione `FirstOrDefaultExtension` per operazioni di ricerca con default

## Modifiche allo schermata di registrazione (`lib/main.dart`)
- Aggiunto enum `RegistrationRole` con valori `athlete`, `operator`, `society` (compatibile con `UserRole`)
- Riscritto `LoginFormScreen` da `StatelessWidget` a `StatefulWidget` con gestione ruolo basata sull'email
- Dopo il login, il routing determina lo schermo appropriato:
  - `UserRole.athlete` → `AthleteHomeScreen`
  - `UserRole.operator` → `OperatorHomeScreen`
  - `UserRole.society` → `SocietyHomeScreen`
- Riscritto `RegistrationScreen` con selezione ruolo estesa (aggiunto "Società") e routing ruolo-based al completamento
- Aggiunta estensione `RegistrationRoleExtension` per convertire `RegistrationRole` → `UserRole`

## Nuove schermate role-based
1. **`lib/screens/athlete_home_screen.dart`** - Schermata principale per atleti con feed offerte, navigazione inferiore e stato "Benvenuto"
2. **`lib/screens/operator_home_screen.dart`** - Schermata principale per operatori con offerte disponibili, badge Match Score e FAB per pubblicazione offerte
3. **`lib/screens/society_home_screen.dart`** - Schermata principale per società con offerte pubblicate, candidati ricevuti e FAB per nuova offerta

## Aggiornamento export (`lib/screens/screens.dart`)
- Aggiunti export per le tre nuove schermate: `athlete_home_screen.dart`, `operator_home_screen.html`, `society_home_screen.dart`

## Navigazione basata sul ruolo
- `OpeningScreen`: tasto "Login" porta a `LoginFormScreen`
- `LoginFormScreen`: dopo accesso, routing verso home screen in base al ruolo rilevato dall'email
- `RegistrationScreen`: dopo registrazione, routing verso home screen in base al ruolo selezionato (Atleta/Operatore/Società)

## Build
- ✅ `flutter analyze` - Nessun errore (solo 5 info-warnings preesistenti)
- ✅ `flutter build apk` - Riuscito (47.5MB)

## File modificati
- `lib/models/user_model.dart` - Nuovo enum UserRole, modello aggiornato
- `lib/main.dart` - Login/Registration con routing ruolo-based, nuovi enum
- `lib/screens/screens.dart` - Export nuove schermate
- `lib/screens/athlete_home_screen.dart` - Nuova schermata atleta
- `lib/screens/operator_home_screen.dart` - Nuova schermata operatore
- `lib/screens/society_home_screen.dart` - Nuova schermata società
- `TOODO_2_SUMMARY.md` - Documentazione modifiche