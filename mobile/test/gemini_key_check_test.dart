import 'dart:async';

import 'package:diamond_aevum/core/services/gemini_receipt_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/widgets/stage_badge.dart';
import 'package:diamond_aevum/features/settings/widgets/ai_receipts_sheet.dart';
import 'package:diamond_aevum/features/settings/widgets/api_key_setup_screen.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const MethodChannel security = MethodChannel('diamond_aevum/security');
  late AppSettingsController settings;
  late List<String> tested;

  setUp(() {
    tested = <String>[];
    final Map<String, String> secrets = <String, String>{};
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(security, (MethodCall call) async {
      final Map<Object?, Object?> args =
          call.arguments as Map<Object?, Object?>? ?? <Object?, Object?>{};
      final String key = args['key'] as String? ?? '';
      switch (call.method) {
        case 'writeSecureValue':
          secrets[key] = args['value']! as String;
          return true;
        case 'readSecureValue':
          return secrets[key];
        case 'deleteSecureValue':
          secrets.remove(key);
          return true;
      }
      return null;
    });
  });
  tearDown(() {
    GeminiReceiptService.verifyKeyOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(security, null);
  });

  void answer(String? errorCode, [String? detail]) =>
      GeminiReceiptService.verifyKeyOverride = (String key) async {
        tested.add(key);
        return (errorCode: errorCode, detail: detail);
      };

  Future<void> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(<String, Object>{});
    settings = AppSettingsController();
    await settings.load();
    await settings.acceptGeminiPrivacyConsent();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => ApiKeySetupScreen(
                  settings: settings,
                  provider: ApiKeyProvider.gemini,
                ),
              ),
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), ' chiave-di-prova ');
    await tester.pump();
    await tester.tap(find.text('Salva'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Provo la chiave…'), findsOneWidget);
  }

  Future<void> finish(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  }

  testWidgets('a working key is saved and confirmed', (
    WidgetTester tester,
  ) async {
    answer(null);
    await open(tester);
    expect(settings.hasGeminiApiKey, isFalse, reason: 'not before the answer');
    await finish(tester);
    expect(tested, <String>['chiave-di-prova']);
    expect(find.text('La chiave funziona'), findsOneWidget);
    expect(settings.geminiApiKey, 'chiave-di-prova');
    await tester.tap(find.text('Fatto'));
    await tester.pumpAndSettle();
    expect(find.text('apri'), findsOneWidget);
  });

  testWidgets('a refused key is not saved and can be fixed', (
    WidgetTester tester,
  ) async {
    answer('invalid_key', 'API key not valid.');
    await open(tester);
    await finish(tester);
    expect(find.text('La chiave non funziona'), findsOneWidget);
    expect(find.text('Google: API key not valid.'), findsOneWidget);
    expect(settings.hasGeminiApiKey, isFalse);
    await tester.tap(find.text('Correggi la chiave'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('a key out of quota is valid', (WidgetTester tester) async {
    answer('quota');
    await open(tester);
    await finish(tester);
    expect(find.text('Chiave valida, limite raggiunto'), findsOneWidget);
    expect(settings.hasGeminiApiKey, isTrue);
  });

  testWidgets('offline: retry, or save without checking', (
    WidgetTester tester,
  ) async {
    answer('network', 'Failed host lookup');
    await open(tester);
    await finish(tester);
    expect(find.textContaining('Failed host lookup'), findsNothing);
    expect(settings.hasGeminiApiKey, isFalse);
    await tester.tap(find.text('Riprova'));
    await finish(tester);
    expect(tested.length, 2);
    await tester.tap(find.text('Salva senza verificare'));
    await finish(tester);
    expect(settings.hasGeminiApiKey, isTrue);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('an answer after cancelling is ignored', (
    WidgetTester tester,
  ) async {
    final Completer<({String? errorCode, String? detail})> late =
        Completer<({String? errorCode, String? detail})>();
    GeminiReceiptService.verifyKeyOverride = (_) => late.future;
    await open(tester);
    await tester.tap(find.text('Annulla'));
    await tester.pump();
    late.complete((errorCode: null, detail: null));
    await finish(tester);
    expect(settings.hasGeminiApiKey, isFalse);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('the setup wizard checks the key too', (
    WidgetTester tester,
  ) async {
    answer('invalid_key');
    SharedPreferences.setMockInitialValues(<String, Object>{});
    settings = AppSettingsController();
    await settings.load();
    await settings.acceptGeminiPrivacyConsent();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (BuildContext context) => TextButton(
            // What the receipts step of the wizard opens.
            onPressed: () => showAiReceiptsConfigScreen(
              context: context,
              settings: settings,
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gemini'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'chiave-errata');
    await tester.pump();
    await tester.tap(find.text('Salva'));
    await finish(tester);
    expect(find.text('La chiave non funziona'), findsOneWidget);
    expect(settings.hasGeminiApiKey, isFalse);
  });

  testWidgets('the BETA badge explains itself', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: StageBadge(debug: false)),
      ),
    );
    await tester.tap(find.text('BETA'));
    await tester.pumpAndSettle();
    expect(find.text('Versione beta'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: StageBadge(debug: true))),
    );
    expect(find.text('DEBUG'), findsOneWidget);
    expect(find.text('BETA'), findsNothing);
  });
}
