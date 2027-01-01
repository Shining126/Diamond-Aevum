import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../models/finance_models.dart';
import '../models/recurring_payment.dart';
import '../state/app_settings_controller.dart';
import '../state/finance_controller.dart';
import '../theme/app_theme.dart';
import '../utils/amount_input_formatter.dart';
import '../utils/background_texts.dart';
import '../utils/payday_cycle.dart';
import '../widgets/apple_surface.dart' show formatPrivateAmount;
import 'app_logger.dart';

/// Gives the widget of the phone's home screen what it has to show.
///
/// The texts of the next [days] days are written in advance: the widget only
/// picks today's, so it stays right even if the app is not opened.
class HomeWidgetService {
  HomeWidgetService._();

  static const MethodChannel _channel = MethodChannel('diamond_aevum/widget');
  static const int days = 60;

  static String? _last;
  static String? _lastOutcome;

  /// When "Add" was pressed on the widget, until the app answers. It expires:
  /// nobody expects the form long after, for example at the end of the setup.
  static final ValueNotifier<DateTime?> addRequested =
      ValueNotifier<DateTime?>(null);
  static const Duration _requestLife = Duration(minutes: 1);

  /// Receives what is pressed on the widget, also when that opened the app.
  static Future<void> listen() async {
    _channel.setMethodCallHandler((MethodCall call) => _takeAction());
    await _takeAction();
  }

  static Future<void> _takeAction() async {
    try {
      if (await _channel.invokeMethod<String>('takeAction') == 'add') {
        addRequested.value = DateTime.now();
      }
    } on MissingPluginException {
      // Tests and the other platforms.
    } on PlatformException {
      // The app opens anyway.
    }
  }

  /// Whether the form has to be opened now; asks only once.
  static bool consumeAddRequest() {
    final DateTime? at = addRequested.value;
    addRequested.value = null;
    return at != null && DateTime.now().difference(at) < _requestLife;
  }

  /// Safe to call often: nothing happens unless something has changed.
  static Future<void> sync(
    AppSettingsController settings,
    FinanceController finance, {
    DateTime? now,
  }) async {
    if (!settings.isLoaded || !finance.isLoaded) return;
    // Outside the widget tree nobody has loaded the names of the months.
    await initializeDateFormatting();
    final String data =
        jsonEncode(snapshot(settings, finance, now ?? DateTime.now()));
    if (data == _last) return;
    _last = data;
    try {
      // iOS answers how it went: app and widget meet in the Keychain.
      final String? outcome = await _channel.invokeMethod<String>(
        'update',
        <String, String>{'data': data},
      );
      if (outcome != null && outcome != _lastOutcome) {
        _lastOutcome = outcome;
        AppLogger.instance.info('WIDGET', outcome);
      }
    } on MissingPluginException {
      // Tests and the other platforms.
    } on PlatformException {
      _last = null;
    }
  }

  static Map<String, Object> snapshot(
    AppSettingsController settings,
    FinanceController finance,
    DateTime now,
  ) {
    final AppLocalizations l10n = backgroundTexts(settings.locale);
    return <String, Object>{
      'title': l10n.homeCycleNet,
      'about': l10n.widgetDescription,
      'stale': l10n.widgetStale,
      'add': l10n.commonAdd,
      'colors': <String, Object>{
        'light': _colors(settings, dark: false),
        'dark': _colors(settings, dark: true),
      },
      'days': <Object>[
        if (settings.onboardingCompleted)
          for (int i = 0; i < days; i++)
            _day(
              settings,
              finance,
              l10n,
              day: PaydayCycle.addDays(now, i),
            ),
      ],
    };
  }

  /// The theme chosen in the app, also when the phone is in the other mode and
  /// the app always stays light or dark.
  static Map<String, String> _colors(
    AppSettingsController settings, {
    required bool dark,
  }) {
    final bool useDark = switch (settings.themeMode) {
      ThemeMode.system => dark,
      ThemeMode.light => false,
      ThemeMode.dark => true,
    };
    final Brightness brightness = useDark ? Brightness.dark : Brightness.light;
    final ColorScheme scheme = (useDark
            ? AppTheme.darkFor(settings.darkThemeId)
            : AppTheme.lightFor(settings.lightThemeId))
        .colorScheme;
    String hex(Color c) =>
        '#${c.toARGB32().toRadixString(16).padLeft(8, '0')}';
    return <String, String>{
      'surface': hex(scheme.surfaceContainerLow),
      'text': hex(scheme.onSurface),
      'soft': hex(scheme.onSurfaceVariant),
      'track': hex(scheme.surfaceContainerHighest),
      'accent': hex(scheme.primary),
      'onAccent': hex(scheme.onPrimary),
      'income': hex(AppTheme.incomeColor(brightness)),
      'expense': hex(AppTheme.expenseColor(brightness)),
    };
  }

  static Map<String, Object> _day(
    AppSettingsController settings,
    FinanceController finance,
    AppLocalizations l10n, {
    required DateTime day,
  }) {
    final String currency = settings.currencySymbol;
    final bool hidden = settings.amountsHidden || !settings.showWidgetAmounts;
    final PaydayCycle cycle = PaydayCycle.forDate(day, settings.paydayDay);
    double income = finance.totalIncomeInCycle(cycle);
    double expense = finance.totalExpenseInCycle(cycle);
    // By then these will have become transactions.
    for (final RecurringPayment p in finance.recurring) {
      final double total =
          p.amount * p.datesUntil(day).where(cycle.contains).length;
      if (p.kind == TransactionKind.income) {
        income += total;
      } else {
        expense += total;
      }
    }
    final double balance = income - expense;
    final double upcoming = finance.upcomingExpensesIn(cycle, day);
    String money(double value, String sign) => formatPrivateAmount(
          '$sign${formatAmount(value.abs())} $currency',
          hidden: hidden,
          currency: currency,
        );
    // A number and its unit never end up on two lines.
    String whole(String text) => text.replaceAll(' ', '\u00A0');
    return <String, Object>{
      'd': day.toIso8601String().substring(0, 10),
      'amount': money(balance, balance < 0 ? '−' : ''),
      'negative': !hidden && balance < 0,
      'income': money(income, '+'),
      'expense': money(expense, '−'),
      'period': cycle.formatRange(l10n.localeName),
      // How much of the way to the next payday is behind.
      'progress': (cycle.dayIndex(day) * 100 / cycle.totalDays).round(),
      'payday': l10n.widgetPayday(
        whole(l10n.commonDaysShort(cycle.daysRemainingFrom(day))),
      ),
      'upcoming': upcoming > 0
          ? l10n.widgetUpcoming(whole(money(upcoming, '−')))
          : '',
    };
  }
}
