import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/features/calendar/calendar_tab.dart';
import 'package:diamond_aevum/features/calendar/widgets/calendar_year_grid.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('a transaction of last August is reached from the year view', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AppSettingsController s = AppSettingsController();
    final FinanceController f = FinanceController();
    await s.load();
    await f.load();
    final int lastYear = DateTime.now().year - 1;
    await f.addTransaction(
      kind: TransactionKind.expense,
      categoryId: f.categories
          .firstWhere((FinanceCategory c) => c.kind == TransactionKind.expense)
          .id,
      amount: 42,
      date: DateTime(lastYear, 8, 17),
      note: 'Traghetto',
    );
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: CalendarTab(settings: s, finance: f)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(CalendarYearGrid), findsNothing);

    await tester.tap(find.text('Anno'));
    await tester.pumpAndSettle();
    expect(find.text('Dic'), findsOneWidget);
    await tester.tap(find.byType(IconButton).first);
    await tester.pumpAndSettle();
    final CalendarYearGrid grid = tester.widget(find.byType(CalendarYearGrid));
    expect(grid.year, lastYear);
    expect(grid.transactionDays, <DateTime>{DateTime(lastYear, 8, 17)});

    await tester.tap(find.text('Ago'));
    await tester.pumpAndSettle();
    expect(find.byType(CalendarYearGrid), findsNothing);
    expect(find.text('agosto $lastYear'), findsWidgets);
    await tester.tap(find.text('17'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Traghetto'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Traghetto'), findsOneWidget);
  });
}
