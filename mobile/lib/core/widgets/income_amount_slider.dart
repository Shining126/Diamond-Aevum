import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../icons/pixii_icons.dart';
import '../models/currencies.dart';
import '../utils/amount_input_formatter.dart';
import 'apple_surface.dart';

/// Ergonomic **Estimated Monthly Income** selector for iOS and Android:
/// - Wide discrete slider snapping to `50`-unit increments (or their equivalent) with per-tick haptic feedback
/// - Fine `-50` / `+50` stepper buttons, not limited by the end of the slider
/// - One-tap quick presets (`1.000`, `1.500`, `2.000`, `3.000`) + direct tap-to-type dialog
class IncomeAmountSlider extends StatefulWidget {
  const IncomeAmountSlider({
    super.key,
    required this.value,
    required this.currency,
    required this.onChanged,
    this.title,
  });

  final double value;
  final AppCurrency currency;
  final ValueChanged<double> onChanged;
  final String? title;

  /// The slider covers about 0–6,000 euros in this currency; the `+` button and
  /// the typed amount can go beyond.
  double get maxValue => currency.incomeMax;
  double get step => currency.incomeStep;

  @override
  State<IncomeAmountSlider> createState() => _IncomeAmountSliderState();
}

class _IncomeAmountSliderState extends State<IncomeAmountSlider> {
  /// As many digits as the text field accepts.
  static const double _limit = 999999999999;

  int _lastHapticStep = -1;

  /// Preset the user actually tapped; reaching the same amount with the slider
  /// or the stepper buttons must not highlight it.
  double? _tappedPreset;

  @override
  void didUpdateWidget(IncomeAmountSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _tappedPreset) _tappedPreset = null;
  }

  void _selectPreset(double preset) {
    _emitValue(preset);
    setState(() => _tappedPreset = preset);
  }

  void _emitValue(double raw, {bool haptic = true}) {
    _tappedPreset = null;
    final double clamped = raw.clamp(0, _limit);
    final double snapped = (clamped / widget.step).round() * widget.step;
    final int stepIndex = (snapped / widget.step).round();
    if (haptic && stepIndex != _lastHapticStep) {
      _lastHapticStep = stepIndex;
      HapticFeedback.selectionClick();
    }
    widget.onChanged(snapped);
  }

  Future<void> _openExactInput(BuildContext context) async {
    final double? typed = await showDialog<double>(
      context: context,
      builder: (BuildContext _) => _ExactAmountDialog(
        title: widget.title ?? widget.currency.symbol,
        value: widget.value,
        currency: widget.currency,
      ),
    );
    if (typed != null && mounted) {
      HapticFeedback.selectionClick();
      _tappedPreset = null;
      widget.onChanged(typed.clamp(0, _limit));
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final double value = widget.value.clamp(0, _limit);
    final double onSlider = math.min(value, widget.maxValue);
    final int divisions = (widget.maxValue / widget.step).round();
    final List<double> quickPresets = <double>[
      for (final double euros in const <double>[1000, 1500, 2000, 3000])
        widget.currency.fromEuros(euros),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (widget.title != null) ...<Widget>[
          Text(
            widget.title!,
            style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
        ],

        // Fine stepper header: [-50]  1.500 € (tappable)  [+50]
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            _StepperPillButton(
              icon: Icons.remove_rounded,
              enabled: value >= widget.step,
              onTap: () => _emitValue(value - widget.step),
            ),
            Flexible(
              child: GestureDetector(
                onTap: () => _openExactInput(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          '${formatThousandsDigits(value.round().toString())} ${widget.currency.symbol}',
                          style: tabularAmountStyle(
                            textTheme.headlineSmall?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.6,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          PixiiIcons.edit,
                          size: 14,
                          color: scheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            _StepperPillButton(
              icon: Icons.add_rounded,
              enabled: value + widget.step <= _limit,
              onTap: () => _emitValue(value + widget.step),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // High-precision slider track smooth on both iOS and Android.
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 8,
            activeTrackColor: scheme.primary,
            inactiveTrackColor: scheme.surfaceContainerHigh,
            thumbColor: scheme.primary,
            overlayColor: scheme.primary.withValues(alpha: 0.14),
            thumbShape: const RoundSliderThumbShape(
              enabledThumbRadius: 13,
              elevation: 3,
              pressedElevation: 5,
            ),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
            tickMarkShape: SliderTickMarkShape.noTickMark,
            trackShape: const RoundedRectSliderTrackShape(),
          ),
          child: Slider(
            value: onSlider,
            min: 0,
            max: widget.maxValue,
            divisions: divisions,
            onChangeStart: (_) {
              _lastHapticStep = (value / widget.step).round();
            },
            onChanged: (double v) => _emitValue(v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '0 ${widget.currency.symbol}',
                style: tabularAmountStyle(
                  textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              Text(
                '${formatThousandsDigits(widget.maxValue.round().toString())}+ ${widget.currency.symbol}',
                style: tabularAmountStyle(
                  textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // One-tap quick amount presets.
        Row(
          children: List<Widget>.generate(quickPresets.length, (int i) {
            final double p = quickPresets[i];
            final bool selected = _tappedPreset == p && value == p;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: i < quickPresets.length - 1 ? 6 : 0,
                ),
                child: GestureDetector(
                  onTap: () => _selectPreset(p),
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: selected
                          ? scheme.primary
                          : scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        formatThousandsDigits(p.round().toString()),
                        style: tabularAmountStyle(
                          TextStyle(
                            fontSize: 12.5,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: selected
                                ? scheme.onPrimary
                                : scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

/// Owns its text controller, which must outlive the closing animation.
class _ExactAmountDialog extends StatefulWidget {
  const _ExactAmountDialog({
    required this.title,
    required this.value,
    required this.currency,
  });

  final String title;
  final double value;
  final AppCurrency currency;

  @override
  State<_ExactAmountDialog> createState() => _ExactAmountDialogState();
}

class _ExactAmountDialogState extends State<_ExactAmountDialog> {
  late final TextEditingController _ctrl = TextEditingController(
    text: formatEuroAmountInput(widget.value, allowDecimals: false),
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() => Navigator.of(context).pop(parseEuroAmount(_ctrl.text));

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _ctrl,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: const <TextInputFormatter>[
          EuroAmountInputFormatter(allowDecimals: false),
        ],
        style: tabularAmountStyle(
          Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        decoration: InputDecoration(
          suffixText: widget.currency.symbol,
          hintText: formatThousandsDigits(
            widget.currency.fromEuros(1500).round().toString(),
          ),
        ),
        onSubmitted: (_) => _submit(),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('✕'),
        ),
        FilledButton(onPressed: _submit, child: const Text('OK')),
      ],
    );
  }
}

class _StepperPillButton extends StatelessWidget {
  const _StepperPillButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Opacity(
        opacity: enabled ? 1.0 : 0.35,
        child: Container(
          width: 42,
          height: 42,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: scheme.outlineVariant, width: 0.7),
          ),
          child: Icon(icon, size: 20, color: scheme.onSurface),
        ),
      ),
    );
  }
}
