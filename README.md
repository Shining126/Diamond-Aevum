<p align="center">
  <img src="mobile/assets/icon/diamond_aevum_icon.svg" width="112" height="112" alt="Diamond-Aevum App Icon" />
</p>

<h1 align="center">Diamond-Aevum</h1>

<p align="center">
  <strong>Current version: <code>0.1.0</code> (build <code>7</code>)</strong><br />
  Open-source personal productivity, payday-cycle finance, and calendar application for <strong>Android</strong> and <strong>iOS</strong>, built with Flutter &amp; Dart.
</p>

---

## Overview

**Diamond-Aevum** is a clean, lightweight, offline-first personal management application designed to track personal finances around your real payday cycle, break down monthly budgets, and keep daily schedules organized directly on your device.

The codebase is open-source under the **Apache License 2.0** — anyone is free to fork, modify, and adapt it to their own workflow.

---

## Repository Structure

Development is cleanly separated into two independent workspaces (**mobile** and **desktop**) with centralized versioning in `version.json`:

```text
Diamond-Aevum/
├── mobile/                       # Cross-platform Android & iOS app (Flutter & Dart) — v0.1.0+7
│   ├── android/                  # Android project, adaptive icon, biometric/shake/SAF native bridges
│   ├── ios/                      # iOS project, Liquid Glass UITabBar, LocalAuth/PHPicker/Share bridges
│   ├── assets/
│   │   ├── fonts/                # Bundled Inter font family (Regular, Medium, SemiBold, Bold)
│   │   └── icon/                 # Master SVG icon (diamond_aevum_icon.svg)
│   ├── hiden_icons/              # Archived prototype launcher icons
│   ├── lib/
│   │   ├── main.dart             # Entrypoint, edge-to-edge UI, and local store bootstrap
│   │   ├── app/                  # Root application widget, RouteObserver, cached themes & i18n
│   │   ├── core/
│   │   │   ├── icons/            # Centralized UI and category icon registry
│   │   │   ├── models/           # Finance models & 46 procedural avatar presets (mesh + palettes)
│   │   │   ├── services/         # Native notifications, security, files & pure-Dart CSV/XLSX engine
│   │   │   ├── state/            # AppSettingsController and FinanceController (SharedPreferences)
│   │   │   ├── theme/            # 9 Light & 9 Dark static cached palettes + Inter typography
│   │   │   ├── utils/            # PaydayCycle engine (custom payday financial months)
│   │   │   └── widgets/          # UI primitives, UserAvatar, top toast & adaptive date picker
│   │   ├── features/
│   │   │   ├── onboarding/       # 9-step setup wizard (mandatory profile/payday + optional PIN)
│   │   │   ├── notifications/    # Pre-permission notifications screen triggering native OS prompts
│   │   │   ├── security/         # 4-digit PIN lock screen, passcode setup & biometric unlock
│   │   │   ├── profile/          # 46 SVG-derived avatar presets + 1:1 square gallery photo cropper
│   │   │   ├── shell/            # RouteAware shell, floating pill bar (Android) & native UITabBar (iOS)
│   │   │   ├── home/             # Central hub: availability, payday countdown, previous-cycle delta & agenda
│   │   │   ├── finance/          # Interactive column chart, filters, and transaction CRUD (+/-)
│   │   │   ├── budget/           # Chart views + dedicated Budget limits screen (cycle & month)
│   │   │   ├── calendar/         # Monthly grid with payday marker, day events & transactions
│   │   │   └── settings/         # Profile, Finance, PRO, Calendar, Language, Themes, Permissions, Security, Advanced & Info
│   │   └── l10n/                 # .arb localization bundles (it, en, es) and generated bindings
│   ├── test/                     # Unit and end-to-end widget tests
│   ├── l10n.yaml                 # Flutter gen-l10n configuration
│   └── pubspec.yaml              # Dependencies, bundled fonts, and version (0.1.0+7)
├── desktop/                      # Reserved workspace for the future Desktop client
├── version.json                  # Project-wide version and build metadata
├── LICENSE                       # Apache License 2.0
└── README.md
```

---

## Key Features (`v0.1.0`, build `7`)

### 1. Real Payday Cycle Engine (`PaydayCycle`)
Instead of forcing finances into rigid calendar months (`1st → 30th/31st`), Diamond-Aevum anchors every financial period to your **actual payday (`1–31`)**. For example, if your salary arrives on the 15th, each cycle runs cleanly from the **15th to the 14th of the following month** (automatically handling shorter months such as February), keeping balances, charts, and daily budgets accurate.

### 2. 9-Step Setup Wizard
Each step focuses on a single topic with strict field validation (no skipping and no advancing with empty or invalid fields):
1. **Identity & Avatar**: First name, last name, and optional profile photo (46 presets, gallery crop, or camera capture)
2. **Gender**: Profile selection
3. **Date of birth**: Platform-adaptive date picker (native iOS wheel picker on iOS, Material picker on Android)
4. **Email**: Validated email address with native email autofill support
5. **Income**: Primary income source, currency (`€`, `$`, `£`, `CHF`), and estimated monthly income via adaptive slider (native iOS slider on iOS)
6. **Payday**: Interactive `1–31` day grid with live active cycle preview
7. **Top spending**: Multi-select of your most frequent expense categories
8. **Passcode *(optional)***: Optional 4 or 6-digit PIN + lock timeout (`Immediately`, `1/2/5/10/20/30 min`)
9. **Appearance**: Brightness mode (`Auto / Light / Dark`)

After setup completes, your wallet starts clean (`0.00`) so you stay in full control of manually entering real income and expenses.

### 3. Five-Section Navigation Centered on `Home`
On **iOS**, the app uses the native UIKit `UITabBar` (with iOS 26 Liquid Glass and native SF Symbols); on **Android**, it renders the lightweight floating pill bar.
- **Finance**: Payday cycle switcher (`< >`), interactive **column chart** comparing income vs. expenses across 5 intervals of the active cycle, transaction filters (*All / Expenses / Income*), and full manual add/edit/delete support (`+` / `-`) with strict numeric input.
- **Chart & Budget**: Three donut/pie chart views (**Both**, **Expenses**, **Income**) with **percentages rendered directly on the slices**, savings rate, category CRUD, plus a dedicated **Budget** screen to set per-category spending limits and track progress by either **Payday cycle** or **Calendar month**.
  - **7 Default Income Categories**: *Salary, Gifts, Other income, Loan, Parental Leave, Insurance Bonus, Other*
  - **10 Default Expense Categories**: *Leisure, Health, Shopping, Transport, Study, Gifts, Beauty, Work, Other, Fuel*
- **Home** *(center)*: Minimal top bar with app icon and profile avatar, active cycle availability (`Available`), countdown to next payday, conditional comparison versus the previous cycle (shown only when prior cycle data exists), today's schedule, and recent transactions.
- **Calendar**: Monthly calendar grid with an amber marker on every payday, indicators for events and financial transactions, full daily event CRUD, and a per-day transaction list.
- **Security & Privacy**: Optional 4 or 6-digit passcode lock (with configurable lock timeout and current-PIN verification before modification/removal), native biometric unlock (Face ID / Touch ID on iOS, Fingerprint / BiometricPrompt on Android where supported), and Shake-to-Hide monetary amounts across every screen.
- **Data Export & Import**: Export transactions in **CSV** or native **Excel (`.xlsx`)** for the last 30, 60, 365 days, all time, or a custom date range, and re-import CSV/Excel files with automatic duplicate avoidance.
- **Custom Profile Avatars & Native Permissions**: Choose from **46 curated gradient presets** (11 Mesh Styles + 35 Color Palettes with your initials overlaid), pick a photo from your library, or take a new photo directly with the camera, all cropped in **1:1 square** format and rendered as a clean circle.
- **Persistent System Logs & Debug Mode**: Diagnostic logs are stored locally in the background and can be filtered and exported (`.log`) when **Debug Mode** is enabled, alongside test data utilities and Android distribution channel simulation (`Standalone` vs `Play Store`).

### 4. Multi-Language Support (`.arb`)
Built on Flutter's standard localization pipeline (`flutter_localizations` + `intl` + `gen-l10n`) with `.arb` bundles in `mobile/lib/l10n/`:
- `app_it.arb` — Italian
- `app_en.arb` — English
- `app_es.arb` — Spanish

All 17 built-in financial categories automatically translate when switching languages, while user-renamed or custom categories keep their custom titles.

### 5. Debug Mode
All test utilities (loading sample cycle data, clearing transactions/events, restoring default categories, and replaying the initial wizard) remain hidden by default and are unlocked only when **Debug Mode** is enabled in Settings.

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
# Standalone APK (default — includes in-app update controls)
flutter build apk --release --dart-define=ANDROID_DISTRIBUTION=standalone

# Google Play Store App Bundle (hides standalone updater, uses store prompt)
flutter build appbundle --release --dart-define=ANDROID_DISTRIBUTION=playstore
```
The output APK is written to `mobile/build/app/outputs/flutter-apk/app-release.apk`.

---

## Author & License

Created by **Shining126 - Luis Stefano Pislaru**.

Licensed under the **Apache License 2.0** — see [LICENSE](./LICENSE) for full details.
