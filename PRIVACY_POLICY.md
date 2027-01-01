# Privacy Policy & Legal Notes

_Last updated: 1 January 2027_

This document covers the **Diamond-Aevum** mobile app for Android and iOS, an open-source project by Shining126 - Luis Stefano Pislaru. The same information is available in the app, in all its languages, under **Settings → Privacy**.

## Summary

- Your profile, finances and events are stored on your device. The developer runs no servers for them, cannot see them and does not collect them.
- There are no accounts and no advertising.
- Only if you agree, the app is counted once a day among the active ones, with a random number. The developer also receives the feedback you choose to send.
- The app connects to third parties only in the cases listed under [Network connections](#network-connections).

## Data stored on your device

| Data | Purpose |
| :--- | :--- |
| Name, gender, date of birth, email, profile photo | Personalizing your profile |
| Income, payday, transactions, recurring payments, budgets, categories | Finance features |
| App calendar events | Calendar features |
| Preferences and consent choices | Remembering your settings |
| Passcode digest and your own API keys | App lock and optional receipt scanning; kept in Android Keystore-encrypted storage or the iOS Keychain |
| Diagnostic log | Troubleshooting; stays on the device unless you export it |

The widget for the phone's home screen, if you add it, shows what you have left until payday. Its texts are prepared by the app and stay on the device. Anyone looking at the home screen can read them, so with a passcode set the amounts are hidden unless you choose otherwise under **Settings → Security**.

Android automatic backup is disabled for the app. On iOS, data other than the passcode digest and API keys may be included in device backups, according to your settings.

## Network connections

### Update checks (GitHub)

When it starts, the app reads a version file from GitHub. On the standalone Android version you can turn off this automatic check in Settings, and updates are downloaded from GitHub only when you choose to. GitHub receives technical data such as your IP address. See the [GitHub Privacy Statement](https://docs.github.com/site-policy/privacy-policies/github-privacy-statement).

### Active user count (developer's website) — optional, off until you agree

The app asks once, during the setup or after an update. If you agree, once a day it sends the developer's website:

- a random number created by the app, which contains nothing about you or your device;
- the app version and the system, for example `Android 16`.

The website does not store the number itself but only a fingerprint of it, with the last day of use, the version and the system. It does not store your IP address. This is used only to know how many people use the app.

You can turn it off at any time in **Settings → Privacy**: the app then stops sending and deletes the random number.

### Feedback (developer's website) — only when you send it

When you press **Send** in **Settings → Feedback → Send feedback**, the website receives your message, your email address if you wrote it, the app language and version, and the system. The developer uses them to read your message and, if you left an address, to reply.

The website is hosted by Cloudflare, which handles the connection and therefore your IP address. See the [Cloudflare Privacy Policy](https://www.cloudflare.com/privacypolicy/).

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

### ChatGPT receipt scanning (OpenAI) — optional, off by default

If you enable it, accept the notice and enter your own API key, the receipt photos you choose are sent directly from your device to OpenAI. Under OpenAI's [services agreement](https://openai.com/policies/services-agreement/) and [API data rules](https://developers.openai.com/api/docs/guides/your-data):

- you must be at least 18 years old;
- data sent through the API is not used to train its models unless you agree to it;
- OpenAI may keep it for up to 30 days to detect abuse, and longer only in special cases such as legal duties. The app asks OpenAI not to save the responses.

The service is paid: costs are charged to your OpenAI account.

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

For data handled by Google, Anthropic, OpenAI or GitHub, contact them directly.

## Legal notes

- **Not financial advice.** Diamond-Aevum is a personal record-keeping tool. It does not provide financial, tax, accounting or investment advice, does not connect to bank accounts and does not move money.
- **Check automatic readings.** Values read by AI or OCR may be wrong. Check them before saving.
- **Keep original receipts.** A scan does not replace the original document when you need it for warranties, deductions or tax obligations.
- **Trademarks.** Third-party names and logos belong to their respective owners. Diamond-Aevum is an independent project, not affiliated with or endorsed by them.

## Changes and contact

Changes are published in this file, with its history on GitHub. For questions, or to ask for the deletion of feedback you sent, write privately from **Settings → Feedback → Send feedback**. You can also open an issue on the [project page](https://github.com/Shining126/Diamond-Aevum/issues), but issues are public, so do not include personal data.
