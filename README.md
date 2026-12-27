<p align="center">
  <img src="mobile/assets/icon/diamond_aevum_icon.svg" width="112" height="112" alt="Diamond-Aevum App Icon" />
</p>

<h1 align="center">Diamond-Aevum</h1>

<p align="center">
  <strong>Current version: <code>0.2.1</code> (build <code>11</code>)</strong><br />
  Open-source personal productivity, payday-cycle finance, receipt scanning, and native calendar application for <strong>Android</strong> and <strong>iOS</strong>, built with Flutter &amp; Dart.
</p>

---

## Overview

**Diamond-Aevum** is a clean, lightweight, privacy-first personal management application designed to track personal finances around your real payday cycle, scan receipts offline or with your own AI API key, and stay synced with your device's native calendars directly on your phone.

The codebase is open-source under the **Apache License 2.0** — anyone is free to fork, modify, and adapt it to their own workflow.

---

## Repository Structure

Development is cleanly separated into two independent workspaces (**mobile** and **desktop**) with centralized versioning in `version.json`:

```text
Diamond-Aevum/
├── mobile/                       # Cross-platform Android & iOS app (Flutter & Dart) — v0.2.1+11
│   ├── android/                  # Android project, adaptive icon, ML Kit OCR, CalendarContract, Biometric/Shake/SAF bridges
│   ├── ios/                      # iOS project, Liquid Glass UITabBar, Apple Vision OCR, EventKit, LocalAuth/PHPicker bridges
│   ├── assets/
│   │   ├── fonts/                # Bundled Inter font family (Regular, Medium, SemiBold, Bold)
│   │   └── icon/                 # Master SVG icon (diamond_aevum_icon.svg)
│   ├── hiden_icons/              # Archived prototype launcher icons
│   ├── lib/
│   │   ├── main.dart             # Entrypoint, edge-to-edge UI, and local store bootstrap
│   │   ├── app/                  # Root application widget, RouteObserver, animated root switcher & cached themes
│   │   ├── core/
│   │   │   ├── icons/            # Centralized UI and category icon registry
│   │   │   ├── models/           # Finance models & 46 procedural avatar presets (mesh + palettes)
│   │   │   ├── services/         # Native OCR, Gemini BYOK receipt scanner, EventKit/CalendarContract sync, CSV/XLSX & updater
│   │   │   ├── state/            # AppSettingsController and FinanceController (SharedPreferences)
│   │   │   ├── theme/            # 9 Light & 9 Dark static cached palettes + Inter typography
│   │   │   ├── utils/            # PaydayCycle engine & Euro amount input formatter
│   │   │   └── widgets/          # UI primitives, official AI brand icons, UserAvatar, top toast & adaptive pickers
│   │   ├── features/
│   │   │   ├── onboarding/       # 10-step setup wizard with auto-scrolling AI carousel & final passcode step
│   │   │   ├── notifications/    # Choreographed animated startup notifications screen with 'Don't ask again'
│   │   │   ├── security/         # Full-screen 4/6-digit PIN lock screen, passcode setup & biometric unlock
│   │   │   ├── profile/          # 46 SVG-derived avatar presets + 1:1 square gallery/camera photo cropper
│   │   │   ├── shell/            # RouteAware shell, floating pill bar (Android), native UITabBar (iOS) & scan banner
│   │   │   ├── home/             # Central hub: availability, payday countdown, previous-cycle delta & synced agenda
│   │   │   ├── finance/          # Column chart, filters, 2-step transaction CRUD (+/-) & OCR/AI receipt scanning
│   │   │   ├── budget/           # Donut/pie charts + dedicated Budget limits screen (cycle & month)
│   │   │   ├── calendar/         # Monthly grid with payday marker, native two-way calendar sync & day transactions
│   │   │   └── settings/         # Profile, Finance, Data Sync, Language, Themes, Permissions, Security, Advanced & Info
│   │   └── l10n/                 # .arb localization bundles (it, en, es) and generated bindings
│   ├── test/                     # Unit and end-to-end widget tests
│   ├── l10n.yaml                 # Flutter gen-l10n configuration
│   └── pubspec.yaml              # Dependencies, bundled fonts, and version (0.2.1+11)
├── desktop/                      # Reserved workspace for the future Desktop client
├── version.json                  # Project-wide version, build metadata & multilingual changelog
├── LICENSE                       # Apache License 2.0
└── README.md
```

---

## Key Features (`v0.2.1`, build `11`)

### 1. Real Payday Cycle Engine (`PaydayCycle`)
Instead of forcing finances into rigid calendar months (`1st → 30th/31st`), Diamond-Aevum anchors every financial period to your **actual payday (`1–31`)**. If your salary arrives on the 15th, each cycle runs cleanly from the **15th to the 14th of the following month** (automatically handling shorter months such as February).

### 2. Dual Receipt Scanning — Offline Native OCR & BYOK AI (under `Advanced`)
- **On-Device Offline OCR *(optional, disabled by default)***: Uses **Android ML Kit Text Recognition** on Android and **Apple Vision (`VNRecognizeTextRequest`)** on iOS — 100% offline, zero API key, zero data leaving the phone. Includes a dedicated **Enhance image readability** pipeline (EXIF rotation, anti-OOM resize without cropping, contrast/sharpening boost for thermal receipts) enabled automatically on first activation, plus visual bounding-box row reconstruction to match left labels (`TOTALE COMPLESSIVO`) with right amounts accurately.
- **AI Receipt Scanning (BYOK — Google Gemini)**: Direct device-to-Google HTTPS calls with your own API key (zero intermediary servers), mandatory privacy & free-tier terms consent screen, full-screen setup wizard, strict structured JSON extraction (`temperature: 0.0`), multi-model fallback, and local completion notifications.
- When both OCR and Gemini AI are enabled, you can pick your default engine under **Settings → Advanced** or switch directly inside the **Scan receipt** sheet in **Finance**.

### 3. Native Two-Way Device Calendar Sync
Powered directly by **Apple EventKit** on iOS and **Android CalendarContract** on Android (zero extra sign-ins or third-party cloud tokens):
- Automatically integrates all calendars configured on your phone (**iCloud, Google Calendar, Outlook, Exchange, CalDAV/Nextcloud**), working offline as well.
- Choose which device calendars to display in **Calendar** and **Home** (preserving native calendar colors), enable **Two-way sync**, and select which writable device calendar receives new events created inside Diamond-Aevum.
- Edit and delete synced writable events directly from Diamond-Aevum.

### 4. 10-Step Setup Wizard & Animated Startup Notifications
Each step focuses on a single topic with strict validation:
1. **Identity & Avatar**: First name, last name, and optional profile photo (46 presets, gallery crop, or camera capture)
2. **Gender**
3. **Date of birth**: Native iOS wheel picker / Android Material date picker
4. **Email**: Validated email address with native autofill
5. **Income**: Source, currency (`€`, `$`, `£`, `CHF`), and haptic slider
6. **Payday**: `1–31` grid with live cycle preview
7. **Top spending**: Multi-select expense categories
8. **AI Receipt Scanning *(optional)***: Auto-scrolling carousel (every 3 seconds) with official Gemini, ChatGPT, and Claude brand icons + full-screen **Configure** screen
9. **Appearance**: Brightness mode (`Auto / Light / Dark`)
10. **Passcode & Biometrics *(optional, final step)***: 4 or 6-digit PIN, lock timeout, and Face ID / Touch ID / Fingerprint

After setup completes, an **animated Notifications screen** smoothly transitions in and reappears on launch while notifications remain off, offering **Enable notifications**, **Not now** (current session), and **Don't ask again**.

### 5. Navigation, Themes, Security & Data Portability
- **Five-Tab Navigation Centered on `Home`**: Native UIKit `UITabBar` (iOS 26 Liquid Glass & SF Symbols) on iOS; floating pill bar on Android.
- **Collapsible Animated Theme Selector**: Clean `Auto | Light | Dark` slider by default; tap **Show more** for a lightweight transition revealing all 9 Light and 9 Dark cached palettes, and **Show less** to restore the compact slider.
- **Security & Privacy**: Full-screen 4/6-digit PIN lock, automatic Face ID / Touch ID / Fingerprint prompt, configurable lock timeout, privacy shield, and Shake-to-Hide monetary amounts.
- **CSV & Excel (`.xlsx`) Export / Import**: Pure-Dart exporter and duplicate-safe importer for 30/60/365 days, all time, or custom ranges.
- **Multi-Language Support (`.arb`)**: Full localization in **Italian (`it`)**, **English (`en`)**, and **Spanish (`es`)**, including all 17 built-in financial categories.

---

## Development Prerequisites

| Tool | Recommended Version | Purpose |
| :--- | :--- | :--- |
| **Flutter SDK** | `stable` (`3.50+`) | Cross-platform Android & iOS UI framework |
| **Dart SDK** | `3.14+` *(bundled with Flutter)* | Language & CLI tooling |
| **Java JDK** | `21` (Temurin / OpenJDK) | Android Gradle builds |
| **Android SDK & NDK** | API `35/36`, NDK `28.2+` | Android APK builds & emulator |
| **Xcode** *(macOS only)* | Latest stable | Local iOS signing & builds |

---

## Local Setup & Commands (`mobile/`)

```powershell
# 1. Enter the mobile workspace
cd mobile

# 2. Fetch dependencies and generate localization files (.arb)
flutter pub get
flutter gen-l10n

# 3. Run static analysis and test suite
flutter analyze
flutter test

# 4. Run on a connected device or emulator
flutter run
```

### Build Android Release Locally
```powershell
cd mobile
# Standalone APK (default — includes in-app update downloader & installer)
flutter build apk --release --dart-define=ANDROID_DISTRIBUTION=standalone

# Google Play Store App Bundle (hides standalone updater, uses store prompt)
flutter build appbundle --release --dart-define=ANDROID_DISTRIBUTION=playstore
```
The output APK is written to `mobile/build/app/outputs/flutter-apk/app-release.apk`.

---

## Author & License

Created by **Shining126 - Luis Stefano Pislaru**.

Licensed under the **Apache License 2.0** — see [LICENSE](./LICENSE) for full details.
