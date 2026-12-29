/// How the Finance page shows the period. The names are saved in the
/// preferences.
enum FinanceView {
  /// Income and expenses side by side.
  columns,

  /// What is left, day by day.
  trend,

  /// The days when most is spent.
  days,

  /// Totals only, then the transactions.
  compact,
}
