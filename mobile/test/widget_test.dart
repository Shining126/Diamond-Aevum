import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:diamond_aevum/app/diamond_aevum_app.dart';
import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/utils/payday_cycle.dart';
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

  testWidgets(
    'v0.0.4+6 wizard, notification primer, Budget screen, PRO section, 6+6 themes, and all tabs',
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

      // Welcome: nessun pulsante Salta / Skip!
      expect(find.text('Salta'), findsNothing);
      expect(find.text('Skip'), findsNothing);
      expect(find.textContaining('V0.0.4'), findsOneWidget);

      await tester.tap(find.text('Inizia configurazione'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 01: Nome e cognome obbligatori (non avanza se vuoti)
      expect(find.text('Come ti chiami?'), findsOneWidget);
      await tester.tap(find.text('Continua'));
      await tester.pump();
      expect(find.text('Come ti chiami?'), findsOneWidget);

      await tester.enterText(find.byType(TextField).at(0), 'Stefano');
      await tester.enterText(find.byType(TextField).at(1), 'Rossi');
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 02: Sesso obbligatorio
      expect(find.text('Come ti identifichi?'), findsOneWidget);
      await tester.tap(find.text('Continua'));
      await tester.pump();
      expect(find.text('Come ti identifichi?'), findsOneWidget);

      await tester.tap(find.text('Uomo'));
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 03: Data di nascita obbligatoria
      expect(find.text('Quando sei nato?'), findsOneWidget);
      await tester.tap(find.text('Continua'));
      await tester.pump();
      expect(find.text('Quando sei nato?'), findsOneWidget);

      await tester.tap(find.text('Seleziona data'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 04: Email valida obbligatoria
      expect(find.text('Qual è la tua email?'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'non-valida');
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      expect(find.text('Qual è la tua email?'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'stefano@example.com');
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 05: Entrate & stipendio stimato > 0 obbligatorio tramite slider
      expect(find.text('Entrate e stipendio'), findsOneWidget);
      expect(find.byType(Slider), findsOneWidget);
      await tester.tap(find.text('Continua'));
      await tester.pump();
      expect(find.text('Entrate e stipendio'), findsOneWidget);

      await tester.ensureVisible(find.byType(Slider));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(Slider));
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 06: Giorno dello stipendio (griglia 1–31 obbligatoria)
      expect(find.text('Quando arriva lo stipendio?'), findsOneWidget);
      await tester.tap(find.text('Continua'));
      await tester.pump();
      expect(find.text('Quando arriva lo stipendio?'), findsOneWidget);

      await tester.tap(find.text('15'));
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 07: Spese principali (almeno una categoria obbligatoria)
      expect(find.text('In cosa spendi di più?'), findsOneWidget);
      await tester.tap(find.text('Continua'));
      await tester.pump();
      expect(find.text('In cosa spendi di più?'), findsOneWidget);

      await tester.tap(find.text('Svago'));
      await tester.pump();
      await tester.tap(find.text('Continua'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Step 08: Aspetto -> Schermata pre-permesso Notifiche -> Entra nell'app
      expect(find.text('Scegli la luminosità'), findsOneWidget);
      await tester.tap(find.text('Entra in Diamond-Aevum'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));

      // Schermata Notifiche con pulsante di attivazione nativo
      expect(find.text('Resta sempre aggiornato'), findsOneWidget);
      expect(find.text('Attiva notifiche'), findsOneWidget);
      await tester.ensureVisible(find.text('Attiva notifiche'));
      await tester.pump();
      await tester.tap(find.text('Attiva notifiche'));
      await tester.pumpAndSettle();
      expect(requestedNativeNotificationPrompt, isTrue);

      // Portafoglio vuoto dopo il wizard! Home mostra Disponibilità senza confronto mese scorso né bottoni rapidi
      expect(finance.transactions, isEmpty);
      expect(find.text('DISPONIBILITÀ'), findsOneWidget);
      expect(find.text('Rispetto al mese scorso'), findsNothing);
      expect(find.text('Spesa'), findsNothing);

      // Finanza -> grafico a colonne
      await tester.tap(find.text('Finanza'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.byType(CycleColumnChart), findsOneWidget);

      // Grafico -> 3 schede (Entrambi | Uscite | Entrate) + pulsante Budget
      await tester.tap(find.text('Grafico'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Entrambi'), findsOneWidget);
      expect(find.text('Uscite'), findsOneWidget);
      expect(find.text('Entrate'), findsOneWidget);
      expect(find.text('Budget'), findsOneWidget);

      // Impostazioni -> Finanze, PRO, Account del calendario, Temi 6+6, Autorizzazioni, Avanzate, Info & cambio lingua
      await tester.tap(find.text('Impostazioni'));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('FINANZE'), findsOneWidget);
      expect(find.text('Carica dati di test'), findsNothing);
      await tester.drag(find.byType(ListView).last, const Offset(0, -420));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('PRO'), findsOneWidget);
      expect(find.text('Scansione scontrini AI'), findsOneWidget);
      expect(find.text('Account del calendario'), findsOneWidget);
      await tester.drag(find.byType(ListView).last, const Offset(0, -520));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Temi chiari'), findsOneWidget);
      expect(find.text('Classic White'), findsOneWidget);
      await tester.drag(find.byType(ListView).last, const Offset(0, -450));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Temi scuri'), findsOneWidget);
      expect(find.text('Classic Dark'), findsOneWidget);
      await tester.drag(find.byType(ListView).last, const Offset(0, -520));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Fotocamera'), findsOneWidget);
      expect(find.text('Galleria'), findsOneWidget);
      await tester.drag(find.byType(ListView).last, const Offset(0, -520));
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Aggiornamenti app'), findsOneWidget);
      expect(find.text('Apache 2.0'), findsOneWidget);

      await settings.setDebugMode(true);
      await tester.pump(const Duration(milliseconds: 150));
      await tester.drag(find.byType(ListView).last, const Offset(0, -350));
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.text('Carica dati di test'), findsOneWidget);

      await settings.setLocaleCode('en');
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Finance'), findsOneWidget);
      expect(find.text('Load test data'), findsOneWidget);
    },
  );
}
