<p align="center">
  <img src="mobile/assets/icon/diamond_aevum_icon.svg" width="112" height="112" alt="Diamond-Aevum App Icon" />
</p>

<h1 align="center">Diamond-Aevum</h1>

<p align="center">
  <strong>Versione corrente: <code>0.0.1</code> (build <code>3</code>)</strong><br />
  Applicazione open-source di autogestione personale, finanze su ciclo stipendio reale e calendario per <strong>Android</strong> e <strong>iOS</strong>, sviluppata in Flutter &amp; Dart.
</p>

---

## Panoramica

**Diamond-Aevum** nasce come spazio personale modulare, leggero e 100% locale per gestire le proprie finanze, monitorare i propri budget mensili e organizzare gli impegni giornalieri senza dipendere da servizi esterni obbligatori.

Il codice sorgente è aperto sotto licenza **Apache 2.0**: chiunque può clonare, modificare e adattare l'applicazione alle proprie esigenze. Per il dettaglio completo delle novità e dei bug risolti nella prima release pubblica, consulta [RELEASE_NOTES_v0.0.1.md](./RELEASE_NOTES_v0.0.1.md).

---

## Architettura del Repository

Il progetto separa nettamente lo sviluppo **mobile**, **desktop** e **server** in tre directory indipendenti con versionamento centralizzato in `version.json`:

```text
Diamond-Aevum/
├── .github/
│   └── workflows/
│       ├── build-android.yml     # Analisi statica, test automatici e build APK release Android
│       └── build-ios.yml         # Analisi statica, test automatici e build IPA iOS unsigned
├── mobile/                       # App cross-platform Android & iOS (Flutter & Dart) — v0.0.1+3
│   ├── android/                  # Configurazione Android, Adaptive Icon vettoriale e monochrome
│   ├── ios/                      # Configurazione iOS e set completo AppIcon (fino a 1024x1024)
│   ├── assets/
│   │   ├── fonts/                # Font Inter (Regular, Medium, SemiBold, Bold) integrato offline
│   │   └── icon/                 # Icona vettoriale master SVG (diamond_aevum_icon.svg)
│   ├── hiden_icons/              # Archivio delle icone iniziali generate nel prototipo
│   ├── lib/
│   │   ├── main.dart             # Entrypoint, edge-to-edge e bootstrap degli store locali
│   │   ├── app/                  # Root app con temi statici in cache e delegati i18n
│   │   ├── core/
│   │   │   ├── icons/            # Registro centralizzato icone UI e categorie
│   │   │   ├── models/           # Modelli dati: FinanceCategory, FinanceTransaction, CalendarEvent
│   │   │   ├── state/            # AppSettingsController e FinanceController (SharedPreferences)
│   │   │   ├── theme/            # Sistema cromatico Light/Dark ad alto contrasto e tipografia Inter
│   │   │   ├── utils/            # Motore PaydayCycle (cicli mensili ancorati al giorno stipendio)
│   │   │   └── widgets/          # Componenti UI riusabili e logo vettoriale DiamondAevumLogo
│   │   ├── features/
│   │   │   ├── onboarding/       # Wizard iniziale obbligatorio a 8 passaggi con validazione
│   │   │   ├── shell/            # Shell principale e barra di navigazione flottante a capsula
│   │   │   ├── home/             # Hub centrale con saldo ciclo, budget/giorno, agenda e movimenti
│   │   │   ├── finance/          # Grafico a colonne, filtri e CRUD movimenti (+/-)
│   │   │   ├── budget/           # 3 grafici a torta con percentuali e gestione CRUD categorie
│   │   │   ├── calendar/         # Griglia mensile con indicatore stipendio ed eventi del giorno
│   │   │   └── settings/         # Profilo, ciclo stipendio, valuta, lingua, luminosità e Debug Mode
│   │   └── l10n/                 # Pacchetti multilingua .arb (it, en, es) e codice generato
│   ├── test/                     # Unit test e widget test end-to-end
│   ├── l10n.yaml                 # Configurazione ufficiale Flutter gen-l10n
│   └── pubspec.yaml              # Dipendenze, asset font e versione (0.0.1+3)
├── desktop/                      # Spazio predisposto per il futuro client Desktop
├── server/                       # Spazio predisposto per il futuro backend / sync server
├── version.json                  # Metadati versione e build number del progetto
├── RELEASE_NOTES_v0.0.1.md       # Note di rilascio dettagliate della versione 0.0.1
├── LICENSE                       # Apache License 2.0
└── README.md
```

---

## Funzionalità Principali (`v0.0.1`, build `3`)

### 1. Ciclo Stipendio Reale (`PaydayCycle`)
Invece di vincolare i conteggi dal 1° al 30/31 del mese solare, Diamond-Aevum consente di impostare il proprio **giorno di arrivo dello stipendio (`1–31`)**. Ogni periodo finanziario (es. dal **15 Dic** al **14 Gen**) viene calcolato automaticamente gestendo anche i mesi più corti (come febbraio), garantendo saldo, grafici e budget giornaliero sempre coerenti con il flusso reale.

### 2. Wizard Iniziale Guidato a 8 Passaggi Obbligatori
La configurazione iniziale accompagna l'utente passo dopo passo con un singolo argomento per schermata e validazione obbligatoria dei campi (non è possibile saltare il wizard né proseguire con campi vuoti o email non valide):
1. **Identità**: Nome e Cognome (con anteprima iniziali)
2. **Sesso**: scelta del profilo
3. **Data di nascita**: selettore calendario
4. **Email**: validazione formale dell'indirizzo
5. **Entrate**: fonte principale, valuta (`€`, `$`, `£`, `CHF`) e stipendio mensile stimato (solo numerico)
6. **Giorno dello stipendio**: griglia `1–31` con anteprima immediata dell'intervallo del ciclo attivo
7. **Spese principali**: selezione multipla delle categorie di spesa più frequenti
8. **Aspetto**: scelta della luminosità (`Auto / Chiaro / Scuro`)

Al termine della configurazione, il portafoglio parte sempre pulito (`0,00`) così da lasciare all'utente il pieno controllo sull'inserimento manuale di entrate e uscite.

### 3. Navigazione a 5 Sezioni con `Home` al Centro
La barra inferiore flottante a capsula organizza le aree operative attorno alla **Home**:
- **Finanza**: selettore di ciclo (`< >`), grafico a **colonne** interattivo (Entrate vs Uscite suddivise in 5 intervalli del ciclo con ispezione al tocco), filtro *Tutti / Uscite / Entrate* e aggiunta, modifica o eliminazione manuale dei movimenti (`+` / `-`) con input strettamente numerico.
- **Budget**: 3 modalità di grafico a torta/ciambella (**Entrambi**, **Uscite**, **Entrate**) con **percentuali disegnate direttamente sulle fette**, tasso di risparmio, ripartizione dettagliata e gestore completo delle categorie (aggiungi, modifica nome/icona/colore, elimina).
  - **7 Categorie Entrate di base**: *Stipendio, Regali, Altre entrate, Prestito, Congedo Parentale, Premio Assicurativo, Altro*
  - **10 Categorie Uscite di base**: *Svago, Salute, Acquisti, Trasporti, Studio, Regali, Bellezza, Lavoro, Altro, Carburante*
- **Home** *(centro)*: riepilogo saldo netto del ciclo, giorni al prossimo stipendio, budget giornaliero consigliato, azioni rapide (`+ Spesa`, `+ Entrata`, `+ Evento`), impegni di oggi e ultimi movimenti.
- **Calendario**: griglia mensile con marcatore ambra sul giorno dello stipendio, indicatori per eventi e movimenti, gestione completa (crea, completa, modifica, elimina) degli impegni giornalieri e lista dei movimenti della data selezionata.
- **Impostazioni**: modifica profilo, configurazione giorno stipendio (`1–31`), valuta, gestione categorie, cambio lingua live, selettore luminosità istantaneo (`Auto / Chiaro / Scuro`) e toggle **Modalità Debug**.

### 4. Multilingua Nativo (`.arb`)
L'app utilizza il sistema standard di localizzazione Flutter (`flutter_localizations` + `intl` + `gen-l10n`) con file `.arb` dedicati:
- `mobile/lib/l10n/app_it.arb` — Italiano
- `mobile/lib/l10n/app_en.arb` — English
- `mobile/lib/l10n/app_es.arb` — Español

Anche tutte le **17 categorie finanziarie predefinite** si traducono automaticamente al cambio lingua, preservando eventuali nomi rinominati manualmente dall'utente.

### 5. Modalità Debug
Le funzioni di test e simulazione (caricamento dati demo nel ciclo attivo, svuotamento movimenti/calendario, ripristino categorie di base e riavvio del wizard iniziale) sono nascoste di default e diventano accessibili solo attivando il toggle **Modalità Debug** nelle Impostazioni.

---

## Prerequisiti di Sviluppo

| Strumento | Versione consigliata | Utilizzo |
| :--- | :--- | :--- |
| **Flutter SDK** | `stable` (`3.50+`) | Framework UI Android & iOS |
| **Dart SDK** | `3.14+` *(incluso in Flutter)* | Linguaggio e tooling |
| **Java JDK** | `21` (Temurin / OpenJDK) | Compilazione Gradle Android |
| **Android SDK & NDK** | API `35/36`, NDK `28.2+` | Build APK ed emulatore Android |
| **Xcode** *(solo su macOS)* | Ultima stabile | Compilazione e firma locale iOS |

---

## Installazione e Avvio Locale (`mobile/`)

```powershell
# 1. Entra nella cartella mobile
cd mobile

# 2. Scarica le dipendenze e genera le traduzioni (.arb)
flutter pub get
flutter gen-l10n

# 3. Verifica analisi statica e suite di test
flutter analyze
flutter test

# 4. Avvia su emulatore o dispositivo connesso
flutter run
```

### Compilazione APK Android Release
```powershell
cd mobile
flutter build apk --release
```
L'APK compilato verrà generato in `mobile/build/app/outputs/flutter-apk/app-release.apk`.

---

## Compilazione Automatica (CI/CD)

Il repository include due workflow in `.github/workflows/`:
- **`Build Android APK & CI`** (`build-android.yml`): esegue `flutter analyze`, `flutter test` e produce l'artifact `app-release.apk` ad ogni push/PR su `main` o su avvio manuale.
- **`Build iOS IPA (Unsigned for Sideload)`** (`build-ios.yml`): esegue analisi, test e compila su runner `macos-latest` il pacchetto **`Diamond-Aevum-iOS-unsigned.ipa`** scaricabile dalla sezione *Actions* per l'installazione su dispositivi iOS tramite strumenti di firma/sideload da Windows o macOS.

---

## Licenza

Distribuito sotto **Apache License 2.0** — consulta il file [LICENSE](./LICENSE) per i dettagli completi.
