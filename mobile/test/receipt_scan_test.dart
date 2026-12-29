import 'dart:async';
import 'dart:io';

import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/features/finance/widgets/transaction_editor_sheet.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const MethodChannel files = MethodChannel('diamond_aevum/files');
  const MethodChannel permissions = MethodChannel('diamond_aevum/permissions');
  const MethodChannel notifications =
      MethodChannel('diamond_aevum/notifications');

  late Completer<String?> photo;
  late Completer<Map<String, Object>> ocr;
  late File receipt;
  late int notified;

  setUp(() {
    photo = Completer<String?>();
    ocr = Completer<Map<String, Object>>();
    notified = 0;
    receipt = File(
      '${Directory.systemTemp.createTempSync('receipt_test').path}/r.jpg',
    )..writeAsBytesSync(<int>[1]);
    final TestDefaultBinaryMessenger messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(files, (MethodCall call) async {
      return switch (call.method) {
        'pickGalleryImage' => photo.future,
        'recognizeReceiptOcr' => ocr.future,
        _ => null,
      };
    });
    messenger.setMockMethodCallHandler(permissions, (_) async => true);
    messenger.setMockMethodCallHandler(notifications, (MethodCall call) async {
      if (call.method == 'showLocalNotification') notified++;
      return true;
    });
  });

  tearDown(() {
    final TestDefaultBinaryMessenger messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final MethodChannel c in <MethodChannel>[
      files,
      permissions,
      notifications,
    ]) {
      messenger.setMockMethodCallHandler(c, null);
    }
    receipt.parent.deleteSync(recursive: true);
  });

  /// Real file access needs the real event loop between frames.
  Future<void> settle(WidgetTester tester) async {
    for (int i = 0; i < 12; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      await tester.pump(const Duration(milliseconds: 60));
    }
  }

  Future<void> startGalleryScan(WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(<String, Object>{
      'receipt_ocr_enabled_v1': true,
      'perm_gallery_asked_v1': true,
    });
    final AppSettingsController settings = AppSettingsController();
    final FinanceController finance = FinanceController();
    await settings.load();
    await finance.load();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => showTransactionEditorSheet(
              context: context,
              finance: finance,
              settings: settings,
              currencySymbol: '€',
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Acquisti'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Scansiona scontrino'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Galleria'));
    await settle(tester);
  }

  final Map<String, Object> ocrPayload = <String, Object>{
    'engine': 'test',
    'rawText': 'TOTALE COMPLESSIVO 16,60',
    'lines': <Object>[
      <String, Object>{
        'text': 'TOTALE COMPLESSIVO 16,60',
        'left': 0.1,
        'top': 0.5,
        'right': 0.9,
        'bottom': 0.52,
      },
    ],
  };

  Future<void> tryToDismiss(WidgetTester tester) async {
    await tester.tapAt(const Offset(200, 20));
    await settle(tester);
    await tester.drag(find.text('Nota (Opzionale)'), const Offset(0, 500));
    await settle(tester);
    final Rect sheet = tester.getRect(find.byType(BottomSheet));
    await tester.flingFrom(
      sheet.topCenter + const Offset(0, 20),
      const Offset(0, 500),
      2000,
    );
    await settle(tester);
    await tester.binding.handlePopRoute();
    await settle(tester);
  }

  testWidgets('the sheet stays open while scanning and shows the result', (
    WidgetTester tester,
  ) async {
    await startGalleryScan(tester);
    // Progress is visible while the photo is still loading.
    expect(find.text('Lettura OCR in corso...'), findsOneWidget);
    await tryToDismiss(tester);
    expect(find.text('Lettura OCR in corso...'), findsOneWidget);

    photo.complete(receipt.path);
    await settle(tester);
    await tryToDismiss(tester);
    expect(find.text('Lettura OCR in corso...'), findsOneWidget);

    ocr.complete(ocrPayload);
    await settle(tester);
    expect(find.text('16,60'), findsOneWidget);
    expect(find.text('Scansiona scontrino'), findsOneWidget);
    expect(notified, 0);

    // Once done, the sheet can be dragged away as usual.
    final Rect sheet = tester.getRect(find.byType(BottomSheet));
    await tester.flingFrom(
      sheet.topCenter + const Offset(0, 20),
      const Offset(0, 500),
      2000,
    );
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('a cancelled scan is ignored when it completes', (
    WidgetTester tester,
  ) async {
    await startGalleryScan(tester);
    photo.complete(receipt.path);
    await settle(tester);
    await tester.tap(find.text('Annulla'));
    await settle(tester);
    expect(find.text('Scansiona scontrino'), findsOneWidget);
    ocr.complete(ocrPayload);
    await settle(tester);
    expect(find.text('16,60'), findsNothing);
  });

  testWidgets('a receipt date in the future is ignored', (
    WidgetTester tester,
  ) async {
    final DateTime now = DateTime.now();
    final DateTime future = DateTime(now.year, now.month, now.day + 3);
    await startGalleryScan(tester);
    photo.complete(receipt.path);
    await settle(tester);
    ocr.complete(<String, Object>{
      'engine': 'test',
      'rawText': 'TOTALE COMPLESSIVO 16,60\n'
          '${future.day}/${future.month}/${future.year} 12:00',
      'lines': <Object>[],
    });
    await settle(tester);
    expect(find.text('16,60'), findsOneWidget);
    expect(find.text(DateFormat.yMMMd('it').format(now)), findsOneWidget);
  });

  testWidgets('an unreadable photo shows an error instead of nothing', (
    WidgetTester tester,
  ) async {
    await startGalleryScan(tester);
    photo.complete('');
    await settle(tester);
    expect(find.textContaining('Impossibile leggere'), findsOneWidget);
  });

  testWidgets('the system notification is sent only from the background', (
    WidgetTester tester,
  ) async {
    await startGalleryScan(tester);
    photo.complete(receipt.path);
    await settle(tester);
    for (final AppLifecycleState s in <AppLifecycleState>[
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    ocr.complete(ocrPayload);
    await settle(tester);
    expect(notified, 1);
    for (final AppLifecycleState s in <AppLifecycleState>[
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    await settle(tester);
    expect(find.text('16,60'), findsOneWidget);
  });
}
