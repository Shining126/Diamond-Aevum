import 'dart:io';

import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/utils/payday_cycle.dart';
import 'package:diamond_aevum/features/shell/main_shell.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('every day belongs to exactly one period, clock changes included', () {
    for (final int payday in <int>[1, 14, 28, 30, 31]) {
      for (int i = 0; i < 800; i++) {
        final DateTime day = DateTime(2026, 1, 1 + i);
        final PaydayCycle cycle = PaydayCycle.forDate(day, payday);
        expect(cycle.contains(day), isTrue, reason: '$day, payday $payday');
        expect(
          PaydayCycle.forDate(PaydayCycle.addDays(cycle.end, 1), payday).start,
          PaydayCycle.addDays(cycle.end, 1),
          reason: '$day, payday $payday',
        );
      }
    }
  });

  test('offsetFor finds the period of older and newer dates', () {
    final DateTime now = DateTime(2026, 12, 29);
    int offset(DateTime d) => PaydayCycle.offsetFor(d, 14, now: now);
    expect(offset(DateTime(2026, 12, 27)), 0);
    expect(offset(DateTime(2026, 12, 13)), -1);
    expect(offset(DateTime(2026, 11, 13)), -2);
    expect(offset(DateTime(2027, 1, 14)), 1);
  });

  testWidgets('scanned receipts from an earlier period are shown after saving',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    // One receipt from today, then one from before the last payday, and so on.
    final DateTime now = DateTime.now();
    const int payday = 14;
    final DateTime start = PaydayCycle.forDate(now, payday).start;
    final List<DateTime> dates = <DateTime>[
      now,
      PaydayCycle.addDays(start, -3),
      now,
      PaydayCycle.addDays(start, -40),
    ];
    int scan = 0;
    final Directory dir = Directory.systemTemp.createTempSync('payday_test');
    addTearDown(() => dir.deleteSync(recursive: true));

    void mock(String name, Future<Object?> Function(MethodCall) handler) {
      final MethodChannel channel = MethodChannel('diamond_aevum/$name');
      tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, handler);
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null));
    }

    String two(int n) => n.toString().padLeft(2, '0');
    mock('permissions', (_) async => true);
    mock('notifications', (_) async => true);
    mock('files', (MethodCall call) async {
      switch (call.method) {
        case 'pickGalleryImage':
          final File photo = File('${dir.path}/r$scan.jpg')
            ..writeAsBytesSync(<int>[1]);
          return photo.path;
        case 'recognizeReceiptOcr':
          final DateTime d = dates[scan++];
          final List<String> lines = <String>[
            'TOTALE COMPLESSIVO $scan,50',
            '${two(d.day)}/${two(d.month)}/${d.year} 12:00',
          ];
          return <String, Object>{
            'engine': 'test',
            'rawText': lines.join('\n'),
            'lines': <Object>[
              for (int i = 0; i < lines.length; i++)
                <String, Object>{
                  'text': lines[i],
                  'left': 0.1,
                  'top': 0.4 + i * 0.1,
                  'right': 0.9,
                  'bottom': 0.42 + i * 0.1,
                },
            ],
          };
      }
      return null;
    });

    SharedPreferences.setMockInitialValues(<String, Object>{
      'app_locale_code': 'it',
      'payday_day': payday,
      'receipt_ocr_enabled_v1': true,
      'perm_gallery_asked_v1': true,
      'android_auto_check_updates_v1': false,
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
        home: MainShell(settings: settings, finance: finance),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Finanza'));
    await tester.pump(const Duration(milliseconds: 300));

    // [until] waits for the photo, which is read from a real file: how long it
    // takes depends on how busy the computer is.
    Future<void> settle({bool Function()? until}) async {
      for (int i = 0; i < 12 || (i < 400 && !(until?.call() ?? true)); i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 5)),
        );
        await tester.pump(const Duration(milliseconds: 60));
      }
    }

    for (int i = 0; i < dates.length; i++) {
      await tester.tap(find.text('Aggiungi').first);
      await settle();
      await tester.tap(find.text('Acquisti').last);
      await settle();
      await tester.tap(find.text('Scansiona scontrino'));
      await settle();
      await tester.tap(find.text('Galleria'));
      await settle(
        until: () => tester
            .widgetList<EditableText>(find.byType(EditableText))
            .any((EditableText t) => t.controller.text.contains('${i + 1},50')),
      );
      await tester.ensureVisible(find.text('Salva'));
      await settle();
      await tester.tap(find.text('Salva'));
      await settle(until: () => finance.transactions.length > i);

      expect(finance.transactions, hasLength(i + 1));
      expect(
        find.textContaining('${i + 1}.50').hitTestable(),
        findsWidgets,
        reason: 'receipt ${i + 1} must be on screen after saving',
      );
      // Announced only when the period on screen had to change.
      expect(
        find.textContaining('Salvato nel periodo'),
        i == 0 ? findsNothing : findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 4));
    }
  });
}
