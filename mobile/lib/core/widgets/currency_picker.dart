import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../icons/pixii_icons.dart';
import '../models/currencies.dart';
import 'apple_surface.dart';

/// Country flag of a currency, on a rounded tile like the other list icons.
class CurrencyFlag extends StatelessWidget {
  const CurrencyFlag({super.key, required this.currency, this.size = 38});

  final AppCurrency currency;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(size * 0.29),
      ),
      child: Text(
        currency.flag,
        textScaler: TextScaler.noScaling,
        style: TextStyle(fontSize: size * 0.55, height: 1.2),
      ),
    );
  }
}

/// Searchable list of every currency. Returns the chosen one, or `null`.
Future<AppCurrency?> showCurrencyPicker({
  required BuildContext context,
  required AppCurrency selected,
}) {
  return showModalBottomSheet<AppCurrency>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (BuildContext _) => _CurrencyPickerSheet(selected: selected),
  );
}

class _CurrencyPickerSheet extends StatefulWidget {
  const _CurrencyPickerSheet({required this.selected});

  final AppCurrency selected;

  @override
  State<_CurrencyPickerSheet> createState() => _CurrencyPickerSheetState();
}

class _CurrencyPickerSheetState extends State<_CurrencyPickerSheet> {
  final TextEditingController _search = TextEditingController();
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _onQueryChanged() {
    if (_scroll.hasClients) _scroll.jumpTo(0);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String lang = Localizations.localeOf(context).languageCode;
    final bool searching = _search.text.trim().isNotEmpty;
    final List<AppCurrency> found = searchCurrencies(_search.text, lang);

    // Section titles are strings, rows are currencies.
    final List<Object> items = <Object>[
      if (!searching) ...<Object>[
        l10n.currencyCommonHeading,
        // The one in use is always at hand, on top.
        for (final String code in <String>{
          widget.selected.code,
          ...kCommonCurrencyCodes,
        })
          resolveCurrency(code: code),
        l10n.currencyAllHeading,
      ],
      ...found,
    ];

    return FractionallySizedBox(
      heightFactor: 0.92,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    l10n.settingsCurrencyRow,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.currencyNoConversionNote,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _search,
                    autocorrect: false,
                    textInputAction: TextInputAction.search,
                    onChanged: (_) => _onQueryChanged(),
                    decoration: InputDecoration(
                      hintText: l10n.currencySearchHint,
                      prefixIcon: Icon(PixiiIcons.search, size: 18),
                      suffixIcon: _search.text.isEmpty
                          ? null
                          : IconButton(
                              onPressed: () {
                                _search.clear();
                                _onQueryChanged();
                              },
                              icon: Icon(PixiiIcons.close, size: 16),
                            ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: found.isEmpty
                  ? Align(
                      alignment: Alignment.topCenter,
                      child: Padding(
                        padding: const EdgeInsets.all(28),
                        child: Text(
                          l10n.currencySearchEmpty,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                      ),
                    )
                  : ListView.builder(
                      controller: _scroll,
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      itemCount: items.length,
                      itemBuilder: (BuildContext _, int i) {
                        final Object item = items[i];
                        if (item is String) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 12, bottom: 4),
                            child: EditorialEyebrow(item),
                          );
                        }
                        return _row(item as AppCurrency, lang, scheme);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(AppCurrency currency, String lang, ColorScheme scheme) {
    final bool selected = currency.code == widget.selected.code;
    return Semantics(
      selected: selected,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          HapticFeedback.selectionClick();
          Navigator.of(context).pop(currency);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 9),
          child: Row(
            children: <Widget>[
              CurrencyFlag(currency: currency),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      currency.name(lang),
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      '${currency.code} · ${currency.countryNames(lang)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              if (currency.symbol != currency.code)
                Text(
                  currency.symbol,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              if (selected) ...<Widget>[
                const SizedBox(width: 10),
                Icon(PixiiIcons.check, size: 18, color: scheme.primary),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
