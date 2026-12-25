# Diamond-Aevum — Note di Rilascio `v0.0.1` (build `3`)

**Data:** 2026-12-26  
**Componente:** Mobile (`Android` & `iOS`, Flutter & Dart)  
**Versione:** `0.0.1+3`  

---

## Riepilogo del Rilascio

Prima release pubblica del progetto **Diamond-Aevum**, strutturata in un workspace modulare (`mobile/`, `desktop/`, `server/`) con applicazione mobile Android & iOS completa per la gestione delle finanze personali su ciclo stipendio reale, analisi budget e calendario giornaliero.

---

## Funzionalità Implementate

### Architettura e Struttura
- Separazione netta del repository in `mobile/`, `desktop/` e `server/`, con versionamento centralizzato in `version.json` e `.gitignore` configurato per proteggere file sensibili e artefatti di build.
- Persistenza interamente locale tramite `SharedPreferences` suddivisa tra `AppSettingsController` (profilo, preferenze ciclo, lingua, luminosità, stato Debug Mode) e `FinanceController` (categorie, movimenti ed eventi calendario).
- Pipeline CI/CD in `.github/workflows/` per:
  - analisi statica, test automatici e build `app-release.apk` Android;
  - analisi statica, test automatici e generazione del pacchetto `Diamond-Aevum-iOS-unsigned.ipa` su `macos-latest`.

### Identità Visiva, Tipografia e Prestazioni
- Design editoriale minimalista ad alto contrasto con superfici neutre pure in modalità **Chiara** (`#FAFAFA` / `#FFFFFF` / `#F2F2F2`) e **Scura** (`#09090B` / `#131316` / `#1D1D21`).
- Font **Inter** (`Regular`, `Medium`, `SemiBold`, `Bold`) integrato offline in `mobile/assets/fonts/`, abbinato a etichette e indici monospaziati e cifre tabellari per tutti gli importi.
- Nuova icona vettoriale **Diamond-Aevum** a 4 quadranti ruotati di 45° con quadrante superiore in cristallo ambra sfaccettato (`#FCD34D → #F59E0B → #D97706`), riflesso diagonale, ombre di contatto e quadranti platino/titanio/ardesia:
  - Master SVG in `mobile/assets/icon/diamond_aevum_icon.svg`
  - Android Adaptive Icon vettoriale + variante monocromatica + PNG `mipmap-*`
  - Set completo iOS `AppIcon.appiconset` (fino a `1024×1024`)
  - Widget vettoriale interno `DiamondAevumLogo`

### Onboarding Obbligatorio a 8 Passaggi
- Rimossa la possibilità di saltare la configurazione iniziale (`Skip`).
- Introdotta la validazione obbligatoria su tutti i passaggi (pulsante *Continua* abilitato solo con dati validi):
  1. Nome e Cognome
  2. Sesso
  3. Data di nascita
  4. Indirizzo Email (con controllo formato)
  5. Entrata principale, valuta e stipendio stimato (> 0, solo cifre)
  6. Giorno dello stipendio (griglia `1–31` con anteprima del ciclo attivo)
  7. Categorie di spesa più frequenti (almeno una selezione)
  8. Modalità luminosità (`Auto / Chiaro / Scuro`)
- Al termine del wizard il saldo iniziale resta a `0,00` per permettere l'inserimento manuale reale da parte dell'utente.

### Sezioni Operative (`Finanza`, `Budget`, `Home`, `Calendario`, `Impostazioni`)
- **Motore Ciclo Stipendio (`PaydayCycle`)**: calcola periodi mensili reali ancorati al giorno di accredito (`1–31`) con gestione automatica dei mesi da 28/29/30 giorni.
- **Finanza**: navigazione cicli, grafico a **colonne** interattivo (Entrate vs Uscite in 5 intervalli con ispezione al tocco), filtri e CRUD completo di movimenti `+` / `-`.
- **Budget**: 3 grafici a torta (**Entrambi**, **Uscite**, **Entrate**) con percentuali rese direttamente sulle fette + gestore CRUD delle categorie (7 Entrate e 10 Uscite predefinite).
- **Home** *(al centro)*: saldo del ciclo, conto alla rovescia al prossimo stipendio, budget giornaliero disponibile, azioni rapide, agenda odierna e movimenti recenti.
- **Calendario**: griglia mensile con indicatore ambra sul giorno dello stipendio, CRUD completo per gli impegni e vista movimenti della data scelta.
- **Impostazioni**: bottom sheet dedicate per *Modifica profilo* e *Giorno dello stipendio* (`1–31`), selettore valuta, gestione categorie, selettore lingua live, luminosità e **Modalità Debug** per gli strumenti di test.

### Localizzazione (`.arb`)
- Supporto multilingua nativo per **Italiano (`it`)**, **English (`en`)** e **Español (`es`)** tramite file `.arb` in `mobile/lib/l10n/`.
- Traduzione automatica di tutte le 17 categorie finanziarie predefinite al cambio lingua, con preservazione dei nomi personalizzati dall'utente.

---

## Bug Fix e Miglioramenti Principali

- **Eliminato il lag nel cambio Chiaro / Scuro**: memorizzati `AppTheme.light` e `AppTheme.dark` come istanze statiche in cache, impostato `themeAnimationDuration: Duration.zero`, rimosso il `BackdropFilter` full-screen costoso sulla barra inferiore e isolato l'ascolto di `FinanceController` dentro `MainShell`.
- **Risolto il contrasto illeggibile delle chip selezionate nel wizard in Dark Mode**: corretto `ChipThemeData` tramite `WidgetStateColor` e stile esplicito su `FilterChip` affinché testo e icone selezionati siano sempre leggibili in entrambe le modalità.
- **Risolta la validazione del campo importo**: aggiunto `FilteringTextInputFormatter` strettamente numerico (cifre + massimo 2 decimali), uniformati peso/font tra placeholder `0.00` e cifre digitate e impostato colore neutro coerente per entrate e uscite durante la digitazione.
- **Risolta la traduzione delle categorie al cambio lingua**: sostituita la lettura statica del nome italiano con `FinanceCategory.localizedName(l10n)`.
- **Uniformata la coerenza dei modali in Impostazioni**: convertiti *Giorno dello stipendio* (da dialog con slider a puntini a bottom sheet con griglia `1–31`) e *Modifica profilo* (etichette esterne pulite e riga data coerente).
- **Calibrata la proporzione dell'icona Android/iOS**: ridimensionata la scala dei quadranti adattivi a `0.54` e corretti i bordi del gradiente ceramico nei PNG generati per ottenere margini equilibrati su tutti i launcher.
- **Rimossi i temi colore secondari non necessari** e consolidate le funzioni di test esclusivamente dietro al toggle **Modalità Debug**.

---

## Verifica Qualità

- `flutter gen-l10n`: generati i file di localizzazione `it`, `en`, `es` senza errori.
- `flutter analyze`: `0` errori e `0` warning.
- `flutter test`: suite unit e widget test superata (`PaydayCycle`, traduzione categorie predefinite, validazione obbligatoria wizard a 8 step, portafoglio vuoto post-wizard, grafico a colonne, 3 tab Budget, gating Modalità Debug e cambio lingua live).
- Verifica su emulatore Android (`API 36`): build APK debug e installazione testate con successo.
