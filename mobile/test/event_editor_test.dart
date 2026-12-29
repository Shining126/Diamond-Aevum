import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/services/native_calendar_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/features/calendar/widgets/checklist_tile.dart';
import 'package:diamond_aevum/features/calendar/widgets/event_editor_sheet.dart';
import 'package:diamond_aevum/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const MethodChannel channel = MethodChannel('diamond_aevum/calendar');
  final DateTime day = DateTime(2026, 12, 30);

  late AppSettingsController settings;
  late FinanceController finance;
  late List<MethodCall> calls;
  late bool granted;
  late bool grantOnRequest;
  late List<Map<String, Object>> calendars;
  late String? createdId;
  late bool updateResult;

  List<MethodCall> callsTo(String method) =>
      calls.where((MethodCall c) => c.method == method).toList();

  setUp(() {
    calls = <MethodCall>[];
    granted = false;
    grantOnRequest = true;
    createdId = '77';
    updateResult = true;
    calendars = <Map<String, Object>>[
      <String, Object>{'id': '1', 'name': 'Festività', 'isWritable': false},
      <String, Object>{'id': '2', 'name': 'Lavoro', 'isWritable': true},
      <String, Object>{
        'id': '3',
        'name': 'Personale',
        'isWritable': true,
        'isPrimary': true,
      },
    ];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall call) async {
      calls.add(call);
      return switch (call.method) {
        'getPermissionStatus' => granted,
        'requestPermission' => granted = granted || grantOnRequest,
        'listCalendars' => calendars,
        'getEvents' => <Object>[],
        'createEvent' => createdId,
        'updateEvent' => updateResult,
        _ => null,
      };
    });
  });
  tearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null),
  );

  Future<void> open(
    WidgetTester tester, {
    Map<String, Object> prefs = const <String, Object>{},
    String? localTitle,
    DeviceCalendarEvent? native,
    List<ChecklistItem> items = const <ChecklistItem>[],
  }) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(prefs);
    settings = AppSettingsController();
    finance = FinanceController();
    await settings.load();
    await finance.load();
    await DeviceCalendarStore.instance.refresh(syncEnabled: false);
    CalendarEvent? local;
    if (localTitle != null) {
      await finance.addEvent(
        title: localTitle,
        date: day,
        timeLabel: items.isEmpty ? '09:30' : '',
        items: items,
      );
      local = finance.eventsOnDate(day).single;
    }
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (BuildContext context) => TextButton(
            onPressed: () => showEventEditorSheet(
              context: context,
              settings: settings,
              finance: finance,
              initialDate: day,
              existing: local,
              existingNative: native,
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
  }

  Future<void> save(WidgetTester tester, [String? title]) async {
    if (title != null) {
      await tester.enterText(find.byType(TextField).first, title);
      await tester.pump();
    }
    await tester.ensureVisible(find.text('Salva'));
    await tester.tap(find.text('Salva'));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3)); // toast
    await tester.pumpAndSettle();
  }

  testWidgets('an event goes to the main phone calendar with its alert', (
    WidgetTester tester,
  ) async {
    await open(tester);
    await save(tester, 'Dentista');

    final Map<Object?, Object?> args =
        callsTo('createEvent').single.arguments as Map<Object?, Object?>;
    expect(args['calendarId'], '3');
    expect(args['title'], 'Dentista');
    expect(args['allDay'], true);
    expect(args['startMs'], DateTime.utc(2026, 12, 30).millisecondsSinceEpoch);
    expect(args['reminderMinutes'], 900);
    expect(finance.eventsOnDate(day), isEmpty, reason: 'no duplicate in app');
    expect(settings.calendarSyncEnabled, isTrue);
    expect(find.text('Salva'), findsNothing);
  });

  testWidgets('a checklist item stays in the app and is remembered', (
    WidgetTester tester,
  ) async {
    await open(tester);
    await tester.tap(find.text('Checklist'));
    await tester.pumpAndSettle();
    expect(find.text('Avviso'), findsNothing);
    await save(tester, 'Comprare il latte');

    expect(callsTo('requestPermission'), isEmpty);
    expect(callsTo('createEvent'), isEmpty);
    expect(finance.eventsOnDate(day).single.title, 'Comprare il latte');
    expect(settings.newEntryOnDevice, isFalse);
  });

  testWidgets('a checklist takes several items and no time', (
    WidgetTester tester,
  ) async {
    await open(tester);
    await tester.tap(find.text('Checklist'));
    await tester.pumpAndSettle();
    expect(find.text('Nuova checklist'), findsOneWidget);
    expect(find.textContaining('Orario'), findsNothing);

    // Enter opens the next line; the button does the same.
    await tester.enterText(find.byType(TextField).at(1), 'Latte');
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(2), 'Pane');
    await tester.ensureVisible(find.text('Aggiungi voce'));
    await tester.tap(find.text('Aggiungi voce'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(3), 'Errore');
    await tester.pump();
    await tester.ensureVisible(find.byTooltip('Elimina').at(2));
    await tester.tap(find.byTooltip('Elimina').at(2));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Aggiungi voce'));
    await tester.pumpAndSettle();
    await save(tester, 'Spesa');

    final CalendarEvent saved = finance.eventsOnDate(day).single;
    expect(saved.title, 'Spesa');
    expect(
      saved.items.map((ChecklistItem i) => i.text),
      <String>['Latte', 'Pane'],
      reason: 'empty lines are dropped',
    );
    expect(saved.timeLabel, isEmpty);
  });

  testWidgets('a time chosen for an event does not end up in a checklist', (
    WidgetTester tester,
  ) async {
    await open(tester);
    await tester.tap(find.textContaining('Orario'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Checklist'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Orario'), findsNothing);
    await save(tester, 'Spesa');
    expect(finance.eventsOnDate(day).single.timeLabel, isEmpty);
  });

  testWidgets('editing keeps ticks, and old times until removed', (
    WidgetTester tester,
  ) async {
    await open(
      tester,
      localTitle: 'Spesa',
      items: const <ChecklistItem>[
        ChecklistItem('Latte', done: true),
        ChecklistItem('Pane'),
      ],
    );
    expect(find.text('Modifica checklist'), findsOneWidget);
    await save(tester, 'Spesa grande');
    CalendarEvent saved = finance.eventsOnDate(day).single;
    expect(saved.items.first.done, isTrue);
    expect(saved.completed, isFalse);

    await open(tester, localTitle: 'Vecchia');
    expect(find.text('09:30'), findsOneWidget);
    await save(tester);
    saved = finance.eventsOnDate(day).single;
    expect(saved.timeLabel, '09:30');
  });

  testWidgets('items follow a checklist turned into an event', (
    WidgetTester tester,
  ) async {
    await open(
      tester,
      localTitle: 'Spesa',
      items: const <ChecklistItem>[ChecklistItem('Latte'), ChecklistItem('Pane')],
    );
    await tester.tap(find.text('Evento'));
    await tester.pumpAndSettle();
    await save(tester);
    final Map<Object?, Object?> args =
        callsTo('createEvent').single.arguments as Map<Object?, Object?>;
    expect(args['notes'], '• Latte\n• Pane');
  });

  testWidgets('only the items are ticked, not the name of the list', (
    WidgetTester tester,
  ) async {
    final List<int> ticked = <int>[];
    int whole = 0;
    Future<void> show(CalendarEvent event) => tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: ChecklistTile(
                event: event,
                onToggle: () => whole++,
                onToggleItem: ticked.add,
                onEdit: () {},
                onDelete: () {},
              ),
            ),
          ),
        );
    final CalendarEvent list = CalendarEvent(
      id: 'a',
      title: 'Spesa',
      date: day,
    ).withItems(const <ChecklistItem>[ChecklistItem('Latte', done: true)]);
    await show(list);
    expect(list.completed, isTrue);
    expect(find.byType(ChecklistCircle), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('Spesa')).style?.decoration,
      isNull,
    );
    await tester.tap(find.text('Spesa'));
    await tester.tap(find.text('Latte'));
    expect(whole, 0);
    expect(ticked, <int>[0]);

    await show(CalendarEvent(id: 'b', title: 'Vecchia', date: day));
    await tester.tap(find.text('Vecchia'));
    expect(whole, 1);
  });

  test('ticking every item completes the checklist, also after a restart',
      () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final FinanceController f = FinanceController();
    await f.load();
    await f.addEvent(
      title: 'Spesa',
      date: day,
      items: const <ChecklistItem>[ChecklistItem('Latte'), ChecklistItem('Pane')],
    );
    final String id = f.eventsOnDate(day).single.id;
    await f.toggleEventItem(id, 0);
    expect(f.eventsOnDate(day).single.progressLabel, '1/2');
    expect(f.eventsOnDate(day).single.completed, isFalse);
    await f.toggleEventItem(id, 1);

    final FinanceController again = FinanceController();
    await again.load();
    expect(again.eventsOnDate(day).single.completed, isTrue);
    await again.toggleEventItem(id, 0);
    expect(again.eventsOnDate(day).single.completed, isFalse);
  });

  testWidgets('without permission nothing is lost or saved elsewhere', (
    WidgetTester tester,
  ) async {
    grantOnRequest = false;
    await open(tester);
    await save(tester, 'Dentista');
    expect(find.textContaining('serve il permesso'), findsOneWidget);
    expect(find.text('Dentista'), findsOneWidget);
    expect(finance.eventsOnDate(day), isEmpty);

    // Still possible to save it as a checklist item.
    await tester.tap(find.text('Checklist'));
    await tester.pumpAndSettle();
    await save(tester);
    expect(finance.eventsOnDate(day).single.title, 'Dentista');
  });

  testWidgets('a phone without calendars says so', (WidgetTester tester) async {
    calendars = <Map<String, Object>>[];
    await open(tester);
    await save(tester, 'Dentista');
    expect(find.textContaining('Nessun calendario trovato'), findsOneWidget);
  });

  testWidgets('a refused event keeps the sheet open', (
    WidgetTester tester,
  ) async {
    createdId = null;
    await open(tester);
    await save(tester, 'Dentista');
    expect(find.textContaining('non ha accettato'), findsOneWidget);
  });

  testWidgets('a calendar hidden in the app becomes visible when used', (
    WidgetTester tester,
  ) async {
    await open(
      tester,
      prefs: <String, Object>{
        'calendar_selected_ids_v1': <String>['1'],
      },
    );
    await save(tester, 'Dentista');
    expect(settings.selectedCalendarIds, <String>['1', '3']);
  });

  testWidgets('a checklist item can become an event', (
    WidgetTester tester,
  ) async {
    await open(tester, localTitle: 'Bolletta');
    await tester.tap(find.text('Evento'));
    await tester.pumpAndSettle();
    expect(find.text('30 min prima'), findsOneWidget);
    await save(tester);
    final Map<Object?, Object?> args =
        callsTo('createEvent').single.arguments as Map<Object?, Object?>;
    expect(args['allDay'], false);
    expect(
      args['startMs'],
      DateTime(2026, 12, 30, 9, 30).millisecondsSinceEpoch,
    );
    expect(finance.eventsOnDate(day), isEmpty);
  });

  testWidgets('editing a phone event keeps its length', (
    WidgetTester tester,
  ) async {
    granted = true;
    final DateTime start = DateTime(2026, 12, 30, 15);
    await open(
      tester,
      native: DeviceCalendarEvent(
        eventId: '5',
        calendarId: '3',
        calendarName: 'Personale',
        calendarColorValue: 0xFF3B82F6,
        title: 'Riunione',
        start: start,
        end: start.add(const Duration(minutes: 150)),
        allDay: false,
        isWritable: true,
      ),
    );
    expect(find.text('Checklist'), findsNothing);
    await save(tester, 'Riunione lunga');
    final Map<Object?, Object?> args =
        callsTo('updateEvent').single.arguments as Map<Object?, Object?>;
    expect(
      (args['endMs']! as int) - (args['startMs']! as int),
      const Duration(minutes: 150).inMilliseconds,
    );
  });

  test('all-day length survives daylight saving time', () {
    DeviceCalendarEvent event(DateTime a, DateTime b) =>
        DeviceCalendarEvent.fromMap(<Object?, Object?>{
          'eventId': '1',
          'title': 'x',
          'allDay': true,
          'startMs': a.millisecondsSinceEpoch,
          'endMs': b.millisecondsSinceEpoch,
        });
    expect(
      event(DateTime.utc(2026, 3, 29), DateTime.utc(2026, 3, 30)).duration,
      const Duration(days: 1),
    );
    expect(
      event(DateTime.utc(2026, 10, 24), DateTime.utc(2026, 10, 27)).duration,
      const Duration(days: 3),
    );
  });
}
