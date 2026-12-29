import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:diamond_aevum/app/diamond_aevum_app.dart';
import 'package:diamond_aevum/core/config/app_distribution.dart';
import 'package:diamond_aevum/core/models/avatar_presets.dart';
import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/services/app_logger.dart';
import 'package:diamond_aevum/core/services/data_transfer_service.dart';
import 'package:diamond_aevum/core/services/gemini_receipt_service.dart';
import 'package:diamond_aevum/core/services/native_file_service.dart';
import 'package:diamond_aevum/core/services/ocr_receipt_service.dart';
import 'package:diamond_aevum/core/services/update_check_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/widgets/success_check.dart';
import 'package:diamond_aevum/core/utils/amount_input_formatter.dart';
import 'package:diamond_aevum/core/utils/payday_cycle.dart';
import 'package:diamond_aevum/core/widgets/diamond_aevum_logo.dart';
import 'package:diamond_aevum/features/finance/widgets/cycle_column_chart.dart';
import 'package:diamond_aevum/l10n/app_localizations_en.dart';
import 'package:diamond_aevum/l10n/app_localizations_it.dart';

void main() {
  test('PaydayCycle anchors financial month to custom payday (e.g. day 15)', () {
    final PaydayCycle dec25 = PaydayCycle.forDate(DateTime(2026, 12, 25), 15);
    expect(dec25.start, DateTime(2026, 12, 15));
    expect(dec25.end, DateTime(2027, 1, 14));
    expect(dec25.contains(DateTime(2026, 12, 15)), isTrue);
    expect(dec25.contains(DateTime(2027, 1, 14)), isTrue);
    expect(dec25.contains(DateTime(2027, 1, 15)), isFalse);
  });

  test('Default categories translate cleanly between IT and EN', () {
    final List<FinanceCategory> defaults = FinanceCategory.defaults();
    final AppLocalizationsIt it = AppLocalizationsIt();
    final AppLocalizationsEn en = AppLocalizationsEn();

    final List<String> itIncomes = defaults
        .where((FinanceCategory c) => c.kind == TransactionKind.income)
        .map((FinanceCategory c) => c.localizedName(it))
        .toList();
    final List<String> enIncomes = defaults
        .where((FinanceCategory c) => c.kind == TransactionKind.income)
        .map((FinanceCategory c) => c.localizedName(en))
        .toList();
    final List<String> enExpenses = defaults
        .where((FinanceCategory c) => c.kind == TransactionKind.expense)
        .map((FinanceCategory c) => c.localizedName(en))
        .toList();

    expect(itIncomes, containsAll(<String>['Stipendio', 'Congedo Parentale']));
    expect(enIncomes, containsAll(<String>['Salary', 'Parental Leave', 'Loan']));
    expect(
      enExpenses,
      containsAll(<String>['Leisure', 'Health', 'Shopping', 'Fuel', 'Beauty']),
    );
  });

  test('46 SVG avatar presets, 4/6-digit passcode, timeout, and permissions persist cleanly', () async {
    expect(kAvatarMeshPresets.length, 11);
    expect(kAvatarPalettePresets.length, 35);
    expect(findAvatarPresetById(kAvatarMeshPresets.first.id), isNotNull);

    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AppSettingsController settings = AppSettingsController();
    await settings.load();
    expect(settings.initials, '?');
    expect(settings.hasPasscode, isFalse);
    expect(settings.passcodeLength, 4);
    expect(settings.passcodeTimeoutSeconds, 0);

    await settings.setPasscode('2580');
    expect(settings.hasPasscode, isTrue);
    expect(settings.passcodeLength, 4);
    expect(settings.verifyPasscode('2580'), isTrue);
    expect(settings.verifyPasscode('0000'), isFalse);

    await settings.setPasscode('123456');
    expect(settings.passcodeLength, 6);
    expect(settings.verifyPasscode('123456'), isTrue);
    expect(settings.verifyPasscode('2580'), isFalse);

    await settings.setPasscodeTimeoutSeconds(300);
    expect(settings.passcodeTimeoutSeconds, 300);

    await settings.saveCameraPermission(granted: true);
    await settings.saveGalleryPermission(granted: true);
    expect(settings.cameraPermissionAsked, isTrue);
    expect(settings.cameraPermissionGranted, isTrue);
    expect(settings.galleryPermissionAsked, isTrue);
    expect(settings.galleryPermissionGranted, isTrue);

    // Android distribution channel override (Standalone vs Play Store in Debug Mode)
    expect(settings.effectiveAndroidDistribution, AndroidDistributionChannel.standalone);
    await settings.setDebugMode(true);
    await settings.setDebugAndroidDistribution(AndroidDistributionChannel.playstore);
    expect(settings.isPlayStoreBuild, isTrue);
    expect(settings.showStandaloneAndroidUpdates, isFalse);
    await settings.setDebugMode(false);
    expect(settings.isPlayStoreBuild, isFalse);

    await settings.setPasscode(null);
    expect(settings.initials, '?');
    expect(settings.hasPasscode, isFalse);
  });

  test('AppLogger persists logs continuously and exports formatted text', () async {
    final Directory tmpDir =
        await Directory.systemTemp.createTemp('diamond_aevum_log_test_');
    addTearDown(() async {
      await AppLogger.instance.flush();
      if (await tmpDir.exists()) await tmpDir.delete(recursive: true);
    });

    await AppLogger.instance.init(overrideDir: tmpDir);
    await AppLogger.instance.clear();
    AppLogger.instance.info('CAMERA', 'Camera capture started');
    AppLogger.instance.warn('BIOMETRICS', 'Biometric status check');
    AppLogger.instance.error(
      'TEST',
      'Sample diagnostic error key=AIzaSyDummyToken1234567890abcdef',
    );
    await AppLogger.instance.flush();

    final String exported = AppLogger.instance.exportAsText();
    expect(exported, contains('[INFO] [CAMERA] Camera capture started'));
    expect(exported, contains('[WARN] [BIOMETRICS] Biometric status check'));
    expect(exported, contains('AIza[REDACTED]'));
    expect(exported, isNot(contains('AIzaSyDummyToken1234567890abcdef')));
  });

  test('UpdateCheckService compares build numbers reliably for update detection', () {
    expect(
      UpdateCheckService.isRemoteNewer(
        remoteVersion: '0.1.2',
        remoteBuild: 9,
        localVersion: '0.1.2',
        localBuild: 9,
      ),
      isFalse,
    );
    expect(
      UpdateCheckService.isRemoteNewer(
        remoteVersion: '0.1.1',
        remoteBuild: 8,
        localVersion: '0.1.2',
        localBuild: 9,
      ),
      isFalse,
    );
    expect(
      UpdateCheckService.isRemoteNewer(
        remoteVersion: '0.1.2',
        remoteBuild: 10,
        localVersion: '0.1.2',
        localBuild: 9,
      ),
      isTrue,
    );
    expect(
      UpdateCheckService.isRemoteNewer(
        remoteVersion: '0.1.3',
        remoteBuild: 10,
        localVersion: '0.1.2',
        localBuild: 9,
      ),
      isTrue,
    );

    final RemoteVersionInfo? parsed = RemoteVersionInfo.fromJson(<String, dynamic>{
      'version': '0.1.2',
      'buildNumber': 9,
      'components': <String, dynamic>{
        'mobile': <String, dynamic>{
          'version': '0.1.2',
          'androidDownloadUrl':
              'https://github.com/Shining126/Diamond-Aevum/releases/download/v0.1.2/Diamond-Aevum-v0.1.2-android.apk',
          'changelog': <String, dynamic>{
            'it': <String>['Download diretto APK'],
            'en': <String>['Direct APK download'],
          },
        },
      },
    });
    expect(parsed, isNotNull);
    expect(parsed!.buildNumber, 9);
    expect(parsed.androidDownloadUrl, contains('Diamond-Aevum-v0.1.2-android.apk'));
    expect(parsed.changelogForLocale('it'), contains('Download diretto APK'));
    expect(parsed.changelogForLocale('en'), contains('Direct APK download'));

    expect(
      UpdateCheckService.isTrustedDownloadUrl(
        'https://github.com/Shining126/Diamond-Aevum/releases/download/v0.4.5/Diamond-Aevum-v0.4.5-android.apk',
      ),
      isTrue,
    );
    expect(
      UpdateCheckService.isTrustedDownloadUrl(
        'http://github.com/Shining126/Diamond-Aevum/releases/download/v0.4.5/app.apk',
      ),
      isFalse,
    );
    expect(
      UpdateCheckService.isTrustedDownloadUrl(
        'https://untrusted.example.org/Diamond-Aevum.apk',
      ),
      isFalse,
    );
  });

  test('EuroAmountInputFormatter inserts thousands dot at 1.000 and uses comma for decimals', () {
    const EuroAmountInputFormatter fmt = EuroAmountInputFormatter();
    TextEditingValue typeText(TextEditingValue prev, String next) {
      return fmt.formatEditUpdate(
        prev,
        TextEditingValue(
          text: next,
          selection: TextSelection.collapsed(offset: next.length),
        ),
      );
    }

    TextEditingValue v = const TextEditingValue();
    v = typeText(v, '999');
    expect(v.text, '999');
    v = typeText(v, '1000');
    expect(v.text, '1.000');
    v = typeText(v, '1.000,');
    expect(v.text, '1.000,');
    v = typeText(v, '1.000,50');
    expect(v.text, '1.000,50');
    expect(parseEuroAmount(v.text), 1000.5);

    // Typing '.' as a decimal key converts automatically into ',' decimal separator.
    TextEditingValue v2 = typeText(const TextEditingValue(), '1250');
    expect(v2.text, '1.250');
    v2 = typeText(v2, '1.250.');
    expect(v2.text, '1.250,');
    v2 = typeText(v2, '1.250,75');
    expect(v2.text, '1.250,75');
    expect(parseEuroAmount(v2.text), 1250.75);
    expect(formatEuroAmountInput(1250.75), '1.250,75');
    expect(formatEuroAmountInput(1000), '1.000');
  });

  test('GeminiReceiptService parses structured JSON defensively and rejects invalid dates/amounts', () {
    const String sampleBody = '''
    {
      "candidates": [
        {
          "finishReason": "STOP",
          "content": {
            "parts": [
              {
                "text": "```json\\n{\\"importo\\": 14.50, \\"valuta\\": \\"eur\\", \\"data\\": \\"2026-12-27\\", \\"ora\\": \\"12:45:19\\", \\"posto\\": \\"Esselunga - Milano\\"}\\n```"
              }
            ]
          }
        }
      ]
    }
    ''';

    final ReceiptScanResult ok = GeminiReceiptService.parseGeminiApiResponse(
      sampleBody,
      modelUsed: 'gemini-2.5-flash',
      latencyMs: 420,
    );
    expect(ok.isSuccess, isTrue);
    expect(ok.data!.amount, 14.50);
    expect(ok.data!.currency, 'EUR');
    expect(ok.data!.date, DateTime(2026, 12, 27));
    expect(ok.data!.time, '12:45');
    expect(ok.data!.merchant, 'Esselunga - Milano');
    expect(ok.data!.buildSuggestedNote(), 'Esselunga - Milano · 12:45');

    const String invalidBody = '''
    {
      "candidates": [
        {
          "finishReason": "STOP",
          "content": {
            "parts": [
              {
                "text": "{\\"importo\\": -5, \\"valuta\\": null, \\"data\\": \\"2026-02-31\\", \\"ora\\": \\"25:99\\", \\"posto\\": \\"N/D\\"}"
              }
            ]
          }
        }
      ]
    }
    ''';
    final ReceiptScanResult partial = GeminiReceiptService.parseGeminiApiResponse(
      invalidBody,
      modelUsed: 'gemini-2.5-flash',
      latencyMs: 300,
    );
    expect(partial.isSuccess, isTrue);
    expect(partial.data!.amount, isNull);
    expect(partial.data!.date, isNull);
    expect(partial.data!.time, isNull);
    expect(partial.data!.merchant, isNull);
  });

  test('OcrReceiptService reconstructs split columns and extracts total, date, time, and merchant', () {
    const NativeOcrPayload payload = NativeOcrPayload(
      engine: 'android_mlkit',
      rawText: '',
      lines: <OcrTextLine>[
        OcrTextLine(text: 'ESSELUNGA S.P.A.', left: 0.20, top: 0.05, right: 0.80, bottom: 0.09),
        OcrTextLine(text: 'VIA ROMA 12', left: 0.25, top: 0.11, right: 0.70, bottom: 0.14),
        OcrTextLine(text: '20121 MILANO (MI)', left: 0.22, top: 0.15, right: 0.72, bottom: 0.18),
        OcrTextLine(text: 'DOCUMENTO COMMERCIALE', left: 0.18, top: 0.20, right: 0.82, bottom: 0.23),
        OcrTextLine(text: 'SUBTOTALE', left: 0.05, top: 0.55, right: 0.35, bottom: 0.58),
        OcrTextLine(text: '21,90', left: 0.75, top: 0.55, right: 0.95, bottom: 0.58),
        OcrTextLine(text: 'SCONTO FIDATY', left: 0.05, top: 0.60, right: 0.45, bottom: 0.63),
        OcrTextLine(text: '-2,00', left: 0.75, top: 0.60, right: 0.95, bottom: 0.63),
        OcrTextLine(text: 'TOTALE COMPLESSIVO', left: 0.05, top: 0.66, right: 0.55, bottom: 0.70),
        OcrTextLine(text: '19,90 €', left: 0.72, top: 0.66, right: 0.95, bottom: 0.70),
        OcrTextLine(text: 'RESTO', left: 0.05, top: 0.73, right: 0.25, bottom: 0.76),
        OcrTextLine(text: '0,10', left: 0.80, top: 0.73, right: 0.95, bottom: 0.76),
        OcrTextLine(text: '27/12/2026 12:45', left: 0.10, top: 0.82, right: 0.60, bottom: 0.85),
      ],
    );

    final ReceiptScanData parsed = OcrReceiptService.parseOcrPayload(payload);
    expect(parsed.amount, 19.90);
    expect(parsed.currency, 'EUR');
    expect(parsed.date, DateTime(2026, 12, 27));
    expect(parsed.time, '12:45');
    expect(parsed.merchant, 'Esselunga S.P.A.');
  });

  test('CSV and Excel (.xlsx) export & import round-trip cleanly without duplicates', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final FinanceController source = FinanceController();
    await source.load();
    await source.addTransaction(
      kind: TransactionKind.income,
      categoryId: 'inc_salary',
      amount: 2100.50,
      date: DateTime(2026, 12, 15),
      note: 'Stipendio Dicembre',
    );
    await source.addTransaction(
      kind: TransactionKind.expense,
      categoryId: 'exp_shopping',
      amount: 49.90,
      date: DateTime(2026, 12, 18),
      note: '=SUM(1+1) Spesa, mercato',
    );
    expect(
      DataTransferService.sanitizeSpreadsheetText('=SUM(A1:A2)'),
      "'=SUM(A1:A2)",
    );

    final Uint8List csvBytes = DataTransferService.buildCsvBytes(
      transactions: source.transactions,
      finance: source,
      currencySymbol: '€',
    );
    final Uint8List xlsxBytes = DataTransferService.buildXlsxBytes(
      transactions: source.transactions,
      finance: source,
      currencySymbol: '€',
    );

    // Import CSV into a fresh store
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final FinanceController csvTarget = FinanceController();
    await csvTarget.load();
    final ImportTransactionsResult csvRes = await DataTransferService.importBytes(
      fileName: 'export.csv',
      bytes: csvBytes,
      finance: csvTarget,
    );
    expect(csvRes.importedCount, 2);
    expect(csvTarget.transactions.length, 2);
    expect(
      csvTarget.transactions.any(
        (FinanceTransaction t) => t.note == '=SUM(1+1) Spesa, mercato',
      ),
      isTrue,
    );

    // Re-importing the same XLSX into the same store produces zero duplicates.
    final ImportTransactionsResult dupRes = await DataTransferService.importBytes(
      fileName: 'export.xlsx',
      bytes: xlsxBytes,
      finance: csvTarget,
    );
    expect(dupRes.importedCount, 0);

    // Import XLSX into an empty store
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final FinanceController xlsxTarget = FinanceController();
    await xlsxTarget.load();
    final ImportTransactionsResult xlsxRes = await DataTransferService.importBytes(
      fileName: 'export.xlsx',
      bytes: xlsxBytes,
      finance: xlsxTarget,
    );
    expect(xlsxRes.importedCount, 2);
    expect(xlsxTarget.transactions.length, 2);
  });

  testWidgets(
    'v0.4.5+18 10-step wizard (? avatar, haptic slider, PIN & biometrics), AI receipts, permissions & tabs',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(412, 915);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      bool requestedNativeNotificationPrompt = false;
      const MethodChannel notifChannel =
          MethodChannel('diamond_aevum/notifications');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(notifChannel, (MethodCall call) async {
        if (call.method == 'requestPermission') {
          requestedNativeNotificationPrompt = true;
          return true;
        }
        if (call.method == 'getStatus') return requestedNativeNotificationPrompt;
        return null;
      });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(notifChannel, null);
      });

      SharedPreferences.setMockInitialValues(<String, Object>{
        'app_locale_code': 'it',
        'first_launch_intro_seen_v1': true,
      });
      final AppSettingsController settings = AppSettingsController();
      final FinanceController finance = FinanceController();
      await settings.load();
      await finance.load();

      await tester.pumpWidget(
        DiamondAevumApp(
          settingsController: settings,
          financeController: finance,
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));

      // Welcome screen: no Skip action allowed
      expect(find.text('Salta'), findsNothing);
      expect(find.text('Skip'), findsNothing);
      expect(find.textContaining('V0.4.5'), findsOneWidget);

      await tester.tap(find.text('Inizia configurazione'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 01: Avatar displays '?' before entering user name
      expect(find.text('Come ti chiami?'), findsOneWidget);
      expect(find.text('?'), findsOneWidget);
      await tester.tap(find.text('Continua'));
      await tester.pump();
      expect(find.text('Come ti chiami?'), findsOneWidget);

      await tester.enterText(find.byType(TextField).at(0), 'Stefano');
      await tester.enterText(find.byType(TextField).at(1), 'Rossi');
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 02: Gender selection required
      expect(find.text('Come ti identifichi?'), findsOneWidget);
      await tester.tap(find.text('Maschio'));
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 03: Date of birth required
      expect(find.text('Quando sei nato?'), findsOneWidget);
      await tester.tap(find.text('Seleziona data'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 04: Validated email required (with email autofillHints)
      expect(find.text('Qual è la tua email?'), findsOneWidget);
      final TextField emailField = tester.widget<TextField>(find.byType(TextField));
      expect(emailField.autofillHints, contains(AutofillHints.email));
      await tester.enterText(find.byType(TextField), 'stefano@example.com');
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 05: Income & salary via slider > 0
      expect(find.text('Entrate e stipendio'), findsOneWidget);
      await tester.ensureVisible(find.byType(Slider));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Slider));
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 06: Payday selection 1–31
      expect(find.text('Quando arriva lo stipendio?'), findsOneWidget);
      await tester.tap(find.text('15'));
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 07: Primary spending categories
      expect(find.text('In cosa spendi di più?'), findsOneWidget);
      await tester.tap(find.text('Svago'));
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 08: Optional AI Receipt Scanning Carousel (full-screen 'Configura' / 'Non ora')
      expect(find.text('Scansiona gli scontrini'), findsOneWidget);
      // The carousel opens on OCR, moves on by itself, and does so again
      // after being swiped by hand.
      expect(find.text('Tutto sul telefono, senza chiavi'), findsOneWidget);
      await tester.drag(find.byType(PageView), const Offset(-170, 0));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Scatta e registra in un secondo'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Scatta e registra in un secondo'), findsNothing);

      // One setup button; OCR is a provider like the others, explained first
      await tester.tap(find.text('Configura'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Provider per scontrini'), findsOneWidget);
      Future<void> openOcr() async {
        await tester.tap(find.text('OCR').last);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));
        expect(find.text("Come funziona l'OCR"), findsOneWidget);
      }

      await openOcr();
      expect(settings.ocrReceiptEnabled, isFalse);
      await tester.tap(find.text('Attiva OCR'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(settings.ocrReceiptEnabled, isTrue);
      // A green check confirms it, then the setup moves on by itself
      expect(find.byType(SuccessCheck), findsOneWidget);
      expect(find.text('OCR attivato'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 1000));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Provider per scontrini'), findsNothing);
      expect(find.text('Scegli la luminosità'), findsOneWidget);
      await tester.tap(find.byTooltip('Indietro'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Provider attivi'), findsOneWidget);

      await tester.ensureVisible(find.text('Provider attivi'));
      await tester.pump();
      await tester.tap(find.text('Provider attivi'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await openOcr();
      await tester.tap(find.text('Disattiva OCR'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(settings.ocrReceiptEnabled, isFalse);
      await tester.tap(find.byTooltip('Indietro').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      await tester.tap(find.text('Non ora'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 09: Appearance
      expect(find.text('Scegli la luminosità'), findsOneWidget);
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 10 (final step): Optional Passcode -> Animated Notifications screen -> Enter app
      expect(find.text('Proteggi con un codice'), findsOneWidget);
      await tester.tap(find.text('Entra in Diamond-Aevum'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1100));

      expect(find.text('Resta sempre aggiornato'), findsOneWidget);
      expect(find.text('Non chiederlo più'), findsOneWidget);
      await tester.ensureVisible(find.text('Attiva notifiche'));
      await tester.pump();
      await tester.tap(find.text('Attiva notifiche'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(requestedNativeNotificationPrompt, isTrue);

      // Home -> Cycle Availability, empty initial wallet
      expect(finance.transactions, isEmpty);
      expect(find.text('DISPONIBILITÀ'), findsOneWidget);

      // Finance -> column chart
      await tester.tap(find.text('Finanza'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.byType(CycleColumnChart), findsOneWidget);

      // Chart -> Budget button + 3 donut views
      await tester.tap(find.text('Grafico'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Budget'), findsOneWidget);

      // Settings -> Highlighter Search + Data Sync -> Advanced -> Appearance -> Security -> Info (long-press Debug)
      await tester.tap(find.text('Impostazioni'));
      await tester.pumpAndSettle();

      // Search bar filters in real time and highlights matching entries
      await tester.enterText(find.byType(TextField).first, 'scontrini');
      await tester.pumpAndSettle();
      expect(find.textContaining('Provider per scontrini'), findsOneWidget);
      expect(find.textContaining('OCR su dispositivo'), findsOneWidget);
      expect(find.text('Valuta'), findsNothing);
      await tester.enterText(find.byType(TextField).first, '');
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Calendari del dispositivo'),
        280,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      expect(find.text('Calendari del dispositivo'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Esporta dati'),
        280,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      expect(find.text('Esporta dati'), findsOneWidget);
      expect(find.text('Importa dati'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('OCR su dispositivo'),
        280,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      expect(settings.ocrReceiptEnabled, isFalse);
      await tester.tap(find.text('OCR su dispositivo'));
      await tester.pumpAndSettle();
      expect(settings.ocrReceiptEnabled, isTrue);
      expect(settings.ocrEnhanceImage, isTrue);

      await tester.scrollUntilVisible(
        find.text('Mostra altro'),
        220,
        scrollable: find.byType(Scrollable).last,
      );
      await Scrollable.ensureVisible(
        tester.element(find.text('Mostra altro')),
        alignment: 0.35,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mostra altro'));
      await tester.pumpAndSettle();
      expect(find.text('Temi chiari'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Mostra di meno'),
        220,
        scrollable: find.byType(Scrollable).last,
      );
      await Scrollable.ensureVisible(
        tester.element(find.text('Mostra di meno')),
        alignment: 0.35,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mostra di meno'));
      await tester.pumpAndSettle();
      expect(find.text('Temi chiari'), findsNothing);
      await tester.scrollUntilVisible(
        find.text('Mostra altro'),
        -220,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('Mostra altro'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Codice di accesso'),
        280,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      expect(find.text('Codice di accesso'), findsOneWidget);
      expect(find.text('Modalità Debug'), findsNothing);

      // Long-press on the Info app emblem toggles Debug Mode on and off
      await tester.scrollUntilVisible(
        find.byType(DiamondAevumLogo),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      expect(settings.debugMode, isFalse);
      await tester.longPress(find.byType(DiamondAevumLogo));
      await tester.pumpAndSettle();
      expect(settings.debugMode, isTrue);

      await tester.scrollUntilVisible(
        find.byType(DiamondAevumLogo),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      await tester.longPress(find.byType(DiamondAevumLogo));
      await tester.pumpAndSettle();
      expect(settings.debugMode, isFalse);
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    },
  );
}
