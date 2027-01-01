<div align="center">
  <img src="mobile/assets/icon/diamond_aevum_icon.svg" width="116" height="116" alt="Diamond-Aevum App Emblem" />

  <h1>Diamond-Aevum</h1>

  <p>
    <strong>Local-first personal finance for Android &amp; iOS: payday-cycle budgets, receipt scanning, and native calendar sync.</strong>
  </p>

  <p>
    <img src="https://img.shields.io/badge/version-0.6.2%2B25-F59E0B?style=flat-square" alt="Version 0.6.2+25" />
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

**Diamond-Aevum** is an open-source, local-first personal management and finance app in **Flutter & Dart**, with native **Kotlin** (Android) and **Swift** (iOS) code.

Every financial view follows your **actual payday**, not the `1st → 30th/31st` calendar month. Your **data stays on your device**, with no cloud account. The app works with the phone's calendars and can read receipts on the device or through your own AI API key.

---

## Core Principles

| Principle | How Diamond-Aevum Implements It |
| :--- | :--- |
| **Local-First Ownership** | Transactions, budgets, categories, and preferences stay on your device. No accounts, no advertising; a daily count of active users only if you agree. Full CSV / `.xlsx` portability. |
| **Real Payday Alignment** | Periods start on your payday (`1–31`), e.g. `15th → 14th`, including in shorter months. Availability and spending pace follow that cycle. |
| **Zero Intermediary Servers** | On-device OCR uploads no photos. Optional AI extraction goes straight from your phone to the provider's official endpoint, with your own API key (BYOK). |
| **Native Platform APIs** | iOS: UIKit `UITabBar` (iOS 26 Liquid Glass & SF Symbols), `CupertinoDatePicker` wheels, `EventKit`, and `Keychain`. Android: floating 120fps capsule navigation, `BiometricPrompt`, `CalendarContract`, `Keystore`, and `SAF`. |

---

## Feature Highlights

### 1. Real Payday-Cycle Engine (`PaydayCycle`)
- Income, expenses, savings rate, and countdown follow any payday from **day `1` to `31`**, adjusted for 28/29/30-day months.
- **Home**: money available this cycle, days until payday, difference from the previous cycle's balance *(only when prior records exist)*, today's agenda, and recent transactions.
- **Recurring Payments**: rent, subscriptions, and regular income repeat weekly, monthly, every 2 or 3 months, or yearly, and become transactions on their day. Home shows what is still due before payday.
- **Home Screen Widgets** (Android & iOS): small, wide with income and expenses, and one with an **Add** button, in the app theme's colors. Content is prepared 60 days ahead, so it stays right while the app is closed. With a passcode, amounts are hidden by default.
- **Finance & Analytics**:
  - **Finance Tab**: four views (paired **column chart** of Income vs. Expenses, **balance trend**, **spending by day**, **compact**) and instant type filters. A new transaction takes **one step** (type, receipt scan, amount, category, note, and date), with live European formatting (`1.250,50`).
  - **Chart & Budget Tab**: three interactive **donut-chart modes** (*Both*, *Expenses*, *Income*) with percentages on the slices, category CRUD (24 localized defaults + custom), and **Budget Limits** by **Payday Cycle** or **Calendar Month**.

### 2. Dual Receipt Scanning — On-Device OCR & BYOK AI
Configured under **Settings → Advanced** and available in the **Finance** transaction creator:
- **On-Device OCR *(optional, disabled by default)***:
  - **Google ML Kit Text Recognition** on Android and **Apple Vision (`VNRecognizeTextRequest`)** on iOS process photos and text on the device, with no API key. On Android, ML Kit sends Google technical usage and performance metrics, never photos or text.
  - **Enhance image readability** (on automatically at first activation): physical EXIF rotation, proportional anti-OOM scaling without cropping, grayscale, calibrated contrast boost, and luminance sharpening for faded thermal receipts.
  - Normalized bounding-box coordinates rebuild the receipt's horizontal lines and pair total labels on the left with amounts on the right.
- **AI Receipt Scanning *(BYOK — Google Gemini, Anthropic Claude or OpenAI ChatGPT)***:
  - Full-screen two-step setup: privacy, data-use & 18+ notice, direct link to the provider's console, live key check, and an on/off control per provider.
  - Sends preprocessed JPEG bytes directly to the provider over HTTPS and asks for strict-schema JSON. `ReceiptScanCoordinator` notifies you when a background scan completes.
- **Your Own Model *(optional)***:
  - Uses a vision model on your computer, server, or device through the OpenAI-compatible API of **Ollama**, **LM Studio**, **llama.cpp**, and similar programs. It needs an address and a model; the API key is optional.
  - Plain `http` works only on the local network or a private VPN; elsewhere the app requires `https`.

### 3. Native Two-Way Device Calendar Sync
- Uses **Apple EventKit** (iOS) and **Android CalendarContract** (Android). **iCloud, Google Calendar, Outlook, Exchange, Samsung, and CalDAV** accounts already on the phone work without extra OAuth tokens.
- Choose the calendars shown in **Calendar** and **Home** (native colors kept), toggle **Two-way sync**, set a default writable calendar, and create, edit, or delete writable events.

### 4. Design, Search & Onboarding
- **10-Step Setup Wizard**: one topic per screen (Identity & Avatar, Gender, Birth Date, Income & Haptic Slider, Payday `1–31` Grid, Top Spending, Auto-Scrolling AI Carousel, Appearance, Active User Count, and Optional Passcode & Biometrics), followed by a **Notifications** screen with *Enable*, *Not now*, and *Don't ask again*.
- **18 Static-Cached Palettes**: 9 Light (*Classic White* + 8) and 9 Dark (*Classic Dark* + 8), pre-built in memory for lag-free switching, in a collapsible `Auto | Light | Dark` Appearance card (*Show more / Show less*). The **Inter** font is bundled.
- **Settings Search**: a floating bar filters sections as you type and highlights matches in headers, titles, descriptions, and theme names.
- **46 GPU-Rendered Avatar Presets & 1:1 Cropper**: 11 radial mesh styles and 35 theme palettes with your initials, or a photo, taken or picked, cropped to a 1:1 square.

### 5. Zero-Dependency CSV & Excel (`.xlsx`) Portability
- **Export** to **CSV (UTF-8 with BOM)** or **Excel (`.xlsx`)** across *Last 30 days*, *Last 60 days*, *Last 365 days*, *All time*, or *Custom date ranges*.
- **Import** registers from other finance apps, banks, and hand-made sheets: CSV / TSV, `.xlsx`, `.ods`, HTML tables, and ZIP archives. Columns, dates, amounts, and currencies are recognized automatically and can be corrected before anything is saved; duplicates and transfers between your own accounts are left out. Files are read in the background with a progress bar.

---

## Security & Privacy Architecture

These protections cover the Dart layer and both native platforms:

- **Hardware-Backed Secret Storage**: secrets such as BYOK API keys and salted passcode digests are encrypted at rest via **Android Keystore (`AES-256-GCM`)** or stored in the **iOS Keychain (`AfterFirstUnlockThisDeviceOnly`)**. Secrets in legacy preferences are migrated automatically.
- **App Lock, Biometrics & Cooldown**: full-screen 4-digit or 6-digit passcode, multi-round derivation with a random salt per install, constant-time verification, automatic **Face ID / Touch ID / Android BiometricPrompt** unlock, lock timeout from `Immediate` to `30 min`, and a 30-second cooldown after repeated failed attempts.
- **Visual & Physical Privacy**: app-switcher shield (`FLAG_SECURE` on Android, `UIVisualEffectView` blur on iOS when immediate lock is active) and **Shake-to-Hide**, an accelerometer gesture that masks all amounts (`••••`) with haptic confirmation.
- **Backup & File Surface Isolation**: Android cloud/ADB auto-backup is disabled (`android:allowBackup="false"`), `FileProvider` paths are scoped exclusively to `cache/camera_photos/` and `cache/updates/`, external links enforce `https://`, and standalone APK updates enforce HTTPS + official GitHub release host validation.
- **Safe File Parsing & Redacted Diagnostics**: Spreadsheet exports neutralize leading formula characters (`=`, `+`, `-`, `@`) while preserving round-trip imports; `.xlsx` archive decompression enforces entry-count, path, and byte caps; and the local circular diagnostic logger (`diamond_aevum.log`, accessible only in hidden Debug Mode) automatically redacts API token patterns.
- **Data Deletion**: **Settings → Danger zone → Delete all data** erases every local record, secret, photo, and log after two confirmations and passcode verification (when set).

The app connects to the Internet only for GitHub update checks, the feedback you send, the count of active users if you agree to it, optional receipt scanning with Gemini, Claude, ChatGPT, or your own model, and ML Kit technical metrics on Android. See the [Privacy Policy & Legal Notes](./PRIVACY_POLICY.md).

---

## System Architecture & Native Bridges

Diamond-Aevum calls first-party OS APIs through its own Flutter `MethodChannel` and `PlatformView` bridges, without heavy third-party native wrappers:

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
│   ├── primary/                     # App icon as SVG and PNG, and screenshots in demo/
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
│   │   │   ├── finance/             # Paired column chart, transaction list & one-step transaction editor
│   │   │   ├── budget/              # 3-mode donut chart, category manager & Budget Limits screen
│   │   │   ├── calendar/            # Monthly calendar grid, payday markers & two-way native event CRUD
│   │   │   └── settings/            # Live-searchable Settings, one file per section, & hidden Debug Mode tools
│   │   └── l10n/                    # Localization bundles (.arb) for 13 languages
│   ├── test/                        # Unit & end-to-end widget test suite
│   └── pubspec.yaml                 # Package manifest (v0.6.2+25)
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

All user-facing strings, including the 24 default income and expense categories, are in standard Flutter `.arb` files under `mobile/lib/l10n/`:

**English, Italian, Spanish, French, German, Portuguese, Dutch, Romanian, Polish, Russian, Ukrainian, Turkish, and Greek** (`app_en.arb`, `app_it.arb`, …). `app_it.arb` is the template. The language is chosen from a searchable list in the setup wizard and in Settings.

After editing an `.arb` file, regenerate the type-safe Dart bindings with `flutter gen-l10n`.

---

## Author & License

Designed and developed by **Shining126 - Luis Stefano Pislaru**.

Released under the **Apache License 2.0** — see [LICENSE](./LICENSE) for full license terms.

The bundled **Inter** font is licensed under the [SIL Open Font License 1.1](./mobile/assets/fonts/OFL.txt). All third-party licenses are listed in the app under **Settings → Info → Open-source licenses**.
