import 'dart:ui';

import '../../../l10n/app_localizations.dart';
import '../../models/finance_models.dart';
import '../../state/finance_controller.dart';
import 'import_reader.dart';
import 'import_words.dart';

/// What importing a file would do to the user's data: nothing changes until
/// [apply].
class ImportPlan {
  ImportPlan._({
    required this.transactions,
    required this.newCategories,
    required this.missingCategories,
    required this.duplicates,
    required this.foreign,
    required this.foreignCurrencies,
  });

  final List<FinanceTransaction> transactions;

  /// To be created, because [transactions] use them.
  final List<FinanceCategory> newCategories;

  /// Names in the file that match none of the user's categories.
  final List<String> missingCategories;

  /// Movements already recorded.
  final int duplicates;

  /// Movements in another currency, left out unless asked otherwise.
  final int foreign;
  final Set<String> foreignCurrencies;

  double total(TransactionKind kind) => transactions
      .where((FinanceTransaction t) => t.kind == kind)
      .fold<double>(0, (double sum, FinanceTransaction t) => sum + t.amount);

  int count(TransactionKind kind) =>
      transactions.where((FinanceTransaction t) => t.kind == kind).length;

  Future<void> apply(FinanceController finance) =>
      finance.importTransactions(transactions, newCategories);

  static String _signature(
    DateTime date,
    TransactionKind kind,
    double amount,
    String note,
  ) =>
      '${date.year}-${date.month}-${date.day}|${kind.name}|'
      '${amount.toStringAsFixed(3)}|${note.trim()}';

  static ImportPlan build(
    ImportReading reading,
    FinanceController finance, {
    bool createCategories = true,
    bool includeForeign = false,
  }) {
    final _CategoryMatcher matcher = _CategoryMatcher(finance.categories);

    // The same movement can really happen twice in a day: only as many copies
    // as those already recorded are duplicates.
    final Map<String, int> recorded = <String, int>{};
    for (final FinanceTransaction t in finance.transactions) {
      final String s = _signature(t.date, t.kind, t.amount, t.note);
      recorded[s] = (recorded[s] ?? 0) + 1;
    }
    final Set<String> usedIds = <String>{
      for (final FinanceTransaction t in finance.transactions) t.id,
    };

    final int stamp = DateTime.now().microsecondsSinceEpoch;
    int next = stamp;
    final List<FinanceTransaction> transactions = <FinanceTransaction>[];
    final Map<String, FinanceCategory> created = <String, FinanceCategory>{};
    final Map<String, String> missing = <String, String>{};
    final Set<String> currencies = <String>{};
    int duplicates = 0;
    int foreign = 0;

    for (final ImportEntry e in reading.entries) {
      if (e.foreignCurrency != null) {
        foreign++;
        currencies.add(e.foreignCurrency!);
        if (!includeForeign) continue;
      }
      final (TransactionKind kind, FinanceCategory? match) = matcher.match(e);
      final String signature = _signature(e.date, kind, e.amount, e.note);
      final int copies = recorded[signature] ?? 0;
      if (copies > 0) {
        recorded[signature] = copies - 1;
        duplicates++;
        continue;
      }

      FinanceCategory? category = match;
      final String key = importKey(e.category);
      if (category == null && key.isNotEmpty) {
        missing.putIfAbsent(key, () => e.category);
        if (createCategories) {
          category = created.putIfAbsent('${kind.name}|$key', () {
            final List<FinanceCategory> defaults = FinanceCategory.defaults();
            return FinanceCategory(
              // Not "cat_": those count as just made by the user, and would
              // all come first when picking one.
              id: 'imp_${stamp}_${created.length}',
              name: e.category.length > 40
                  ? e.category.substring(0, 40).trim()
                  : e.category,
              kind: kind,
              iconKey: 'other',
              colorValue:
                  defaults[(created.length * 5) % defaults.length].colorValue,
              isCustomName: true,
            );
          });
        }
      }
      category ??= matcher.fallback(kind);
      if (category == null) continue;

      while (!usedIds.add('tx_$next')) {
        next++;
      }
      transactions.add(
        FinanceTransaction(
          id: 'tx_$next',
          kind: kind,
          categoryId: category.id,
          amount: e.amount,
          date: e.date,
          note: e.note,
        ),
      );
    }

    return ImportPlan._(
      transactions: transactions,
      newCategories: created.values.toList(),
      missingCategories: missing.values.toList(),
      duplicates: duplicates,
      foreign: foreign,
      foreignCurrencies: currencies,
    );
  }
}

/// Finds the category meant by a name, in any language of the app.
class _CategoryMatcher {
  _CategoryMatcher(this.categories) {
    for (final FinanceCategory c in categories) {
      _byId[c.id] = c;
    }
    // The user's own names first, then those of the app in every language,
    // then common synonyms.
    for (final FinanceCategory c in categories) {
      _add(c.kind, c.name, c);
    }
    for (final Locale locale in AppLocalizations.supportedLocales) {
      final AppLocalizations l10n = lookupAppLocalizations(locale);
      for (final FinanceCategory c in categories) {
        if (!c.isCustomName) _add(c.kind, c.localizedName(l10n), c);
      }
    }
    kCategoryAliases.forEach((String id, String names) {
      final FinanceCategory? c = _byId[id];
      if (c == null) return;
      for (final String name in names.split(',')) {
        _add(c.kind, name, c);
      }
    });
  }

  final List<FinanceCategory> categories;
  final Map<String, FinanceCategory> _byId = <String, FinanceCategory>{};
  final Map<(TransactionKind, String), FinanceCategory> _byName =
      <(TransactionKind, String), FinanceCategory>{};
  final Map<(TransactionKind?, String), FinanceCategory?> _found =
      <(TransactionKind?, String), FinanceCategory?>{};

  void _add(TransactionKind kind, String name, FinanceCategory category) =>
      _byName.putIfAbsent((kind, importKey(name)), () => category);

  FinanceCategory? _named(TransactionKind kind, String name) =>
      _found.putIfAbsent((kind, name), () {
        final FinanceCategory? whole = _byName[(kind, importKey(name))];
        if (whole != null) return whole;
        // "Everyday: Groceries", "Food / Restaurants".
        final List<String> parts = name.split(RegExp(r'[:/>|]'));
        if (parts.length < 2) return null;
        return _byName[(kind, importKey(parts.last))] ??
            _byName[(kind, importKey(parts.first))];
      });

  (TransactionKind, FinanceCategory?) match(ImportEntry e) {
    const TransactionKind income = TransactionKind.income;
    const TransactionKind expense = TransactionKind.expense;
    final FinanceCategory? byId = _byId[e.categoryId];
    if (byId != null &&
        (e.income == null || (byId.kind == income) == e.income)) {
      return (byId.kind, byId);
    }
    if (e.income == null) {
      // A register of expenses, with perhaps some pay in between.
      final FinanceCategory? out = _named(expense, e.category);
      if (out != null) return (expense, out);
      final FinanceCategory? into = _named(income, e.category);
      return into != null ? (income, into) : (expense, null);
    }
    final TransactionKind kind = e.income! ? income : expense;
    final FinanceCategory? own = _named(kind, e.category);
    if (own != null) return (kind, own);
    // Money back for an expense, or the other way round.
    final bool opposite =
        _named(e.income! ? expense : income, e.category) != null;
    if (!opposite) return (kind, null);
    return (kind, (e.income! ? _byId['inc_refunds'] : null) ?? fallback(kind));
  }

  FinanceCategory? fallback(TransactionKind kind) {
    final FinanceCategory? other =
        _byId[kind == TransactionKind.income ? 'inc_other' : 'exp_other'];
    if (other != null) return other;
    for (final FinanceCategory c in categories.reversed) {
      if (c.kind == kind) return c;
    }
    return null;
  }
}
