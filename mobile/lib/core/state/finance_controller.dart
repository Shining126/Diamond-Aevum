import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/finance_models.dart';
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
  static const String _keyTransactions = 'finance_transactions_v3';
  static const String _keyEvents = 'calendar_events_v3';
  static const String _keyCategoryBudgets = 'finance_category_budgets_v1';

  SharedPreferences? _prefs;
  bool _loaded = false;

  List<FinanceCategory> _categories = FinanceCategory.defaults();
  List<FinanceTransaction> _transactions = <FinanceTransaction>[];
  List<CalendarEvent> _events = <CalendarEvent>[];
  Map<String, double> _categoryBudgets = <String, double>{};

  bool get isLoaded => _loaded;
  List<FinanceCategory> get categories =>
      List<FinanceCategory>.unmodifiable(_categories);
  List<FinanceTransaction> get transactions =>
      List<FinanceTransaction>.unmodifiable(_transactions);
  List<CalendarEvent> get events => List<CalendarEvent>.unmodifiable(_events);
  Map<String, double> get categoryBudgets =>
      Map<String, double>.unmodifiable(_categoryBudgets);

  double? budgetForCategory(String categoryId) => _categoryBudgets[categoryId];

  double get totalBudgetLimit => _categoryBudgets.values
      .fold<double>(0, (double acc, double v) => acc + v);

  List<FinanceCategory> categoriesByKind(TransactionKind kind) =>
      _categories.where((FinanceCategory c) => c.kind == kind).toList();

  FinanceCategory? categoryById(String id) {
    for (final FinanceCategory c in _categories) {
      if (c.id == id) return c;
    }
    return null;
  }

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();

    final String? rawCats = _prefs?.getString(_keyCategories);
    if (rawCats != null && rawCats.isNotEmpty) {
      final List<dynamic> decoded = jsonDecode(rawCats) as List<dynamic>;
      _categories = decoded
          .map((dynamic e) => FinanceCategory.fromJson(e as Map<String, dynamic>))
          .toList();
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

    _loaded = true;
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
        timeLabel: '18:30',
      ),
      CalendarEvent(
        id: 'dbg_ev_${seed}_2',
        title: 'Scadenza bolletta',
        date: today.add(const Duration(days: 2)),
        timeLabel: '10:00',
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
    for (final String key in <String>[
      _keyCategories,
      _keyTransactions,
      _keyEvents,
      _keyCategoryBudgets,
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

  Future<void> _saveCategories() async {
    final String encoded = jsonEncode(
      _categories.map((FinanceCategory c) => c.toJson()).toList(),
    );
    await _prefs?.setString(_keyCategories, encoded);
  }

  // ==================== TRANSACTIONS ====================

  Future<void> addTransaction({
    required TransactionKind kind,
    required String categoryId,
    required double amount,
    required DateTime date,
    String note = '',
  }) async {
    final String id = 'tx_${DateTime.now().microsecondsSinceEpoch}';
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
      ),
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
