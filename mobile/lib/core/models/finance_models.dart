import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

enum TransactionKind { income, expense }

/// Customizable income or expense category (supports creation, editing, and deletion).
///
/// The 24 built-in categories translate dynamically to the active locale until
/// manually renamed by the user (`isCustomName = true`).
@immutable
class FinanceCategory {
  const FinanceCategory({
    required this.id,
    required this.name,
    required this.kind,
    required this.iconKey,
    required this.colorValue,
    this.isCustomName = false,
  });

  final String id;
  final String name;
  final TransactionKind kind;
  final String iconKey;
  final int colorValue;
  final bool isCustomName;

  Color get color => Color(colorValue);

  /// Returns the localized label for built-in categories, or the user's custom label.
  String localizedName(AppLocalizations l10n) {
    if (isCustomName) return name;
    return switch (id) {
      'inc_salary' => l10n.catIncSalary,
      'inc_gifts' => l10n.catIncGifts,
      'inc_other_income' => l10n.catIncOtherIncome,
      'inc_loan' => l10n.catIncLoan,
      'inc_parental_leave' => l10n.catIncParentalLeave,
      'inc_insurance' => l10n.catIncInsurance,
      'inc_refunds' => l10n.catIncRefunds,
      'inc_sales' => l10n.catIncSales,
      'inc_investments' => l10n.catIncInvestments,
      'inc_bonus' => l10n.catIncBonus,
      'inc_rent' => l10n.catIncRent,
      'inc_other' => l10n.catIncOther,
      'exp_groceries' => l10n.catExpGroceries,
      'exp_home' => l10n.catExpHome,
      'exp_leisure' => l10n.catExpLeisure,
      'exp_health' => l10n.catExpHealth,
      'exp_shopping' => l10n.catExpShopping,
      'exp_transport' => l10n.catExpTransport,
      'exp_study' => l10n.catExpStudy,
      'exp_gifts' => l10n.catExpGifts,
      'exp_beauty' => l10n.catExpBeauty,
      'exp_work' => l10n.catExpWork,
      'exp_other' => l10n.catExpOther,
      'exp_fuel' => l10n.catExpFuel,
      _ => name,
    };
  }

  FinanceCategory copyWith({
    String? name,
    TransactionKind? kind,
    String? iconKey,
    int? colorValue,
    bool? isCustomName,
  }) {
    return FinanceCategory(
      id: id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      iconKey: iconKey ?? this.iconKey,
      colorValue: colorValue ?? this.colorValue,
      isCustomName: isCustomName ?? this.isCustomName,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'name': name,
        'kind': kind.name,
        'iconKey': iconKey,
        'colorValue': colorValue,
        'isCustomName': isCustomName,
      };

  factory FinanceCategory.fromJson(Map<String, dynamic> json) {
    final String id = json['id'] as String;
    final bool isBuiltIn = _builtInIds.contains(id);
    return FinanceCategory(
      id: id,
      name: json['name'] as String,
      kind: (json['kind'] as String) == 'income'
          ? TransactionKind.income
          : TransactionKind.expense,
      iconKey: (json['iconKey'] as String?) ?? 'other',
      colorValue: (json['colorValue'] as int?) ?? 0xFF8E8E93,
      isCustomName: (json['isCustomName'] as bool?) ?? !isBuiltIn,
    );
  }

  static const Set<String> _builtInIds = <String>{
    'inc_salary',
    'inc_gifts',
    'inc_other_income',
    'inc_loan',
    'inc_parental_leave',
    'inc_insurance',
    'inc_refunds',
    'inc_sales',
    'inc_investments',
    'inc_bonus',
    'inc_rent',
    'inc_other',
    'exp_groceries',
    'exp_home',
    'exp_leisure',
    'exp_health',
    'exp_shopping',
    'exp_transport',
    'exp_study',
    'exp_gifts',
    'exp_beauty',
    'exp_work',
    'exp_other',
    'exp_fuel',
  };

  /// Default built-in categories (12 for each type).
  static List<FinanceCategory> defaults() => const <FinanceCategory>[
        // Income categories
        FinanceCategory(
          id: 'inc_salary',
          name: 'Stipendio',
          kind: TransactionKind.income,
          iconKey: 'salary',
          colorValue: 0xFF22C55E,
        ),
        FinanceCategory(
          id: 'inc_gifts',
          name: 'Regali',
          kind: TransactionKind.income,
          iconKey: 'gift',
          colorValue: 0xFFF59E0B,
        ),
        FinanceCategory(
          id: 'inc_other_income',
          name: 'Altre entrate',
          kind: TransactionKind.income,
          iconKey: 'coins',
          colorValue: 0xFF38BDF8,
        ),
        FinanceCategory(
          id: 'inc_loan',
          name: 'Prestito',
          kind: TransactionKind.income,
          iconKey: 'loan',
          colorValue: 0xFF6366F1,
        ),
        FinanceCategory(
          id: 'inc_parental_leave',
          name: 'Congedo Parentale',
          kind: TransactionKind.income,
          iconKey: 'baby',
          colorValue: 0xFFEC4899,
        ),
        FinanceCategory(
          id: 'inc_insurance',
          name: 'Premio Assicurativo',
          kind: TransactionKind.income,
          iconKey: 'shield',
          colorValue: 0xFF14B8A6,
        ),
        FinanceCategory(
          id: 'inc_refunds',
          name: 'Rimborsi',
          kind: TransactionKind.income,
          iconKey: 'refund',
          colorValue: 0xFF0EA5E9,
        ),
        FinanceCategory(
          id: 'inc_sales',
          name: 'Vendite',
          kind: TransactionKind.income,
          iconKey: 'sale',
          colorValue: 0xFFF97316,
        ),
        FinanceCategory(
          id: 'inc_investments',
          name: 'Investimenti',
          kind: TransactionKind.income,
          iconKey: 'investment',
          colorValue: 0xFFA855F7,
        ),
        FinanceCategory(
          id: 'inc_bonus',
          name: 'Bonus',
          kind: TransactionKind.income,
          iconKey: 'bonus',
          colorValue: 0xFFEAB308,
        ),
        FinanceCategory(
          id: 'inc_rent',
          name: 'Affitti',
          kind: TransactionKind.income,
          iconKey: 'key',
          colorValue: 0xFF14B8A6,
        ),
        FinanceCategory(
          id: 'inc_other',
          name: 'Altro',
          kind: TransactionKind.income,
          iconKey: 'other',
          colorValue: 0xFF8E8E93,
        ),

        // Expense categories
        FinanceCategory(
          id: 'exp_groceries',
          name: 'Spesa',
          kind: TransactionKind.expense,
          iconKey: 'groceries',
          colorValue: 0xFF22C55E,
        ),
        FinanceCategory(
          id: 'exp_home',
          name: 'Casa',
          kind: TransactionKind.expense,
          iconKey: 'home',
          colorValue: 0xFF14B8A6,
        ),
        FinanceCategory(
          id: 'exp_leisure',
          name: 'Svago',
          kind: TransactionKind.expense,
          iconKey: 'leisure',
          colorValue: 0xFFA855F7,
        ),
        FinanceCategory(
          id: 'exp_health',
          name: 'Salute',
          kind: TransactionKind.expense,
          iconKey: 'health',
          colorValue: 0xFFEF4444,
        ),
        FinanceCategory(
          id: 'exp_shopping',
          name: 'Acquisti',
          kind: TransactionKind.expense,
          iconKey: 'shopping',
          colorValue: 0xFFF97316,
        ),
        FinanceCategory(
          id: 'exp_transport',
          name: 'Trasporti',
          kind: TransactionKind.expense,
          iconKey: 'transport',
          colorValue: 0xFF0EA5E9,
        ),
        FinanceCategory(
          id: 'exp_study',
          name: 'Studio',
          kind: TransactionKind.expense,
          iconKey: 'study',
          colorValue: 0xFF6366F1,
        ),
        FinanceCategory(
          id: 'exp_gifts',
          name: 'Regali',
          kind: TransactionKind.expense,
          iconKey: 'gift',
          colorValue: 0xFFF43F5E,
        ),
        FinanceCategory(
          id: 'exp_beauty',
          name: 'Bellezza',
          kind: TransactionKind.expense,
          iconKey: 'beauty',
          colorValue: 0xFFEC4899,
        ),
        FinanceCategory(
          id: 'exp_work',
          name: 'Lavoro',
          kind: TransactionKind.expense,
          iconKey: 'work',
          colorValue: 0xFF64748B,
        ),
        FinanceCategory(
          id: 'exp_fuel',
          name: 'Carburante',
          kind: TransactionKind.expense,
          iconKey: 'fuel',
          colorValue: 0xFFF59E0B,
        ),
        FinanceCategory(
          id: 'exp_other',
          name: 'Altro',
          kind: TransactionKind.expense,
          iconKey: 'other',
          colorValue: 0xFF8E8E93,
        ),
      ];
}

/// Immutable financial transaction record (income `+` or expense `-`).
@immutable
class FinanceTransaction {
  const FinanceTransaction({
    required this.id,
    required this.kind,
    required this.categoryId,
    required this.amount,
    required this.date,
    this.note = '',
  });

  final String id;
  final TransactionKind kind;
  final String categoryId;
  final double amount;
  final DateTime date;
  final String note;

  double get signedAmount => kind == TransactionKind.income ? amount : -amount;

  FinanceTransaction copyWith({
    TransactionKind? kind,
    String? categoryId,
    double? amount,
    DateTime? date,
    String? note,
  }) {
    return FinanceTransaction(
      id: id,
      kind: kind ?? this.kind,
      categoryId: categoryId ?? this.categoryId,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'kind': kind.name,
        'categoryId': categoryId,
        'amount': amount,
        'date': date.toIso8601String(),
        'note': note,
      };

  factory FinanceTransaction.fromJson(Map<String, dynamic> json) {
    return FinanceTransaction(
      id: json['id'] as String,
      kind: (json['kind'] as String) == 'income'
          ? TransactionKind.income
          : TransactionKind.expense,
      categoryId: json['categoryId'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      note: (json['note'] as String?) ?? '',
    );
  }
}

@immutable
class ChecklistItem {
  const ChecklistItem(this.text, {this.done = false});

  final String text;
  final bool done;

  Map<String, dynamic> toJson() =>
      <String, dynamic>{'text': text, 'done': done};

  factory ChecklistItem.fromJson(Map<String, dynamic> json) => ChecklistItem(
        json['text'] as String,
        done: (json['done'] as bool?) ?? false,
      );
}

/// Scheduled event or task stored in the Calendar module.
@immutable
class CalendarEvent {
  const CalendarEvent({
    required this.id,
    required this.title,
    required this.date,
    this.timeLabel = '',
    this.items = const <ChecklistItem>[],
    this.completed = false,
    this.externalEventId,
    this.externalCalendarId,
  });

  final String id;
  final String title;
  final DateTime date;
  final String timeLabel;

  /// Lines to tick one by one; when empty, the entry is ticked as a whole.
  final List<ChecklistItem> items;

  /// With [items], kept in step with them: all of them are ticked.
  final bool completed;
  final String? externalEventId;
  final String? externalCalendarId;

  /// Ticked items out of the total, for example `2/5`.
  String get progressLabel =>
      '${items.where((ChecklistItem i) => i.done).length}/${items.length}';

  /// The same entry with other items, completed only if all are ticked.
  CalendarEvent withItems(List<ChecklistItem> items) => copyWith(
        items: items,
        completed: items.isEmpty
            ? completed
            : items.every((ChecklistItem i) => i.done),
      );

  CalendarEvent copyWith({
    String? title,
    DateTime? date,
    String? timeLabel,
    List<ChecklistItem>? items,
    bool? completed,
    String? externalEventId,
    String? externalCalendarId,
  }) {
    return CalendarEvent(
      id: id,
      title: title ?? this.title,
      date: date ?? this.date,
      timeLabel: timeLabel ?? this.timeLabel,
      items: items ?? this.items,
      completed: completed ?? this.completed,
      externalEventId: externalEventId ?? this.externalEventId,
      externalCalendarId: externalCalendarId ?? this.externalCalendarId,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'date': date.toIso8601String(),
        'timeLabel': timeLabel,
        'completed': completed,
        if (items.isNotEmpty)
          'items': items.map((ChecklistItem i) => i.toJson()).toList(),
        if (externalEventId != null) 'externalEventId': externalEventId,
        if (externalCalendarId != null)
          'externalCalendarId': externalCalendarId,
      };

  factory CalendarEvent.fromJson(Map<String, dynamic> json) {
    return CalendarEvent(
      id: json['id'] as String,
      title: json['title'] as String,
      date: DateTime.parse(json['date'] as String),
      timeLabel: (json['timeLabel'] as String?) ?? '',
      items: ((json['items'] as List<dynamic>?) ?? const <dynamic>[])
          .map(
            (dynamic i) => ChecklistItem.fromJson(i as Map<String, dynamic>),
          )
          .toList(),
      completed: (json['completed'] as bool?) ?? false,
      externalEventId: json['externalEventId'] as String?,
      externalCalendarId: json['externalCalendarId'] as String?,
    );
  }
}
