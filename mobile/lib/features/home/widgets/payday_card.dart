import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/services/payday_reminder_service.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/payday_cycle.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../../finance/widgets/transaction_editor_sheet.dart';

/// On payday, until an income is recorded: add it now, or be reminded in the
/// evening. The same choice is on the notification itself.
class PaydayCard extends StatelessWidget {
  const PaydayCard({
    super.key,
    required this.settings,
    required this.finance,
    this.now,
  });

  final AppSettingsController settings;
  final FinanceController finance;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final DateTime moment = now ?? DateTime.now();
    if (!PaydayReminderService.awaitsIncome(settings, finance, moment)) {
      return const SizedBox.shrink();
    }
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: AppleGroupedCard(
        child: ValueListenableBuilder<bool>(
          valueListenable: PaydayReminderService.snoozed,
          builder: (BuildContext context, bool snoozed, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Icon(PixiiIcons.payday, size: 20, color: AppTheme.paydayAmber),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          l10n.paydayReminderTitle,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          snoozed
                              ? l10n.paydaySnoozedLabel
                              : l10n.paydayReminderBody,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.4,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (snoozed)
                    TextButton(
                      onPressed: () {
                        HapticFeedback.selectionClick();
                        PaydayReminderService.cancelSnooze(settings);
                      },
                      child: Text(l10n.commonCancel),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              FilledButton(
                onPressed: () => showTransactionEditorSheet(
                  context: context,
                  finance: finance,
                  currencySymbol: settings.currencySymbol,
                  settings: settings,
                  initialKind: TransactionKind.income,
                  initialDate: PaydayCycle.dateOnly(moment),
                ),
                child: Text(l10n.paydayCardAdd),
              ),
              if (!snoozed &&
                  settings.notificationsEnabled &&
                  moment.hour < PaydayReminderService.eveningHour)
                TextButton(
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    PaydayReminderService.snooze(settings);
                  },
                  child: Text(l10n.paydaySnoozeAction),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
