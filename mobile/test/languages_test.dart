import 'dart:convert';
import 'dart:io';

import 'package:diamond_aevum/app/diamond_aevum_app.dart';
import 'package:diamond_aevum/core/models/app_languages.dart';
import 'package:diamond_aevum/core/models/finance_view.dart';
import 'package:diamond_aevum/core/models/receipt_engine.dart';
import 'package:diamond_aevum/core/services/local_receipt_service.dart';
import 'package:diamond_aevum/core/services/native_file_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/theme/app_theme.dart';
import 'package:diamond_aevum/core/widgets/language_picker.dart';
import 'package:diamond_aevum/features/finance/widgets/transaction_editor_sheet.dart';
import 'package:diamond_aevum/features/home/widgets/payday_card.dart';
import 'package:diamond_aevum/features/notifications/notification_permission_screen.dart';
import 'package:diamond_aevum/features/onboarding/usage_count_screen.dart';
import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/models/recurring_payment.dart';
import 'package:diamond_aevum/features/recurring/recurring_screen.dart';
import 'package:diamond_aevum/features/settings/feedback_screen.dart';
import 'package:diamond_aevum/features/settings/help_screen.dart';
import 'package:diamond_aevum/features/settings/legal_screen.dart';
import 'package:diamond_aevum/features/settings/widgets/ai_receipts_sheet.dart';
import 'package:diamond_aevum/features/settings/widgets/api_key_setup_screen.dart';
import 'package:diamond_aevum/features/settings/widgets/data_import_screen.dart';
import 'package:diamond_aevum/features/settings/widgets/local_model_setup_screen.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Map<String, dynamic> _arb(String code) => jsonDecode(
      File('lib/l10n/app_$code.arb').readAsStringSync(),
    ) as Map<String, dynamic>;

Set<String> _placeholders(String text) => RegExp(r'\{(\w+)[,}]')
    .allMatches(text)
    .map((RegExpMatch m) => m.group(1)!)
    .toSet();

void main() {
  test('every language has all the texts, with the same placeholders', () {
    final Map<String, dynamic> en = _arb('en');
    final Set<String> keys =
        en.keys.where((String k) => !k.startsWith('@')).toSet();
    expect(
      AppLocalizations.supportedLocales.map((Locale l) => l.languageCode).toSet(),
      kAppLanguages.keys.toSet(),
    );
    for (final String code in kAppLanguages.keys) {
      final Map<String, dynamic> arb = _arb(code);
      expect(arb.keys.where((String k) => !k.startsWith('@')).toSet(), keys,
          reason: code);
      for (final String k in keys) {
        expect(_placeholders(arb[k] as String), _placeholders(en[k] as String),
            reason: '$code $k');
        expect((arb[k] as String).trim(), isNotEmpty, reason: '$code $k');
      }
    }
  });

  test('plurals', () {
    String count(String code, int n) =>
        lookupAppLocalizations(Locale(code)).homeCategoryUsage(n, 'x');
    expect(count('ru', 1), '1 операция · x');
    expect(count('ru', 3), '3 операции · x');
    expect(count('ru', 11), '11 операций · x');
    expect(count('ru', 21), '21 операция · x');
    expect(count('pl', 4), '4 transakcje · x');
    expect(count('pl', 12), '12 transakcji · x');
    expect(count('ro', 5), '5 tranzacții · x');
    expect(count('ro', 25), '25 de tranzacții · x');
  });

  test('a language is found by its own name, in Italian or in English', () {
    expect(searchLanguages('', 'it'), hasLength(13));
    expect(searchLanguages('rumeno', 'it'), <String>['ro']);
    expect(searchLanguages('romana', 'it'), <String>['ro']);
    expect(searchLanguages('РУСС', 'it'), <String>['ru']);
    expect(searchLanguages('german', 'it'), <String>['de']);
    expect(searchLanguages('klingon', 'it'), isEmpty);
  });

  group('on a small phone the texts fit', () {
    setUpAll(() async {
      // With the real font: the one of the tests is much wider.
      final FontLoader inter = FontLoader('Inter');
      for (final File f in Directory('assets/fonts')
          .listSync()
          .whereType<File>()
          .where((File f) => f.path.endsWith('.ttf'))) {
        inter.addFont(
          Future<ByteData>.value(ByteData.sublistView(f.readAsBytesSync())),
        );
      }
      await inter.load();
    });

    for (final String code in kAppLanguages.keys) {
      testWidgets(code, (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 740);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        SharedPreferences.setMockInitialValues(<String, Object>{
          'onboarding_completed_v3': true,
          'usage_counting_v1': false,
          'first_launch_intro_seen_v1': true,
          'app_locale_code': code,
          'payday_day': 27,
          'receipt_ocr_enabled_v1': true,
        });
        final AppSettingsController s = AppSettingsController();
        final FinanceController f = FinanceController();
        await s.load();
        await f.load();
        await s.setNotificationsEnabled(true);
        await s.setGeminiApiKey('g');
        await s.acceptGeminiPrivacyConsent();
        await s.setClaudeApiKey('c');
        await s.acceptClaudePrivacyConsent();
        await s.setChatGptApiKey('o');
        await s.acceptChatGptPrivacyConsent();
        await s.setLocalModel(const LocalModelConfig(
          address: '192.168.1.2:11434',
          model: 'qwen-vl',
        ));
        final AppLocalizations l10n = lookupAppLocalizations(Locale(code));

        Future<void> show(Widget screen) async {
          await tester.pumpWidget(
            MaterialApp(
              key: UniqueKey(),
              locale: Locale(code),
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: screen,
            ),
          );
          await tester.pumpAndSettle();
        }

        Future<void> scrollThrough() async {
          expect(tester.takeException(), isNull, reason: code);
          for (int i = 0; i < 12; i++) {
            final Finder list = find.byType(Scrollable).hitTestable();
            if (list.evaluate().isEmpty) return;
            await tester.drag(list.first, const Offset(0, -500));
            await tester.pump(const Duration(milliseconds: 400));
            expect(tester.takeException(), isNull, reason: code);
          }
        }

        await show(
          Scaffold(
            body: PaydayCard(
              settings: s,
              finance: f,
              now: DateTime(2027, 1, 27, 10),
            ),
          ),
        );
        expect(find.text(l10n.paydaySnoozeAction), findsOneWidget);

        for (final ApiKeyProvider p in ApiKeyProvider.values) {
          await show(ApiKeySetupScreen(settings: s, provider: p));
          await scrollThrough();
        }
        await show(LocalModelSetupScreen(settings: s));
        await show(const HelpScreen());
        await show(const PrivacyScreen());
        await scrollThrough();
        await show(const LegalScreen());
        await scrollThrough();
        await f.saveRecurring(
          RecurringPayment(
            id: 'rec_1',
            kind: TransactionKind.expense,
            categoryId: 'exp_home',
            amount: 1234.56,
            every: RepeatEvery.threeMonths,
            first: DateTime(2090, 12, 30),
          ),
        );
        await show(RecurringScreen(settings: s, finance: f));
        await tester.tap(find.text(l10n.catExpHome));
        await tester.pumpAndSettle();
        await scrollThrough();
        await show(const FeedbackScreen());
        await scrollThrough();
        await show(UsageCountScreen(settings: s));
        await scrollThrough();
        await s.setNotificationsEnabled(true);
        await tester.pumpWidget(
          MaterialApp(
            key: UniqueKey(),
            locale: Locale(code),
            theme: AppTheme.light,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: NotificationPermissionScreen(settings: s, isModal: true),
          ),
        );
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull, reason: '$code notifications');
        await scrollThrough();

        Widget opener(void Function(BuildContext c) open) => Builder(
              builder: (BuildContext c) => Center(
                child: TextButton(
                  onPressed: () => open(c),
                  child: const Text('apri'),
                ),
              ),
            );
        for (final Widget screen in <Widget>[
          opener((BuildContext c) =>
              showLanguagePicker(context: c, settings: s)),
          opener((BuildContext c) => showTransactionEditorSheet(
                context: c,
                finance: f,
                settings: s,
                currencySymbol: '€',
              )),
          opener((BuildContext c) =>
              showAiReceiptsConfigSheet(context: c, settings: s)),
        ]) {
          await show(Scaffold(body: screen));
          await tester.tap(find.text('apri'));
          await tester.pumpAndSettle();
          await scrollThrough();
        }
        expect(s.readyReceiptEngines, ReceiptScanEngine.values);

        // The import, up to the summary.
        await tester.pumpWidget(const SizedBox());
        await tester.runAsync(() async {
          await tester.pumpWidget(
            MaterialApp(
              locale: Locale(code),
              theme: AppTheme.light,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: DataImportScreen(
                file: PickedFilePayload(
                  name: 'registro.csv',
                  bytes: Uint8List.fromList(utf8.encode(
                    'Date,Amount,Category,Note,Currency\n'
                    '03/04/2026,-12.50,Qualcosa di nuovo,a,EUR\n'
                    '05/04/2026,-3.50,Qualcosa di nuovo,b,USD\n'
                    '06/04/2026,1500,Altro ancora,c,EUR\n',
                  )),
                ),
                finance: f,
                settings: s,
              ),
            ),
          );
          for (int i = 0;
              i < 100 && find.text(l10n.importAction).evaluate().isEmpty;
              i++) {
            await Future<void>.delayed(const Duration(milliseconds: 20));
            await tester.pump(const Duration(milliseconds: 50));
          }
        });
        await tester.pumpAndSettle();
        expect(find.text(l10n.importFoundTitle(2)), findsOneWidget);
        await scrollThrough();

        // The whole app, one tab after the other.
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(
          DiamondAevumApp(settingsController: s, financeController: f),
        );
        await tester.pump(const Duration(seconds: 1));
        final Finder notNow = find.text(l10n.notificationsLaterButton);
        if (notNow.evaluate().isNotEmpty) {
          await tester.tap(notNow);
          await tester.pump(const Duration(seconds: 1));
        }
        for (final String tab in <String>[
          l10n.navFinance,
          l10n.navBudget,
          l10n.navCalendar,
          l10n.navSettings,
        ]) {
          await tester.tap(find.text(tab).last, warnIfMissed: false);
          await tester.pump(const Duration(seconds: 1));
          expect(tester.takeException(), isNull, reason: '$code $tab');
          if (tab == l10n.navFinance) {
            await tester.tap(find.byTooltip(l10n.financeViewTitle));
            await tester.pump(const Duration(seconds: 1));
            expect(find.text(l10n.financeViewCompactSub), findsOneWidget);
            await tester.tap(find.text(l10n.financeViewCompactSub));
            await tester.pump(const Duration(seconds: 1));
            for (final FinanceView v in FinanceView.values) {
              await s.setFinanceView(v);
              await tester.pump(const Duration(seconds: 1));
              expect(tester.takeException(), isNull, reason: '$code $v');
            }
          }
          if (tab == l10n.navCalendar) {
            await tester.tap(find.text(l10n.calendarViewYear));
            await tester.pump(const Duration(seconds: 1));
            expect(tester.takeException(), isNull, reason: '$code year');
          }
        }
        await scrollThrough();
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 10));
      });

      testWidgets('$code, first setup', (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 740);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        SharedPreferences.setMockInitialValues(<String, Object>{
          'first_launch_intro_seen_v1': true,
          'app_locale_code': code,
        });
        final AppSettingsController s = AppSettingsController();
        final FinanceController f = FinanceController();
        await s.load();
        await f.load();
        await tester.pumpWidget(
          DiamondAevumApp(settingsController: s, financeController: f),
        );
        await tester.pump(const Duration(seconds: 1));
        final AppLocalizations l10n = lookupAppLocalizations(Locale(code));
        await tester.tap(find.text(l10n.wizardStart));
        await tester.pump(const Duration(seconds: 1));
        Future<void> next(String step, {String? label}) async {
          expect(tester.takeException(), isNull, reason: '$code $step');
          await tester.tap(find.text(label ?? l10n.commonContinue).last);
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 400));
          expect(tester.takeException(), isNull, reason: 'after $code $step');
        }

        await tester.enterText(find.byType(TextField).at(0), 'Anna');
        await tester.enterText(find.byType(TextField).at(1), 'Rossi');
        await tester.pump();
        await next('name');
        await tester.tap(find.text(l10n.wizardGenderMale));
        await tester.pump();
        await next('gender');
        await tester.tap(find.text(l10n.wizardBirthDateSelect));
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull, reason: '$code date picker');
        final BuildContext dialog =
            tester.element(find.byType(DatePickerDialog));
        await tester
            .tap(find.text(MaterialLocalizations.of(dialog).okButtonLabel));
        await tester.pump(const Duration(seconds: 1));
        await next('birthday');
        await tester.ensureVisible(find.byType(Slider));
        await tester.pump();
        await tester.tap(find.byType(Slider));
        await tester.pump();
        await next('income');
        await tester.tap(find.text('15'));
        await tester.pump();
        await next('payday');
        await tester.tap(find.text(l10n.catExpLeisure).last);
        await tester.pump();
        await next('spending');
        for (int i = 0; i < 3; i++) {
          await tester.pump(const Duration(seconds: 5));
          await tester.pump(const Duration(seconds: 1));
        }
        await next('receipts', label: l10n.notificationsLaterButton);
        await next('appearance');
        await next('active users', label: l10n.usageDecline);
        expect(s.usageCounting, isFalse);
        await next('passcode', label: l10n.wizardFinish);
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull, reason: '$code end');
        expect(s.onboardingCompleted, isTrue);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 10));
      });
    }
  });
}
