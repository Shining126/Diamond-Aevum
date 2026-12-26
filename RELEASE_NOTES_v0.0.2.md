# Diamond-Aevum — Note di Rilascio `v0.0.2` (build `4`)

**Data:** 2026-12-26  
**Componente:** Mobile (`Android` & `iOS`, Flutter & Dart)  
**Versione:** `0.0.2+4`  

---

## Riepilogo del Rilascio

Aggiornamento incentrato sull'integrazione nativa per **iOS 26** (tab bar di sistema con Liquid Glass, selettore data e slider nativi) e sul perfezionamento di usabilità e chiarezza della schermata **Home**, del **Wizard** e delle **Impostazioni**.

---

## Novità Principali

### Integrazione Nativa iOS 26 (solo iOS)
- **Tab Bar nativa UIKit (`UITabBar`) con Liquid Glass**: implementato un `FlutterPlatformView` nativo in `mobile/ios/Runner/AppDelegate.swift` (`NativeIosTabBar`) con **SF Symbols** di sistema (`chart.bar`, `chart.pie`, `house`, `calendar`, `gearshape`), sincronizzazione istantanea con Chiaro/Scuro e lingua dell'app, e passthrough dei tocchi fuori dalla capsula. Su **Android** resta attiva la barra flottante a pillola.
- **Selettore data nativo iOS (`CupertinoDatePicker`)**: introdotto `showAdaptiveDatePicker` — su iOS apre la ruota scorrevole nativa di sistema con barra *Annulla / Fatto* nel Wizard (data di nascita), in Modifica profilo e nell'editor movimenti; su Android mantiene il selettore standard Material.
- **Slider nativo adattivo (`Slider.adaptive`)**: su iOS utilizza lo slider nativo di sistema sia nel Wizard che nelle Impostazioni.

### Wizard & Impostazioni
- **Slider per l'entrata mensile stimata**: nello Step 5 del wizard la selezione dello stipendio stimato torna a essere uno **slider** pulito (`0` – `10.000`, step `50`), mantenendo il blocco finché il valore resta a `0`.
- **Modifica entrata mensile in Impostazioni**: aggiunta la riga dedicata *Entrata mensile stimata* nella sezione *Ciclo e Finanze* con slider adattivo.
- **Coerenza Modifica Profilo**: aggiunta l'etichetta *Data di nascita* sopra il campo data in *Modifica profilo*, allineandola allo stesso stile di *Nome*, *Cognome* ed *Email*.

### Schermata Home & Navigazione
- **Top bar Home essenziale**: rimossa la pillola superflua del periodo nella barra superiore; lasciati esclusivamente l'icona dell'app a sinistra e l'avatar profilo allineato al bordo destro.
- **Metriche Home più chiare**: rimossa la voce *Disponibilità al giorno* e sostituita con **Movimenti del ciclo** (`01`) accanto al conto alla rovescia **Prossimo stipendio** (`02`).
- **Rinomina sezione `Budget` → `Grafico`**: aggiornate etichette e titoli in tutte le lingue (`Grafico` in italiano, `Chart` in inglese, `Gráfico` in spagnolo).

---

## Verifica Qualità

- `flutter gen-l10n`: rigenerati senza errori i pacchetti `it`, `en`, `es`.
- `flutter analyze`: `0` errori e `0` warning.
- `flutter test`: `3/3` test unit e widget superati (inclusi validazione slider obbligatorio nello Step 5 e navigazione sezione *Grafico*).
- Test diretto su emulatore Android (`API 36`): build APK debug e verifica visuale completate con successo.
