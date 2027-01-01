import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/services/local_data_eraser.dart';
import 'package:diamond_aevum/core/services/native_security_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/features/settings/legal_screen.dart';
import 'package:diamond_aevum/features/settings/settings_tab.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final TestDefaultBinaryMessenger messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const MethodChannel security = MethodChannel('diamond_aevum/security');
  final Map<String, String> keychain = <String, String>{};

  setUp(() {
    keychain.clear();
    NativeSecurityService.secureStorageEnabledInTests = true;
    messenger.setMockMethodCallHandler(security, (MethodCall call) async {
      final Object? args = call.arguments;
      final String? key = args is Map ? args['key'] as String? : null;
      switch (call.method) {
        case 'readSecureValue':
          return keychain[key];
        case 'writeSecureValue':
          keychain[key!] = (args! as Map<Object?, Object?>)['value']! as String;
          return true;
        case 'deleteSecureValue':
          keychain.remove(key);
          return true;
      }
      return null;
    });
  });

  tearDown(() {
    NativeSecurityService.secureStorageEnabledInTests = false;
    messenger.setMockMethodCallHandler(security, null);
  });

  Future<(AppSettingsController, FinanceController)> filledApp() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AppSettingsController settings = AppSettingsController();
    final FinanceController finance = FinanceController();
    await settings.load();
    await finance.load();
    await settings.updateProfile(firstName: 'Test', email: 't@example.com');
    await settings.setPasscode('123456');
    await settings.setGeminiApiKey('test-key');
    await settings.acceptGeminiPrivacyConsent();
    await settings.setLocaleCode('en');
    await settings.completeOnboarding();
    await finance.seedDebugSampleData(paydayDay: 15, estimatedIncome: 1500);
    await finance.addCategory(
      name: 'Custom',
      kind: TransactionKind.expense,
      iconKey: 'shopping',
      colorValue: 0xFF000000,
    );
    return (settings, finance);
  }

  Future<void> expectErased(
    AppSettingsController settings,
    FinanceController finance,
  ) async {
    expect(settings.onboardingCompleted, isFalse);
    expect(settings.firstName, isEmpty);
    expect(settings.email, isEmpty);
    expect(settings.hasPasscode, isFalse);
    expect(settings.passcodeLength, 4);
    expect(settings.hasGeminiApiKey, isFalse);
    expect(settings.geminiPrivacyConsentAccepted, isFalse);
    expect(finance.transactions, isEmpty);
    expect(finance.events, isEmpty);
    expect(finance.categoryBudgets, isEmpty);
    expect(finance.categories.length, FinanceCategory.defaults().length);
    expect(keychain, isEmpty);
    expect((await SharedPreferences.getInstance()).getKeys(), isEmpty);
  }

  test('erasing removes preferences, finances, and secrets', () async {
    final (AppSettingsController settings, FinanceController finance) =
        await filledApp();
    expect(finance.transactions, isNotEmpty);
    expect(keychain, hasLength(2));
    await LocalDataEraser.eraseAll(settings: settings, finance: finance);
    await expectErased(settings, finance);
  });

  test('erasing deletes only files owned by the app', () async {
    final Directory dir = await Directory.systemTemp.createTemp('da_erase_');
    addTearDown(() => dir.delete(recursive: true));
    for (final String name in <String>[
      'diamond_aevum_avatar_1.png',
      'picked_avatar_2.img',
      'camera_photos/a.jpg',
      'updates/b.apk',
      'diamond_aevum_export.csv',
      'other/keep.txt',
    ]) {
      await File('${dir.path}/$name').create(recursive: true);
    }
    await LocalDataEraser.deleteOwnedFiles(dir);
    final Set<String> left = dir
        .listSync()
        .map((FileSystemEntity e) =>
            e.uri.pathSegments.lastWhere((String s) => s.isNotEmpty))
        .toSet();
    expect(left, <String>{'diamond_aevum_export.csv', 'other'});
  });

  testWidgets('Delete all data needs two confirmations and the passcode',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final (AppSettingsController settings, FinanceController finance) =
        await filledApp();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: SettingsTab(settings: settings, finance: finance),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'danger zone');
    await tester.pumpAndSettle();
    expect(find.textContaining('Delete all data'), findsOneWidget);
    expect(find.textContaining('Export data'), findsNothing);

    Future<void> openErase() async {
      await tester.tap(find.textContaining('Delete all data').first);
      await tester.pumpAndSettle();
      expect(find.text('Delete all data?'), findsOneWidget);
    }

    await openErase();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(finance.transactions, isNotEmpty);

    await openErase();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Enter passcode to delete data'), findsOneWidget);
    for (final String digit in '123456'.split('')) {
      await tester.tap(find.text(digit));
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.text('This cannot be undone'), findsOneWidget);
    expect(finance.transactions, isNotEmpty);
    await tester.tap(find.text('Delete everything'));
    // Each platform-channel reply needs real async time, then a pump to resume.
    for (int i = 0; i < 50 && settings.onboardingCompleted; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      await tester.pump();
    }
    await tester.pumpAndSettle();
    await expectErased(settings, finance);
  });

  for (final String code in <String>['en', 'it', 'es']) {
    testWidgets('Legal notes fit a small screen with large text ($code)',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final AppLocalizations l10n =
          lookupAppLocalizations(Locale(code));
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(code),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (BuildContext context, Widget? child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.6)),
            child: child!,
          ),
          home: const PrivacyScreen(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.privacyRowTitle), findsOneWidget);
      await tester.scrollUntilVisible(find.text(l10n.legalContactLink), 300);
      expect(tester.takeException(), isNull);
    });
  }
}
