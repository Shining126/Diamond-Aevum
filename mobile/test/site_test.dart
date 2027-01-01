import 'package:diamond_aevum/app/diamond_aevum_app.dart';
import 'package:diamond_aevum/core/services/site_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/theme/app_theme.dart';
import 'package:diamond_aevum/features/settings/feedback_screen.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final AppLocalizations l10n = lookupAppLocalizations(const Locale('it'));
  final List<(Uri, Map<String, Object>)> sent = <(Uri, Map<String, Object>)>[];
  int answer = 201;

  setUp(() {
    sent.clear();
    answer = 201;
    SiteService.countsUsage = true;
    SiteService.post = (Uri uri, Map<String, Object> body) async {
      sent.add((uri, body));
      return answer;
    };
  });

  Future<AppSettingsController> load(Map<String, Object> prefs) async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'app_locale_code': 'it',
      'first_launch_intro_seen_v1': true,
      ...prefs,
    });
    final AppSettingsController s = AppSettingsController();
    await s.load();
    return s;
  }

  group('active users', () {
    test('nothing is sent without a yes', () async {
      final AppSettingsController s =
          await load(<String, Object>{'onboarding_completed_v3': true});
      await SiteService.countUsage(s);
      await s.setUsageCounting(false);
      await SiteService.countUsage(s);
      expect(sent, isEmpty);
    });

    test('nothing is sent before the end of the setup', () async {
      final AppSettingsController s = await load(<String, Object>{});
      await s.setUsageCounting(true);
      await SiteService.countUsage(s);
      expect(sent, isEmpty);
    });

    test('once a day, new only the first time, with nothing else', () async {
      AppSettingsController s = await load(<String, Object>{
        'onboarding_completed_v3': true,
        'usage_install_id_v1': 'written by a trial version',
      });
      await s.setUsageCounting(true);
      final DateTime day = DateTime(2027, 1, 1, 9);
      await Future.wait(<Future<void>>[
        SiteService.countUsage(s, now: day),
        SiteService.countUsage(s, now: day),
      ]);
      expect(sent, hasLength(1));
      expect(
        sent.single.$1.toString(),
        'https://portfolio.stefanopislaru.com/api/usage',
      );
      expect(sent.single.$2, <String, Object>{
        'product': 'diamond-aevum',
        'first': true,
      });

      s = AppSettingsController();
      await s.load();
      await SiteService.countUsage(s, now: DateTime(2027, 1, 1, 23));
      // A change of mind does not count the same day again.
      await s.setUsageCounting(false);
      await s.setUsageCounting(true);
      await SiteService.countUsage(s, now: DateTime(2027, 1, 1, 23));
      expect(sent, hasLength(1));
      await SiteService.countUsage(s, now: DateTime(2027, 1, 2));
      expect(sent, hasLength(2));
      expect(sent[1].$2['first'], isFalse);
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      expect(prefs.containsKey('usage_install_id_v1'), isFalse);
    });

    test('a failure is retried, still as the first time', () async {
      final AppSettingsController s =
          await load(<String, Object>{'onboarding_completed_v3': true});
      await s.setUsageCounting(true);
      answer = -1;
      await SiteService.countUsage(s);
      answer = 201;
      await SiteService.countUsage(s);
      expect(sent, hasLength(2));
      expect(sent[1].$2['first'], isTrue);
    });

    testWidgets('who already uses the app is asked only once', (
      WidgetTester tester,
    ) async {
      final AppSettingsController s = await load(<String, Object>{
        'onboarding_completed_v3': true,
        'notification_prompt_dismissed_forever_v1': true,
      });
      final FinanceController f = FinanceController();
      await f.load();
      await tester.pumpWidget(
        DiamondAevumApp(settingsController: s, financeController: f),
      );
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(l10n.usageStepTitle), findsOneWidget);
      expect(sent, isEmpty);
      await tester.tap(find.text(l10n.usageAccept));
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(l10n.usageStepTitle), findsNothing);
      expect(sent, hasLength(1));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  });

  group('feedback', () {
    Future<void> open(WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          theme: AppTheme.light,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const FeedbackScreen(),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> send(WidgetTester tester) async {
      await tester.tap(find.text(l10n.feedbackSend));
      await tester.pumpAndSettle();
    }

    testWidgets('an empty message or a wrong email are not sent', (
      WidgetTester tester,
    ) async {
      await open(tester);
      await tester.scrollUntilVisible(
        find.text('app@stefanopislaru.com'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await send(tester);
      await tester.enterText(find.byType(TextField).first, 'Ciao');
      await tester.enterText(find.byType(TextField).last, 'anna@');
      await tester.pump();
      await send(tester);
      expect(find.text(l10n.feedbackErrorEmail), findsOneWidget);
      expect(sent, isEmpty);
    });

    testWidgets('the text stays after a failure, then it is sent', (
      WidgetTester tester,
    ) async {
      await open(tester);
      await tester.enterText(find.byType(TextField).first, ' Ciao ');
      await tester.pump();
      answer = -1;
      await send(tester);
      expect(find.text(l10n.feedbackErrorFailed), findsOneWidget);
      expect(find.text(' Ciao '), findsOneWidget);
      answer = 429;
      await send(tester);
      expect(find.text(l10n.feedbackErrorTooMany), findsOneWidget);
      answer = 201;
      await send(tester);
      expect(find.text(l10n.feedbackSentTitle), findsOneWidget);
      expect(sent.last.$1.path, '/api/feedback');
      expect(sent.last.$2['kind'], 'report');
      expect(sent.last.$2['message'], 'Ciao');
      expect(sent.last.$2['email'], '');
    });
  });
}
