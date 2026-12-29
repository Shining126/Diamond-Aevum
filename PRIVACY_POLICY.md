# Privacy Policy & Legal Notes

_Last updated: 29 December 2026_

This document covers the **Diamond-Aevum** mobile app for Android and iOS, an open-source project by Shining126 - Luis Stefano Pislaru. The same information is available in the app, in all its languages, under **Settings → Info → Privacy & legal notes**.

## Summary

- Your data is stored on your device. The developer runs no servers for it, cannot see it and does not collect it.
- There are no accounts, advertising or analytics added by the developer.
- The app connects to third parties only in the cases listed under [Network connections](#network-connections).

## Data stored on your device

| Data | Purpose |
| :--- | :--- |
| Name, gender, date of birth, email, profile photo | Personalizing your profile |
| Income, payday, transactions, budgets, categories | Finance features |
| App calendar events | Calendar features |
| Preferences and consent choices | Remembering your settings |
| Passcode digest and your own API keys | App lock and optional receipt scanning; kept in Android Keystore-encrypted storage or the iOS Keychain |
| Diagnostic log | Troubleshooting; stays on the device unless you export it |

Android automatic backup is disabled for the app. On iOS, data other than the passcode digest and API keys may be included in device backups, according to your settings.

## Network connections

### Update checks (GitHub)

When it starts, the app reads a version file from GitHub. On the standalone Android version you can turn off this automatic check in Settings, and updates are downloaded from GitHub only when you choose to. GitHub receives technical data such as your IP address. See the [GitHub Privacy Statement](https://docs.github.com/site-policy/privacy-policies/github-privacy-statement).

### Gemini receipt scanning (Google) — optional, off by default

If you enable it, accept the notice and enter your own API key, the receipt photos you choose are sent directly from your device to Google. Under the [Gemini API terms](https://ai.google.dev/gemini-api/terms):

- you must be at least 18 years old;
- in the European Economic Area, Switzerland and the United Kingdom, Google does not use submitted content to improve its products;
- elsewhere, with the free quota, Google may use submitted content to improve its products and AI models, and human reviewers may read it.

Cover any sensitive details that are not needed before taking a photo.

### Claude receipt scanning (Anthropic) — optional, off by default

If you enable it, accept the notice and enter your own API key, the receipt photos you choose are sent directly from your device to Anthropic. Under Anthropic's [commercial terms](https://www.anthropic.com/legal/commercial-terms):

- you must be at least 18 years old;
- data sent through the API is not used to train its models unless you agree to it;
- Anthropic normally keeps it for 30 days, and longer only in special cases such as legal duties or abuse.

The service is paid: costs are charged to your Anthropic account.

### Your own model — optional, off by default

If you enable it, the receipt photos you choose are sent only to the address you entered, which can be a computer, a server or the device itself. Outside the local network or a private VPN the app requires an `https` address. What happens to the photos there depends on the program and on whoever runs that server.

### On-device OCR — optional, off by default

- **Android:** Google ML Kit processes photos and recognized text on the device and does not send them to Google. ML Kit does send Google technical metrics about usage and performance, and may contact Google for fixes and updates. See the [ML Kit terms](https://developers.google.com/ml-kit/terms).
- **iOS:** recognition uses Apple Vision on the device.

## Permissions

Camera, photos, calendar, notifications and biometrics are optional and used only for the related features. The app never receives fingerprint or face data. If you enable calendar sync, events you create, edit or delete in synced calendars are also changed in those calendars, which may sync with their own providers.

## Your control over your data

- **Edit** your data directly in the app.
- **Export** transactions to CSV or Excel under **Settings → Advanced**.
- **Delete** everything under **Settings → Danger zone → Delete all data**. Files you exported and events in your phone's calendars are not removed.

For data handled by Google, Anthropic or GitHub, contact them directly.

## Legal notes

- **Not financial advice.** Diamond-Aevum is a personal record-keeping tool. It does not provide financial, tax, accounting or investment advice, does not connect to bank accounts and does not move money.
- **Check automatic readings.** Values read by AI or OCR may be wrong. Check them before saving.
- **Keep original receipts.** A scan does not replace the original document when you need it for warranties, deductions or tax obligations.
- **Trademarks.** Third-party names and logos belong to their respective owners. Diamond-Aevum is an independent project, not affiliated with or endorsed by them.

## Changes and contact

Changes are published in this file, with its history on GitHub. For questions, open an issue on the [project page](https://github.com/Shining126/Diamond-Aevum/issues). Issues are public, so do not include personal data.
