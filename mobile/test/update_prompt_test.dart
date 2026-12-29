import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:diamond_aevum/core/services/update_check_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const MethodChannel channel = MethodChannel('diamond_aevum/alerts');

  Future<List<MethodCall>> prompt(
    WidgetTester tester, {
    required bool nativeWorks,
  }) async {
    final List<MethodCall> calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel,
        (MethodCall call) async {
      calls.add(call);
      return nativeWorks;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null),
    );
    final AppSettingsController settings = AppSettingsController();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        theme: ThemeData(brightness: Brightness.dark),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => UpdateCheckService.showUpdatePrompt(
              context,
              settings,
              remoteInfo: const RemoteVersionInfo(
                version: '9.9.9',
                buildNumber: 999,
                changelogByLang: <String, List<String>>{
                  'it': <String>['Novità di prova'],
                },
              ),
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    return calls;
  }

  testWidgets(
    'the iPhone shows the system alert, in the theme of the app',
    (WidgetTester tester) async {
      final List<MethodCall> calls = await prompt(tester, nativeWorks: true);
      final Map<Object?, Object?> args =
          calls.single.arguments as Map<Object?, Object?>;
      expect(args['title'], 'Aggiornamento disponibile (v9.9.9)');
      expect(args['message'], contains('• Novità di prova'));
      expect(args['dark'], isTrue);
      expect(find.byType(CupertinoAlertDialog), findsNothing);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );

  testWidgets(
    'the update is still announced if the system alert cannot open',
    (WidgetTester tester) async {
      await prompt(tester, nativeWorks: false);
      expect(find.byType(CupertinoAlertDialog), findsOneWidget);
      expect(find.textContaining('Novità di prova'), findsOneWidget);
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(find.byType(CupertinoAlertDialog), findsNothing);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );
}
