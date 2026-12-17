# Frontend Project – MatchApp Flutter

## Objectivo
Realizzare l'applicazione mobile Flutter che fungi da interfaccia utente per MatchApp, garantendo la fruizione dei servizi di recruiting tecnico sportivo su iOS e Android con un unico codice sorgente.

## Attività chiave
- **Setup progetto Flutter:** Inizializzazione del repository Flutter, configurazione di Android Studio / Xcode, creazione della struttura delle cartelle (lib/, assets/, test/).
- **Interfacce utente (UI/UX):** Progettazione e implementazione delle schermate principali:
  - Schermata di login/registrazione (e-mail/Social Auth).
  - Gestione profilo utente (dati anagrafici, sport, ruolo, foto, tariffa, certificazioni).
  - Pubblicazione/consultazione offerte di lavoro (per società e operatori).
  - Algoritmo Match Score: visualizzazione del punteggio di compatibilità e relativa breakdown (per piani ELITE/TEAM MANAGER).
  - Sistema badge "Verificato" e recensioni certificate.
  - Notifiche push e messaggistica in-app.
- **Integrazione API:** Implementazione dei chiamate REST/GraphQL al backend per autenticazione, profili, matching, recensioni e pagamenti.
- **Gestione stato:** Utilizzo di Provider/Riverpod o Bloc per lo stato dell'applicazione.
- **Testing:** Unit test e widget test per le funzionalità critiche.
- **Build e release:** Creazione degli APK/AAB per Android e IPA per iOS, firmati e pronti per gli store.

## Tecnologie e dipendenze
- Flutter SDK (ultima stable).
- Pacchetti: http/api client, firebase/messaging per push, shared_preferences, flutter_secure_storage, etc.
- Design system coerente con l'identità di marca MatchApp (toni moderni, diretti, inclusivi).

## Punti di attenzione
- Cross-platform: stesso codice deve funzionare su entrambi i sistemi operativi.
- Accessibilità: interfaccia fruibile anche da utenti com meno familiarità con il digitale (settore dilettantistico).
- Performance: tempi di risposta < 1.5s per caricamento profili e calcolo Match Score.
- GDPR compliance: gestione sicura dei dati personali e delle certificazioni caricate.