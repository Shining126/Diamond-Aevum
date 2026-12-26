# Diamond-Aevum — Note di Rilascio `v0.0.3` (build `5`)

**Data:** 2026-12-26  
**Componente:** Mobile (`Android` & `iOS`, Flutter & Dart)  
**Versione:** `0.0.3+5`  

---

## Riepilogo del Rilascio

Release dedicata alla risoluzione dei bug grafici emersi su **iOS 26** (calendario e visibilità della tab bar Liquid Glass nei modali), all'introduzione della schermata dedicata di richiesta **Notifiche** con prompt nativo di sistema su iOS e Android, e all'aggiunta delle nuove sezioni **Sincronizzazione Calendario** (anteprima UI) e **Aggiornamenti** (solo Android).

---

## Bug Fix (iOS)

- **Risolta l'espansione permanente della card Calendario**: sostituita la `GridView.builder` (che ereditava il `MediaQuery.padding` inferiore dello `Scaffold` all'apertura/chiusura della tastiera e dei modali) con una griglia statica a righe da 7 giorni a dimensione fissa in `CalendarTab`, e convertito il form *Nuovo evento* in un bottom sheet coerente col resto dell'app. Aggiunto inoltre `padding: EdgeInsets.zero` alle griglie `1–31` del giorno dello stipendio.
- **Risolta la sovrapposizione della barra Liquid Glass iOS nei modali e nelle altre schermate**: introdotto un `RouteObserver` globale (`appRouteObserver`) collegato a `MainShell` (`RouteAware`) e al bridge nativo `NativeIosTabBar` in `AppDelegate.swift`. Ogni volta che viene aperto un bottom sheet, un picker data, un dialog, una schermata secondaria o la tastiera, la `UITabBar` nativa viene nascosta istantaneamente (`isHidden = true`) e ripristinata alla chiusura.

---

## Nuove Funzionalità & Modifiche UI

### Richiesta Notifiche con Schermata Dedicata + Prompt Nativo OS (Android & iOS)
- Introdotta `NotificationPermissionScreen`: schermata editoriale pre-permesso che illustra i vantaggi delle notifiche (giorno dello stipendio, impegni in calendario, riepilogo ciclo) e, alla conferma dell'utente (*Attiva notifiche*), richiama direttamente il **prompt nativo di sistema**:
  - **iOS**: `UNUserNotificationCenter.requestAuthorization` tramite `MethodChannel` nativo in `AppDelegate.swift`.
  - **Android**: permesso runtime `POST_NOTIFICATIONS` (`AndroidManifest.xml` + `MainActivity.kt` su Android 13+).
- Lo stato reale delle notifiche è sempre visibile e richiamabile anche da **Impostazioni → Notifiche**.

### Schermata Home Rinnovata
- Rinominata la hero card da *Saldo del ciclo* a **Disponibilità** (*Available* in inglese).
- Mantenuto esclusivamente il riquadro **Prossimo stipendio** (rimossi il riquadro *Movimenti del ciclo* e gli indici `01`/`02`).
- Introdotto il riquadro **Rispetto al mese scorso**, mostrato **solo ed esclusivamente quando esistono movimenti registrati nel ciclo precedente**, con differenza positiva o negativa.
- Rimossi dalla Home i tre pulsanti rapidi (*Spesa*, *Entrata*, *Evento*) per un layout più pulito ed essenziale.

### Riorganizzazione delle Impostazioni
- **Finanze** *(in italiano, al posto di "Ciclo e Finanze")*: giorno dello stipendio, entrata mensile stimata, valuta e categorie.
- **Calendario → Sincronizzazione account (Android & iOS, anteprima grafica)**: predisposizione per *Apple Calendar (iCloud)*, *Google Calendar*, *Microsoft Outlook*, *CalDAV* e sincronizzazione bidirezionale.
- **Autorizzazioni**: nuova sezione dedicata con **Notifiche** (funzionante con prompt nativo OS), più **Fotocamera** e **Galleria** (anteprima estetica).
- **Avanzate**: nuova sezione che raccoglie **Aggiornamenti app** *(visibile solo su Android)* e **Modalità Debug**.
- **Info**: nuova sezione dedicata con nome app, versione, **Autore (`Shining126`)** e **Licenza (`Apache 2.0`)**.

---

## Verifica Qualità

- `flutter gen-l10n`: rigenerati i pacchetti `.arb` (`it`, `en`, `es`) con tutte le nuove stringhe senza errori.
- `flutter analyze`: `0` errori e `0` warning.
- `flutter test`: `3/3` test unit e widget superati (inclusi flusso schermata pre-permesso Notifiche, sezione *Sincronizzazione account* e voce *Aggiornamenti app* su Android).
- Verifica compilazione Android APK (`MainActivity.kt` + `POST_NOTIFICATIONS`) completata con successo.
