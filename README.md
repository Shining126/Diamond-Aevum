<div align="center">
  <img src="mobile/assets/icon/diamond_aevum_icon.svg" width="116" height="116" alt="Diamond-Aevum App Emblem" />

  <h1>Diamond-Aevum</h1>

  <p>
    <strong>Privacy-first personal finance, real payday-cycle budgeting, receipt scanning, and native calendar sync for Android &amp; iOS.</strong>
  </p>

  <p>
    <img src="https://img.shields.io/badge/version-0.6.0%2B23-F59E0B?style=flat-square" alt="Version 0.6.0+23" />
    <img src="https://img.shields.io/badge/Flutter-3.50%2B-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter 3.50+" />
    <img src="https://img.shields.io/badge/Dart-3.14%2B-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart 3.14+" />
    <img src="https://img.shields.io/badge/platform-Android%20%7C%20iOS-141414?style=flat-square" alt="Android & iOS" />
    <a href="./LICENSE"><img src="https://img.shields.io/badge/license-Apache%202.0-15803D?style=flat-square" alt="Apache License 2.0" /></a>
  </p>
</div>

---

## Table of Contents

- [Overview](#overview)
- [Core Principles](#core-principles)
- [Feature Highlights](#feature-highlights)
- [Security & Privacy Architecture](#security--privacy-architecture)
- [System Architecture & Native Bridges](#system-architecture--native-bridges)
- [Repository Layout](#repository-layout)
- [Getting Started](#getting-started)
- [Building Release Artifacts](#building-release-artifacts)
- [Localization](#localization)
- [Author & License](#author--license)

---

## Overview

**Diamond-Aevum** is an open-source, local-first personal management and financial tracking application engineered with **Flutter & Dart** and deep native **Kotlin** (Android) and **Swift** (iOS) integrations.

Rather than forcing personal cash flow into artificial `1st → 30th/31st` calendar boundaries or requiring cloud accounts, Diamond-Aevum aligns every financial view with your **actual payday**, keeps your **data on your device**, integrates directly with your device's native calendars, and offers optional receipt extraction either locally on-device or through your own AI API key.

---

## Core Principles

| Principle | How Diamond-Aevum Implements It |
| :--- | :--- |
| **Local-First Ownership** | All transactions, budgets, categories, and preferences live locally on your device. No accounts, no advertising, a daily count of active users only if you agree, and full CSV / `.xlsx` portability at any time. |
| **Real Payday Alignment** | Financial periods anchor to your real payday (`1–31`), accurately reflecting net availability and spending pace across custom cycles (e.g. `15th → 14th`) including shorter months. |
| **Zero Intermediary Servers** | On-device OCR processes photos without uploading them. Optional AI receipt extraction connects directly from your phone to the official provider endpoint using your own API key (BYOK). |
| **Native Platform Craft** | Uses UIKit `UITabBar` (iOS 26 Liquid Glass & SF Symbols), `CupertinoDatePicker` wheels, `EventKit`, and `Keychain` on iOS; floating 120fps capsule navigation, `BiometricPrompt`, `CalendarContract`, `Keystore`, and `SAF` on Android. |

---

## Feature Highlights

### 1. Real Payday-Cycle Engine (`PaydayCycle`)
- Anchors income, expenses, savings rate, and countdown metrics to any payday from **day `1` to `31`**, automatically clamping across 28/29/30-day months.
- **Central Home Hub**: Displays active cycle availability, days remaining until the next payday, previous-cycle balance delta *(shown only when prior cycle records exist)*, today's unified agenda, and recent transactions.
- **Recurring Payments**: rent, subscriptions, and regular income repeat weekly, monthly, every 2 or 3 months, or yearly, and become transactions on their day; Home shows what is still due before payday.
- **Home Screen Widgets** (Android & iOS): small, wide with income and expenses, and one with an **Add** button, in the colors of the theme chosen in the app. Their content is prepared 60 days ahead, so it stays right while the app is closed. With a passcode, amounts are hidden by default.
- **Finance & Analytics**:
  - **Finance Tab**: Four selectable views — paired **column chart** (Income vs. Expenses), **balance trend**, **spending by day**, and **compact**, instant type filters, and a streamlined **2-step transaction creator** (Category → Amount, Receipt Scan, Note & Date) with live European thousands/decimal formatting (`1.250,50`).
  - **Chart & Budget Tab**: Three interactive **donut-chart modes** (*Both*, *Expenses*, *Income*) with on-slice percentage labels, category manager CRUD (24 localized defaults + custom categories), and a dedicated **Budget Limits** screen supporting both **Payday Cycle** and **Calendar Month** tracking.

### 2. Dual Receipt Scanning — On-Device OCR & BYOK AI
Configured under **Settings → Advanced** (and available directly inside the **Finance** transaction creator):
- **On-Device OCR *(optional, disabled by default)***:
  - Powered by **Google ML Kit Text Recognition** on Android and **Apple Vision (`VNRecognizeTextRequest`)** on iOS — photos and recognized text are processed on the device, with no API key. On Android, ML Kit sends Google technical usage and performance metrics, never photos or text.
  - Includes an **Enhance image readability** pipeline (enabled automatically on first activation) performing physical EXIF rotation, proportional anti-OOM scaling without cropping, grayscale conversion, calibrated contrast boost, and luminance sharpening for faded thermal receipts.
  - Uses normalized spatial bounding-box coordinates to reconstruct horizontal visual lines and pair left-hand total labels with right-hand monetary amounts.
- **AI Receipt Scanning *(BYOK — Google Gemini, Anthropic Claude or OpenAI ChatGPT)***:
  - Full-screen two-step setup wizard with an explicit privacy, data-use & 18+ notice, direct link to the provider's console, a live check of the key, and per-provider enable/disable controls.
  - Sends preprocessed JPEG bytes directly to the provider over HTTPS and asks for JSON that follows a strict schema, with background completion notifications via `ReceiptScanCoordinator`.
- **Your Own Model *(optional)***:
  - Reads receipts with a vision model running on your computer, server, or device through the OpenAI-compatible API of **Ollama**, **LM Studio**, **llama.cpp**, and similar programs. It needs an address and a model; the API key is optional.
  - Plain `http` is accepted only on the local network or a private VPN; anywhere else the app requires `https`.

### 3. Native Two-Way Device Calendar Sync
- Integrates directly with **Apple EventKit** (iOS) and **Android CalendarContract** (Android) — supporting **iCloud, Google Calendar, Outlook, Exchange, Samsung, and CalDAV** accounts already configured on the phone without extra OAuth tokens.
- Pick which calendars appear in **Calendar** and **Home** (preserving native calendar colors), toggle **Two-way sync**, choose a default writable target calendar, and create, edit, or delete writable events straight from Diamond-Aevum.

### 4. Editorial Design System, Search & Onboarding
- **9-Step Linear Setup Wizard**: Guides first-time setup one topic per screen (Identity & Avatar, Gender, Birth Date, Income & Haptic Slider, Payday `1–31` Grid, Top Spending, Auto-Scrolling AI Carousel, Appearance, and Optional Passcode & Biometrics), followed by a choreographed **Notifications** primer with *Enable*, *Not now*, and *Don't ask again*.
- **18 Static-Cached Palettes**: 9 Light themes (*Classic White* + 8 curated palettes) and 9 Dark themes (*Classic Dark* + 8 curated palettes) pre-built in memory for zero-lag switching, presented inside a collapsible `Auto | Light | Dark` Appearance card (*Show more / Show less*), paired with bundled **Inter** typography.
- **Live Highlighter Settings Search**: Floating capsule search bar in Settings that filters sections in real time and highlights matching terms across headers, titles, descriptions, and theme names.
- **46 GPU-Rendered Avatar Presets & 1:1 Cropper**: Choose from 11 radial mesh styles and 35 theme palettes overlaid with user initials, or capture/pick a real photo with an interactive 1:1 square cropper.

### 5. Zero-Dependency CSV & Excel (`.xlsx`) Portability
- **Export** to **CSV (UTF-8 with BOM)** or **Excel (`.xlsx`)** across *Last 30 days*, *Last 60 days*, *Last 365 days*, *All time*, or *Custom date ranges*.
- **Import** registers from other finance apps, banks, and hand-made sheets: CSV / TSV, `.xlsx`, `.ods`, HTML tables, and ZIP archives. Columns, dates, amounts, and currencies are recognized automatically and can be corrected before anything is saved; duplicates and transfers between your own accounts are left out. Files are read in the background with a progress bar.

---

## Security & Privacy Architecture

Diamond-Aevum applies defense-in-depth protections across both the Dart layer and native mobile platforms:

- **Hardware-Backed Secret Storage**: Sensitive secrets (such as BYOK API keys and salted passcode digests) are encrypted at rest via **Android Keystore (`AES-256-GCM`)** on Android and stored in the **iOS Keychain (`AfterFirstUnlockThisDeviceOnly`)** on iOS, with automatic migration from legacy preferences.
- **App Lock, Biometrics & Cooldown**: Full-screen 4-digit or 6-digit passcode lock with multi-round per-install random salt derivation, constant-time verification, automatic **Face ID / Touch ID / Android BiometricPrompt** unlock, configurable lock timeouts (`Immediate` up to `30 min`), and a 30-second cooldown after repeated failed attempts.
- **Visual & Physical Privacy**: OS app-switcher privacy shield (`FLAG_SECURE` on Android, `UIVisualEffectView` blur shield on iOS when immediate lock is active) plus **Shake-to-Hide** accelerometer gesture to mask all monetary figures (`••••`) with haptic confirmation.
- **Backup & File Surface Isolation**: Android cloud/ADB auto-backup is disabled (`android:allowBackup="false"`), `FileProvider` paths are scoped exclusively to `cache/camera_photos/` and `cache/updates/`, external links enforce `https://`, and standalone APK updates enforce HTTPS + official GitHub release host validation.
- **Safe File Parsing & Redacted Diagnostics**: Spreadsheet exports neutralize leading formula characters (`=`, `+`, `-`, `@`) while preserving round-trip imports; `.xlsx` archive decompression enforces entry-count, path, and byte caps; and the local circular diagnostic logger (`diamond_aevum.log`, accessible only in hidden Debug Mode) automatically redacts API token patterns.
- **Data Deletion**: **Settings → Danger zone → Delete all data** erases every local record, secret, photo, and log after two confirmations and passcode verification (when set).

The app connects to the Internet only for GitHub update checks, the feedback you send, the count of active users if you agree to it, optional receipt scanning with Gemini, Claude, ChatGPT, or your own model, and ML Kit technical metrics on Android. See the [Privacy Policy & Legal Notes](./PRIVACY_POLICY.md).

---

## System Architecture & Native Bridges

Diamond-Aevum avoids heavy third-party native wrapper bloat by communicating directly with first-party OS APIs through dedicated Flutter `MethodChannel` and `PlatformView` bridges:

| Channel / View ID | Android Implementation (`MainActivity.kt`) | iOS Implementation (`AppDelegate.swift`) |
| :--- | :--- | :--- |
| `diamond_aevum/security` | `BiometricPrompt`, `SensorManager` accelerometer, `FLAG_SECURE`, Android Keystore `AES/GCM/NoPadding` | `LocalAuthentication` (`LAContext`), `UIWindow.motionEnded`, blur shield, iOS `Keychain` (`SecItem`) |
| `diamond_aevum/files` | `SAF` (`ACTION_CREATE_DOCUMENT` / `OPEN_DOCUMENT`), `FileProvider` camera & APK installer, `ML Kit` OCR | `UIActivityViewController`, `UIDocumentPicker`, `PHPicker`, `UIImagePickerController`, `Apple Vision` OCR |
| `diamond_aevum/calendar` | `CalendarContract` (`Calendars`, `Instances`, `Events` CRUD) | `EventKit` (`EKEventStore`, `EKEvent` full-access CRUD) |
| `diamond_aevum/notifications` | `POST_NOTIFICATIONS` (API 33+), `NotificationCompat` & payday alerts via `AlarmManager` | `UNUserNotificationCenter` authorization, banners & scheduled payday alerts |
| `diamond_aevum/permissions` | Runtime `CAMERA` / `READ_MEDIA_IMAGES` & system settings intents | `AVCaptureDevice`, `PHPhotoLibrary` & `openNotificationSettingsURLString` |
| `diamond_aevum/widget` | `AppWidgetProvider` with `RemoteViews` | `WidgetKit` extension, reached through a shared Keychain group |
| `diamond_aevum/alerts` | *(Uses Flutter dialogs and sheets)* | `UIAlertController`, in Liquid Glass on iOS 26 |
| `diamond_aevum/ios_tab_bar` | *(Uses Flutter 120fps `FloatingPillNavBar`)* | Native UIKit `UITabBar` via `UiKitView` with symmetrical label balancing |

---

## Repository Layout

```text
Diamond-Aevum/
├── mobile/                          # Cross-platform Android & iOS Flutter workspace
│   ├── android/                     # Kotlin host, Keystore/Biometric/SAF/Calendar/ML Kit bridges & R8 rules
│   ├── ios/                         # Swift host, Keychain/LocalAuth/EventKit/Vision & Liquid Glass UITabBar
│   ├── asset/                       # App icon as SVG and PNG, ready to be shared
│   ├── assets/
│   │   ├── fonts/                   # Bundled Inter font weights (400, 500, 600, 700)
│   │   └── icon/                    # Master vector emblem (diamond_aevum_icon.svg)
│   ├── hiden_icons/                 # Archived prototype launcher icons
│   ├── lib/
│   │   ├── main.dart                # Application bootstrap, error hooks & state preloading
│   │   ├── app/                     # Root MaterialApp, RouteObserver, lifecycle lock & animated switcher
│   │   ├── core/
│   │   │   ├── config/              # App version & compile-time Android distribution channel
│   │   │   ├── icons/               # Centralized PixiiUI & category icon registry
│   │   │   ├── models/              # Immutable finance models & 46 compiled SVG avatar presets
│   │   │   ├── services/            # Native bridges, OCR parser, Gemini, Claude, ChatGPT & local model clients, import/export & updater
│   │   │   ├── state/               # AppSettingsController & FinanceController
│   │   │   ├── theme/               # 18 static-cached editorial themes & semantic colors
│   │   │   ├── utils/               # PaydayCycle engine & live European amount formatter
│   │   │   └── widgets/             # Shared surfaces, highlighter text, AI brand marks & adaptive pickers
│   │   ├── features/
│   │   │   ├── onboarding/          # 10-step setup wizard & auto-scrolling AI carousel
│   │   │   ├── notifications/       # Choreographed startup notification permission screen
│   │   │   ├── security/            # Full-screen PIN lock, verification, setup & cooldown timer
│   │   │   ├── profile/             # Avatar preset grid & interactive 1:1 square photo cropper
│   │   │   ├── shell/               # RouteAware 5-tab shell, Android pill bar & iOS native UITabBar
│   │   │   ├── home/                # Central availability, payday countdown & daily agenda hub
│   │   │   ├── finance/             # Paired column chart, transaction list & 2-step transaction editor
│   │   │   ├── budget/              # 3-mode donut chart, category manager & Budget Limits screen
│   │   │   ├── calendar/            # Monthly calendar grid, payday markers & two-way native event CRUD
│   │   │   └── settings/            # Live-searchable Settings, one file per section, & hidden Debug Mode tools
│   │   └── l10n/                    # Localization bundles (.arb) for 13 languages
│   ├── test/                        # Unit & end-to-end widget test suite
│   └── pubspec.yaml                 # Package manifest (v0.6.0+23)
├── desktop/                         # Reserved workspace for the upcoming desktop client
├── version.json                     # Release metadata, build number & multilingual changelog
├── LICENSE                          # Apache License 2.0
└── README.md
```

---

## Getting Started

### Prerequisites

| Requirement | Recommended Version | Notes |
| :--- | :--- | :--- |
| **Flutter SDK** | `stable` (`3.50+`) | Includes Dart SDK `3.14+` |
| **Java JDK** | `21` (Temurin / OpenJDK) | Required for Android Gradle builds |
| **Android SDK & NDK** | API `35+`, NDK `28.2+` | Required for Android builds & emulator |
| **Xcode** *(macOS only)* | Latest stable | Required only for local iOS compilation & signing |

### Local Setup & Verification

```bash
# 1. Navigate to the mobile workspace
cd mobile

# 2. Install Dart/Flutter packages and generate localization bindings
flutter pub get
flutter gen-l10n

# 3. Run static analysis and the automated test suite
flutter analyze
flutter test

# 4. Launch on a connected device or emulator
flutter run
```

> **Tip:** To access diagnostic logs, sample data seeding, or distribution channel simulation on a running build, open **Settings → Info** and **long-press the Diamond-Aevum app icon** to toggle hidden **Debug Mode**.
>
> To skip the setup while developing, run with `--dart-define=GUEST_USER=true` and long-press the icon on the welcome page: it enters with a guest user. Release builds ignore the flag.

---

## Building Release Artifacts

### Android Standalone APK *(with built-in GitHub release updater)*
```bash
cd mobile
flutter build apk --release --dart-define=ANDROID_DISTRIBUTION=standalone
```
Output binary: `mobile/build/app/outputs/flutter-apk/app-release.apk`

### Android Google Play Store App Bundle *(store-compliant update prompt)*
```bash
cd mobile
flutter build appbundle --release --dart-define=ANDROID_DISTRIBUTION=playstore
```
Output bundle: `mobile/build/app/outputs/bundle/release/app-release.aab`

### iOS Release Build *(macOS with Xcode)*
```bash
cd mobile
flutter build ios --release --no-codesign
```

---

## Localization

All user-facing strings — including the 24 default income and expense categories — are managed via standard Flutter `.arb` resource bundles under `mobile/lib/l10n/`:

**English, Italian, Spanish, French, German, Portuguese, Dutch, Romanian, Polish, Russian, Ukrainian, Turkish, and Greek** (`app_en.arb`, `app_it.arb`, …). `app_it.arb` is the template. The language is chosen from a searchable list in the setup wizard and in Settings.

After editing any `.arb` file, regenerate type-safe Dart bindings with `flutter gen-l10n`.

---

## Author & License

Designed and developed by **Shining126 - Luis Stefano Pislaru**.

Released under the **Apache License 2.0** — see [LICENSE](./LICENSE) for full license terms.

The bundled **Inter** font is licensed under the [SIL Open Font License 1.1](./mobile/assets/fonts/OFL.txt). All third-party licenses are listed in the app under **Settings → Info → Open-source licenses**.
