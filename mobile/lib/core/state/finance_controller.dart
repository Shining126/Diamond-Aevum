import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/finance_models.dart';
import '../models/recurring_payment.dart';
import '../utils/payday_cycle.dart';

/// Aggregated date-range bucket rendered by the column chart in the Finance tab.
@immutable
class CycleColumnBucket {
  const CycleColumnBucket({
    required this.start,
    required this.end,
    required this.income,
    required this.expense,
  });

  final DateTime start;
  final DateTime end;
  final double income;
  final double expense;
}

/// Persistent local store for customizable categories, financial transactions
/// (income & expenses), category budget limits, and local calendar events.
class FinanceController extends ChangeNotifier {
  static const String _keyCategories = 'finance_categories_v3';

  /// Set once the categories added in 0.4.4 have reached a saved list,
  /// so that deleting them later is respected.
  static const String _keyCategoriesUpdated = 'finance_categories_12_v1';
  static const String _keyTransactions = 'finance_transactions_v3';
  static const String _keyEvents = 'calendar_events_v3';
  static const String _keyCategoryBudgets = 'finance_category_budgets_v1';
  static const String _keyRecurring = 'finance_recurring_v1';

  SharedPreferences? _prefs;
  bool _loaded = false;
  Future<void>? _loading;

  List<FinanceCategory> _categories = FinanceCategory.defaults();
  List<FinanceTransaction> _transactions = <FinanceTransaction>[];
  List<CalendarEvent> _events = <CalendarEvent>[];
  Map<String, double> _categoryBudgets = <String, double>{};
  List<RecurringPayment> _recurring = <RecurringPayment>[];

  bool get isLoaded => _loaded;

  int _fetches = 0;

  /// The data of a server is on its way and this phone has none to show yet.
  /// Saved data always comes first: it stays on screen during the request.
  bool get isAwaitingData =>
      _fetches > 0 && _transactions.isEmpty && _events.isEmpty;

  /// Wraps a request to a server: until it ends, well or badly, the sections
  /// still without data show their skeleton.
  Future<T> whileFetching<T>(Future<T> Function() request) async {
    _fetches++;
    notifyListeners();
    try {
      return await request();
    } finally {
      _fetches--;
      notifyListeners();
    }
  }
  List<FinanceCategory> get categories =>
      List<FinanceCategory>.unmodifiable(_categories);
  List<FinanceTransaction> get transactions =>
      List<FinanceTransaction>.unmodifiable(_transactions);
  List<CalendarEvent> get events => List<CalendarEvent>.unmodifiable(_events);

  /// The one due first comes first.
  List<RecurringPayment> get recurring =>
      List<RecurringPayment>.unmodifiable(_recurring);
  Map<String, double> get categoryBudgets =>
      Map<String, double>.unmodifiable(_categoryBudgets);

  double? budgetForCategory(String categoryId) => _categoryBudgets[categoryId];

  double get totalBudgetLimit => _categoryBudgets.values
      .fold<double>(0, (double acc, double v) => acc + v);

  List<FinanceCategory> categoriesByKind(TransactionKind kind) =>
      _categories.where((FinanceCategory c) => c.kind == kind).toList();

  /// Categories in the order they are most likely needed: those created by the
  /// user in the last 30 days (newest first), then the most used in the last
  /// 90 days. Ties keep the saved order.
  List<FinanceCategory> categoriesForPicking(
    TransactionKind kind, {
    DateTime? now,
  }) {
    final DateTime today = now ?? DateTime.now();
    final int newSince = PaydayCycle.addDays(today, -30).microsecondsSinceEpoch;
    final DateTime usedSince = PaydayCycle.addDays(today, -90);

    final Map<String, int> uses = <String, int>{};
    for (final FinanceTransaction t in _transactions) {
      if (t.date.isBefore(usedSince)) continue;
      uses[t.categoryId] = (uses[t.categoryId] ?? 0) + 1;
    }
    // The identifier of a category created by the user holds its creation time.
    int createdAt(FinanceCategory c) {
      final int stamp = c.id.startsWith('cat_')
          ? int.tryParse(c.id.substring(4)) ?? 0
          : 0;
      return stamp >= newSince ? stamp : 0;
    }

    final List<FinanceCategory> saved = categoriesByKind(kind);
    final List<int> order = List<int>.generate(saved.length, (int i) => i)
      ..sort((int a, int b) {
        final int byAge = createdAt(saved[b]).compareTo(createdAt(saved[a]));
        if (byAge != 0) return byAge;
        final int byUse =
            (uses[saved[b].id] ?? 0).compareTo(uses[saved[a].id] ?? 0);
        return byUse != 0 ? byUse : a.compareTo(b);
      });
    return <FinanceCategory>[for (final int i in order) saved[i]];
  }

  FinanceCategory? categoryById(String id) {
    for (final FinanceCategory c in _categories) {
      if (c.id == id) return c;
    }
    return null;
  }

  /// Callers that arrive while it is running share the same reading.
  Future<void> load() =>
      _loading ??= _load().whenComplete(() => _loading = null);

  Future<void> _load() async {
    _prefs = await SharedPreferences.getInstance();

    final String? rawCats = _prefs?.getString(_keyCategories);
    if (rawCats != null && rawCats.isNotEmpty) {
      final List<dynamic> decoded = jsonDecode(rawCats) as List<dynamic>;
      _categories = decoded
          .map((dynamic e) => FinanceCategory.fromJson(e as Map<String, dynamic>))
          .toList();
      if (_prefs?.getBool(_keyCategoriesUpdated) != true) {
        _addNewDefaultCategories();
        await _saveCategories();
      }
    } else {
      _categories = FinanceCategory.defaults();
    }

    final String? rawTx = _prefs?.getString(_keyTransactions);
    if (rawTx != null && rawTx.isNotEmpty) {
      final List<dynamic> decoded = jsonDecode(rawTx) as List<dynamic>;
      _transactions = decoded
          .map((dynamic e) =>
              FinanceTransaction.fromJson(e as Map<String, dynamic>))
          .toList()
        ..sort((FinanceTransaction a, FinanceTransaction b) =>
            b.date.compareTo(a.date));
    }

    final String? rawEvents = _prefs?.getString(_keyEvents);
    if (rawEvents != null && rawEvents.isNotEmpty) {
      final List<dynamic> decoded = jsonDecode(rawEvents) as List<dynamic>;
      _events = decoded
          .map((dynamic e) => CalendarEvent.fromJson(e as Map<String, dynamic>))
          .toList()
        ..sort((CalendarEvent a, CalendarEvent b) => a.date.compareTo(b.date));
    }

    final String? rawBudgets = _prefs?.getString(_keyCategoryBudgets);
    if (rawBudgets != null && rawBudgets.isNotEmpty) {
      final Map<String, dynamic> decoded =
          jsonDecode(rawBudgets) as Map<String, dynamic>;
      _categoryBudgets = <String, double>{
        for (final MapEntry<String, dynamic> e in decoded.entries)
          if ((e.value as num).toDouble() > 0)
            e.key: (e.value as num).toDouble(),
      };
    }

    final String? rawRecurring = _prefs?.getString(_keyRecurring);
    if (rawRecurring != null && rawRecurring.isNotEmpty) {
      _recurring = (jsonDecode(rawRecurring) as List<dynamic>)
          .map((dynamic e) =>
              RecurringPayment.fromJson(e as Map<String, dynamic>))
          .toList();
      _sortRecurring();
    }

    _loaded = true;
    await registerDueRecurring();
    notifyListeners();
  }

  // ==================== DEBUG-MODE UTILITIES ====================

  /// Seeds realistic sample transactions and events into the active payday cycle (Debug Mode only).
  Future<void> seedDebugSampleData({
    required int paydayDay,
    required double estimatedIncome,
  }) async {
    final PaydayCycle cycle = PaydayCycle.forDate(DateTime.now(), paydayDay);
    final double salary = estimatedIncome > 0 ? estimatedIncome : 1800;
    final int seed = DateTime.now().microsecondsSinceEpoch;

    DateTime dayOffset(int days) {
      final DateTime candidate = PaydayCycle.addDays(cycle.start, days);
      return candidate.isAfter(cycle.end) ? cycle.end : candidate;
    }

    final List<FinanceTransaction> sampleTx = <FinanceTransaction>[
      FinanceTransaction(
        id: 'dbg_${seed}_1',
        kind: TransactionKind.income,
        categoryId: 'inc_salary',
        amount: salary,
        date: dayOffset(0),
      ),
      FinanceTransaction(
        id: 'dbg_${seed}_2',
        kind: TransactionKind.income,
        categoryId: 'inc_gifts',
        amount: 120,
        date: dayOffset(6),
      ),
      FinanceTransaction(
        id: 'dbg_${seed}_3',
        kind: TransactionKind.expense,
        categoryId: 'exp_shopping',
        amount: 215,
        date: dayOffset(2),
      ),
      FinanceTransaction(
        id: 'dbg_${seed}_4',
        kind: TransactionKind.expense,
        categoryId: 'exp_fuel',
        amount: 85,
        date: dayOffset(5),
      ),
      FinanceTransaction(
        id: 'dbg_${seed}_5',
        kind: TransactionKind.expense,
        categoryId: 'exp_leisure',
        amount: 140,
        date: dayOffset(11),
      ),
      FinanceTransaction(
        id: 'dbg_${seed}_6',
        kind: TransactionKind.expense,
        categoryId: 'exp_health',
        amount: 65,
        date: dayOffset(16),
      ),
      FinanceTransaction(
        id: 'dbg_${seed}_7',
        kind: TransactionKind.expense,
        categoryId: 'exp_transport',
        amount: 48,
        date: dayOffset(21),
      ),
    ];

    _transactions = <FinanceTransaction>[...sampleTx, ..._transactions]
      ..sort((FinanceTransaction a, FinanceTransaction b) =>
          b.date.compareTo(a.date));

    final DateTime today = PaydayCycle.dateOnly(DateTime.now());
    _events = <CalendarEvent>[
      ..._events,
      CalendarEvent(
        id: 'dbg_ev_${seed}_1',
        title: 'Revisione budget settimanale',
        date: today,
        items: const <ChecklistItem>[
          ChecklistItem('Controllare le spese', done: true),
          ChecklistItem('Aggiornare i limiti'),
        ],
      ),
      CalendarEvent(
        id: 'dbg_ev_${seed}_2',
        title: 'Scadenza bolletta',
        date: today.add(const Duration(days: 2)),
      ),
    ]..sort((CalendarEvent a, CalendarEvent b) => a.date.compareTo(b.date));

    notifyListeners();
    await Future.wait<void>(<Future<void>>[
      _saveTransactions(),
      _saveEvents(),
    ]);
  }

  /// Clears all persisted transactions and local calendar events (Debug Mode only).
  Future<void> clearAllTransactionsAndEvents() async {
    _transactions = <FinanceTransaction>[];
    _events = <CalendarEvent>[];
    notifyListeners();
    await Future.wait<void>(<Future<void>>[
      _saveTransactions(),
      _saveEvents(),
    ]);
  }

  /// Deletes every category, transaction, event, and budget limit from storage.
  Future<void> eraseAllData() async {
    _categories = FinanceCategory.defaults();
    _transactions = <FinanceTransaction>[];
    _events = <CalendarEvent>[];
    _categoryBudgets = <String, double>{};
    _recurring = <RecurringPayment>[];
    for (final String key in <String>[
      _keyCategories,
      _keyCategoriesUpdated,
      _keyTransactions,
      _keyEvents,
      _keyCategoryBudgets,
      _keyRecurring,
    ]) {
      await _prefs?.remove(key);
    }
    notifyListeners();
  }

  /// Restores the 7 default income and 10 default expense categories (Debug Mode only).
  Future<void> resetCategoriesToDefaults() async {
    _categories = FinanceCategory.defaults();
    notifyListeners();
    await _saveCategories();
  }

  // ==================== CATEGORIES ====================

  Future<void> addCategory({
    required String name,
    required TransactionKind kind,
    required String iconKey,
    required int colorValue,
  }) async {
    final String id = 'cat_${DateTime.now().microsecondsSinceEpoch}';
    _categories = <FinanceCategory>[
      ..._categories,
      FinanceCategory(
        id: id,
        name: name.trim(),
        kind: kind,
        iconKey: iconKey,
        colorValue: colorValue,
        isCustomName: true,
      ),
    ];
    notifyListeners();
    await _saveCategories();
  }

  Future<void> updateCategory(FinanceCategory updated) async {
    _categories = _categories
        .map((FinanceCategory c) => c.id == updated.id ? updated : c)
        .toList();
    notifyListeners();
    await _saveCategories();
  }

  Future<void> deleteCategory(String id) async {
    _categories = _categories.where((FinanceCategory c) => c.id != id).toList();
    _categoryBudgets.remove(id);
    notifyListeners();
    await Future.wait<void>(<Future<void>>[
      _saveCategories(),
      _saveCategoryBudgets(),
    ]);
  }

  Future<void> setCategoryBudget(String categoryId, double? limit) async {
    final Map<String, double> next = Map<String, double>.from(_categoryBudgets);
    if (limit == null || limit <= 0) {
      next.remove(categoryId);
    } else {
      next[categoryId] = limit;
    }
    _categoryBudgets = next;
    notifyListeners();
    await _saveCategoryBudgets();
  }

  Future<void> _saveCategoryBudgets() async {
    await _prefs?.setString(_keyCategoryBudgets, jsonEncode(_categoryBudgets));
  }

  void _addNewDefaultCategories() {
    const Set<String> added = <String>{
      'inc_refunds',
      'inc_sales',
      'inc_investments',
      'inc_bonus',
      'inc_rent',
      'exp_groceries',
      'exp_home',
    };
    List<FinanceCategory> missing(TransactionKind kind) =>
        FinanceCategory.defaults()
            .where((FinanceCategory c) =>
                c.kind == kind &&
                added.contains(c.id) &&
                categoryById(c.id) == null)
            .toList();
    final List<FinanceCategory> income =
        categoriesByKind(TransactionKind.income);
    final int other =
        income.indexWhere((FinanceCategory c) => c.id == 'inc_other');
    income.insertAll(
      other < 0 ? income.length : other,
      missing(TransactionKind.income),
    );
    _categories = <FinanceCategory>[
      ...income,
      ...missing(TransactionKind.expense),
      ...categoriesByKind(TransactionKind.expense),
    ];
  }

  Future<void> _saveCategories() async {
    final String encoded = jsonEncode(
      _categories.map((FinanceCategory c) => c.toJson()).toList(),
    );
    await _prefs?.setString(_keyCategories, encoded);
    await _prefs?.setBool(_keyCategoriesUpdated, true);
  }

  // ==================== TRANSACTIONS ====================

  Future<void> addTransaction({
    required TransactionKind kind,
    required String categoryId,
    required double amount,
    required DateTime date,
    String note = '',
  }) async {
    // Imports can add several transactions within the same clock tick.
    int stamp = DateTime.now().microsecondsSinceEpoch;
    while (_transactions.any((FinanceTransaction t) => t.id == 'tx_$stamp')) {
      stamp++;
    }
    final String id = 'tx_$stamp';
    _transactions = <FinanceTransaction>[
      FinanceTransaction(
        id: id,
        kind: kind,
        categoryId: categoryId,
        amount: amount.abs(),
        date: date,
        note: note.trim(),
      ),
      ..._transactions,
    ]..sort((FinanceTransaction a, FinanceTransaction b) =>
        b.date.compareTo(a.date));
    notifyListeners();
    await _saveTransactions();
  }

  /// Adds many transactions at once, with the categories they need: sorting and
  /// saving happen only once, however long the register is.
  Future<void> importTransactions(
    List<FinanceTransaction> added,
    List<FinanceCategory> newCategories,
  ) async {
    if (newCategories.isNotEmpty) {
      _categories = <FinanceCategory>[..._categories, ...newCategories];
      await _saveCategories();
    }
    _transactions = <FinanceTransaction>[...added, ..._transactions]
      ..sort((FinanceTransaction a, FinanceTransaction b) =>
          b.date.compareTo(a.date));
    notifyListeners();
    await _saveTransactions();
  }

  Future<void> updateTransaction(FinanceTransaction updated) async {
    _transactions = _transactions
        .map((FinanceTransaction t) => t.id == updated.id ? updated : t)
        .toList()
      ..sort((FinanceTransaction a, FinanceTransaction b) =>
          b.date.compareTo(a.date));
    notifyListeners();
    await _saveTransactions();
  }

  Future<void> deleteTransaction(String id) async {
    _transactions =
        _transactions.where((FinanceTransaction t) => t.id != id).toList();
    notifyListeners();
    await _saveTransactions();
  }

  Future<void> _saveTransactions() async {
    final String encoded = jsonEncode(
      _transactions.map((FinanceTransaction t) => t.toJson()).toList(),
    );
    await _prefs?.setString(_keyTransactions, encoded);
  }

  // ==================== RECURRING PAYMENTS ====================

  void _sortRecurring() => _recurring.sort(
        (RecurringPayment a, RecurringPayment b) => a.next.compareTo(b.next),
      );

  /// Adds [payment], or replaces the one with the same identifier.
  Future<void> saveRecurring(RecurringPayment payment) async {
    _recurring = <RecurringPayment>[
      for (final RecurringPayment p in _recurring)
        if (p.id != payment.id) p,
      payment,
    ];
    _sortRecurring();
    await _saveRecurring();
    await registerDueRecurring();
    notifyListeners();
  }

  /// The transactions already recorded stay.
  Future<void> deleteRecurring(String id) async {
    _recurring =
        _recurring.where((RecurringPayment p) => p.id != id).toList();
    notifyListeners();
    await _saveRecurring();
  }

  /// Turns the payments whose day has come into transactions, also those of
  /// the days when the app was not opened.
  Future<void> registerDueRecurring({DateTime? now}) async {
    final DateTime today = PaydayCycle.dateOnly(now ?? DateTime.now());
    final List<FinanceTransaction> due = <FinanceTransaction>[];
    final List<RecurringPayment> updated = <RecurringPayment>[];
    for (final RecurringPayment p in _recurring) {
      final List<DateTime> dates = p.datesUntil(today).toList();
      updated.add(p.withRegistered(p.registered + dates.length));
      for (final DateTime date in dates) {
        // The date in the identifier keeps the same payment from being recorded
        // twice, should the app close between the two writes below.
        final String id = '${p.id}_${date.toIso8601String().substring(0, 10)}';
        if (_transactions.any((FinanceTransaction t) => t.id == id)) continue;
        due.add(
          FinanceTransaction(
            id: id,
            kind: p.kind,
            categoryId: p.categoryId,
            amount: p.amount,
            date: date,
            note: p.note,
          ),
        );
      }
    }
    final bool changed = updated.indexed.any(
      ((int, RecurringPayment) e) =>
          e.$2.registered != _recurring[e.$1].registered,
    );
    if (!changed) return;
    _recurring = updated;
    _sortRecurring();
    _transactions = <FinanceTransaction>[...due, ..._transactions]
      ..sort((FinanceTransaction a, FinanceTransaction b) =>
          b.date.compareTo(a.date));
    notifyListeners();
    await _saveTransactions();
    await _saveRecurring();
  }

  /// Recurring expenses after [now] and before the end of its cycle.
  double upcomingExpensesIn(PaydayCycle cycle, DateTime now) {
    final DateTime today = PaydayCycle.dateOnly(now);
    double total = 0;
    for (final RecurringPayment p in _recurring) {
      if (p.kind != TransactionKind.expense) continue;
      total += p.amount *
          p.datesUntil(cycle.end).where((DateTime d) => d.isAfter(today)).length;
    }
    return total;
  }

  Future<void> _saveRecurring() async {
    await _prefs?.setString(
      _keyRecurring,
      jsonEncode(_recurring.map((RecurringPayment p) => p.toJson()).toList()),
    );
  }

  List<FinanceTransaction> transactionsInCycle(PaydayCycle cycle) {
    return _transactions
        .where((FinanceTransaction t) => cycle.contains(t.date))
        .toList();
  }

  List<FinanceTransaction> transactionsOnDate(DateTime date) {
    final DateTime d = PaydayCycle.dateOnly(date);
    return _transactions.where((FinanceTransaction t) {
      final DateTime td = PaydayCycle.dateOnly(t.date);
      return td.year == d.year && td.month == d.month && td.day == d.day;
    }).toList();
  }

  double totalIncomeInCycle(PaydayCycle cycle) {
    return transactionsInCycle(cycle)
        .where((FinanceTransaction t) => t.kind == TransactionKind.income)
        .fold<double>(0, (double acc, FinanceTransaction t) => acc + t.amount);
  }

  double totalExpenseInCycle(PaydayCycle cycle) {
    return transactionsInCycle(cycle)
        .where((FinanceTransaction t) => t.kind == TransactionKind.expense)
        .fold<double>(0, (double acc, FinanceTransaction t) => acc + t.amount);
  }

  double netBalanceInCycle(PaydayCycle cycle) =>
      totalIncomeInCycle(cycle) - totalExpenseInCycle(cycle);

  Map<String, double> totalsByCategoryInCycle(
    PaydayCycle cycle,
    TransactionKind kind,
  ) {
    final Map<String, double> map = <String, double>{};
    for (final FinanceTransaction t in transactionsInCycle(cycle)) {
      if (t.kind != kind) continue;
      map[t.categoryId] = (map[t.categoryId] ?? 0) + t.amount;
    }
    return map;
  }

  List<FinanceTransaction> transactionsInMonth(int year, int month) {
    return _transactions.where((FinanceTransaction t) {
      return t.date.year == year && t.date.month == month;
    }).toList();
  }

  double totalExpenseInMonth(int year, int month) {
    return transactionsInMonth(year, month)
        .where((FinanceTransaction t) => t.kind == TransactionKind.expense)
        .fold<double>(0, (double acc, FinanceTransaction t) => acc + t.amount);
  }

  Map<String, double> totalsByCategoryInMonth(
    int year,
    int month,
    TransactionKind kind,
  ) {
    final Map<String, double> map = <String, double>{};
    for (final FinanceTransaction t in transactionsInMonth(year, month)) {
      if (t.kind != kind) continue;
      map[t.categoryId] = (map[t.categoryId] ?? 0) + t.amount;
    }
    return map;
  }

  /// Splits the active payday cycle into [bucketCount] equal-width sub-periods
  /// (e.g. 5 column pairs) containing total Income (+) and Expense (-) amounts.
  List<CycleColumnBucket> columnBucketsInCycle(
    PaydayCycle cycle, {
    int bucketCount = 5,
  }) {
    final int totalDays = cycle.totalDays;
    final int baseSpan = totalDays ~/ bucketCount;
    final int remainder = totalDays % bucketCount;

    final List<CycleColumnBucket> buckets = <CycleColumnBucket>[];
    final List<FinanceTransaction> cycleTx = transactionsInCycle(cycle);

    int cursor = 0;
    for (int i = 0; i < bucketCount; i++) {
      final int span = baseSpan + (i < remainder ? 1 : 0);
      final DateTime bucketStart = PaydayCycle.addDays(cycle.start, cursor);
      final DateTime bucketEnd =
          PaydayCycle.addDays(cycle.start, cursor + span - 1);
      cursor += span;

      double inc = 0;
      double exp = 0;
      for (final FinanceTransaction t in cycleTx) {
        final DateTime d = PaydayCycle.dateOnly(t.date);
        if (!d.isBefore(bucketStart) && !d.isAfter(bucketEnd)) {
          if (t.kind == TransactionKind.income) {
            inc += t.amount;
          } else {
            exp += t.amount;
          }
        }
      }

      buckets.add(
        CycleColumnBucket(
          start: bucketStart,
          end: bucketEnd,
          income: inc,
          expense: exp,
        ),
      );
    }

    return buckets;
  }

  // ==================== CALENDAR EVENTS ====================

  Future<void> addEvent({
    required String title,
    required DateTime date,
    String timeLabel = '',
    List<ChecklistItem> items = const <ChecklistItem>[],
    String? externalEventId,
    String? externalCalendarId,
  }) async {
    final String id = 'ev_${DateTime.now().microsecondsSinceEpoch}';
    _events = <CalendarEvent>[
      ..._events,
      CalendarEvent(
        id: id,
        title: title.trim(),
        date: PaydayCycle.dateOnly(date),
        timeLabel: timeLabel.trim(),
        externalEventId: externalEventId,
        externalCalendarId: externalCalendarId,
      ).withItems(items),
    ]..sort((CalendarEvent a, CalendarEvent b) => a.date.compareTo(b.date));
    notifyListeners();
    await _saveEvents();
  }

  Future<void> updateEvent(CalendarEvent updated) async {
    _events = _events
        .map((CalendarEvent e) => e.id == updated.id ? updated : e)
        .toList()
      ..sort((CalendarEvent a, CalendarEvent b) => a.date.compareTo(b.date));
    notifyListeners();
    await _saveEvents();
  }

  Future<void> toggleEvent(String id) async {
    _events = _events
        .map((CalendarEvent e) =>
            e.id == id ? e.copyWith(completed: !e.completed) : e)
        .toList();
    notifyListeners();
    await _saveEvents();
  }

  Future<void> toggleEventItem(String id, int index) async {
    _events = _events.map((CalendarEvent e) {
      if (e.id != id) return e;
      return e.withItems(<ChecklistItem>[
        for (int i = 0; i < e.items.length; i++)
          i == index
              ? ChecklistItem(e.items[i].text, done: !e.items[i].done)
              : e.items[i],
      ]);
    }).toList();
    notifyListeners();
    await _saveEvents();
  }

  Future<void> deleteEvent(String id) async {
    _events = _events.where((CalendarEvent e) => e.id != id).toList();
    notifyListeners();
    await _saveEvents();
  }

  List<CalendarEvent> eventsOnDate(DateTime date) {
    final DateTime d = PaydayCycle.dateOnly(date);
    return _events.where((CalendarEvent e) {
      final DateTime ed = PaydayCycle.dateOnly(e.date);
      return ed.year == d.year && ed.month == d.month && ed.day == d.day;
    }).toList();
  }

  Future<void> _saveEvents() async {
    final String encoded = jsonEncode(
      _events.map((CalendarEvent e) => e.toJson()).toList(),
    );
    await _prefs?.setString(_keyEvents, encoded);
  }
}
