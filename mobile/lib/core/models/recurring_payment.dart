import 'package:flutter/foundation.dart';

import '../utils/payday_cycle.dart';
import 'finance_models.dart';

/// How often a payment comes back. The names are saved.
enum RepeatEvery {
  week(0),
  month(1),
  twoMonths(2),
  threeMonths(3),
  year(12);

  const RepeatEvery(this.months);

  /// Zero for the weekly one, which counts days.
  final int months;
}

/// A payment, or an income, that comes back always the same. When its day
/// arrives it becomes an ordinary transaction.
@immutable
class RecurringPayment {
  const RecurringPayment({
    required this.id,
    required this.kind,
    required this.categoryId,
    required this.amount,
    required this.every,
    required this.first,
    this.registered = 0,
    this.note = '',
  });

  final String id;
  final TransactionKind kind;
  final String categoryId;
  final double amount;
  final String note;
  final RepeatEvery every;

  /// Every date is counted from this one, so that the 31st comes back after a
  /// shorter month.
  final DateTime first;

  /// How many times it has already become a transaction.
  final int registered;

  DateTime occurrence(int n) => every == RepeatEvery.week
      ? PaydayCycle.addDays(first, 7 * n)
      : PaydayCycle.clampedDate(
          first.year,
          first.month + every.months * n,
          first.day,
        );

  /// The first date that is not a transaction yet.
  DateTime get next => occurrence(registered);

  double get signedAmount => kind == TransactionKind.income ? amount : -amount;

  /// The dates still to come, up to [end] included.
  Iterable<DateTime> datesUntil(DateTime end) sync* {
    for (int n = registered; !occurrence(n).isAfter(end); n++) {
      yield occurrence(n);
    }
  }

  RecurringPayment withRegistered(int registered) => RecurringPayment(
        id: id,
        kind: kind,
        categoryId: categoryId,
        amount: amount,
        every: every,
        first: first,
        registered: registered,
        note: note,
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'kind': kind.name,
        'categoryId': categoryId,
        'amount': amount,
        'note': note,
        'every': every.name,
        'first': first.toIso8601String(),
        'registered': registered,
      };

  factory RecurringPayment.fromJson(Map<String, dynamic> json) =>
      RecurringPayment(
        id: json['id'] as String,
        kind: TransactionKind.values.byName(json['kind'] as String),
        categoryId: json['categoryId'] as String,
        amount: (json['amount'] as num).toDouble(),
        note: (json['note'] as String?) ?? '',
        every: RepeatEvery.values.byName(json['every'] as String),
        first: DateTime.parse(json['first'] as String),
        registered: (json['registered'] as int?) ?? 0,
      );
}
