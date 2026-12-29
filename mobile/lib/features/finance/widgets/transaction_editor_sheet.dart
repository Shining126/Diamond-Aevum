import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons/pixii_icons.dart';
import '../../../core/models/finance_models.dart';
import '../../../core/services/gemini_receipt_service.dart';
import '../../../core/services/native_file_service.dart';
import '../../../core/services/native_permissions_service.dart';
import '../../../core/services/receipt_scan_coordinator.dart';
import '../../../core/state/app_settings_controller.dart';
import '../../../core/state/finance_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/amount_input_formatter.dart';
import '../../../core/utils/payday_cycle.dart';
import '../../../core/widgets/adaptive_date_picker.dart';
import '../../../core/widgets/ai_provider_icons.dart';
import '../../../core/widgets/app_toast.dart';
import '../../../core/widgets/apple_surface.dart';
import '../../../l10n/app_localizations.dart';
import '../../budget/widgets/category_manager_sheet.dart';

/// Modal editor sheet for adding, updating, or deleting an income (`+`) or expense (`−`):
/// - **New transaction (`existing == null`)**: a single step with type, receipt
///   scan (expenses only, when offline OCR or Gemini AI is enabled), amount,
///   category, note and date
/// - **Edit transaction (`existing != null`)**: compact single-screen editor with
///   semantic **green (income)** or **red (expense)** amount styling.
///
/// Returns the date of the saved transaction, or `null` if nothing was saved.
Future<DateTime?> showTransactionEditorSheet({
  required BuildContext context,
  required FinanceController finance,
  required String currencySymbol,
  AppSettingsController? settings,
  FinanceTransaction? existing,
  TransactionKind initialKind = TransactionKind.expense,
  DateTime? initialDate,
  String? initialCategoryId,
}) {
  return showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    // Drawn by the sheet itself, so that it can be held in place during a scan.
    showDragHandle: false,
    builder: (BuildContext sheetContext) {
      return _TransactionEditorSheet(
        finance: finance,
        settings: settings,
        currencySymbol: currencySymbol,
        existing: existing,
        initialKind: existing?.kind ?? initialKind,
        initialDate: existing?.date ?? initialDate ?? DateTime.now(),
        initialCategoryId: initialCategoryId,
      );
    },
  );
}

class _TransactionEditorSheet extends StatefulWidget {
  const _TransactionEditorSheet({
    required this.finance,
    required this.currencySymbol,
    required this.existing,
    required this.initialKind,
    required this.initialDate,
    this.settings,
    this.initialCategoryId,
  });

  final FinanceController finance;
  final AppSettingsController? settings;
  final String currencySymbol;
  final FinanceTransaction? existing;
  final TransactionKind initialKind;
  final DateTime initialDate;
  final String? initialCategoryId;

  @override
  State<_TransactionEditorSheet> createState() =>
      _TransactionEditorSheetState();
}

class _TransactionEditorSheetState extends State<_TransactionEditorSheet> {
  late TransactionKind _kind;
  late String _categoryId;
  late DateTime _date;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _noteCtrl;

  /// Category chosen for each type, restored when switching back and forth.
  final Map<TransactionKind, String> _chosenCategory =
      <TransactionKind, String>{};

  /// Set when saving a new transaction without having chosen a category.
  bool _categoryMissing = false;

  /// `true` from the moment the camera or gallery opens until the result is in:
  /// the sheet cannot be dismissed meanwhile, only the scan can be cancelled.
  bool _scanningReceipt = false;

  /// Identifies the current scan; results of cancelled ones are ignored.
  int _scanId = 0;
  ReceiptScanEngine _scanningEngine = ReceiptScanEngine.ocr;
  ReceiptScanResult? _lastScanResult;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    _kind = widget.initialKind;
    _date = widget.initialDate;
    _amountCtrl = TextEditingController(
      text: widget.existing != null
          ? formatEuroAmountInput(widget.existing!.amount)
          : '',
    );
    _noteCtrl = TextEditingController(text: widget.existing?.note ?? '');
    _categoryId = widget.existing?.categoryId ??
        widget.initialCategoryId ??
        (_isEditing ? _defaultCategoryFor(_kind) : '');
  }

  void _setKind(TransactionKind next) {
    if (next == _kind || _scanningReceipt) return;
    setState(() {
      _chosenCategory[_kind] = _categoryId;
      _kind = next;
      _categoryId = _chosenCategory[next] ??
          (_isEditing ? _defaultCategoryFor(next) : '');
      _categoryMissing = false;
    });
  }

  static DateTime get _today => PaydayCycle.dateOnly(DateTime.now());

  void _applyScanResult(ReceiptScanResult result) {
    _lastScanResult = result;
    final ReceiptScanData? data = result.data;
    if (data != null) {
      if (data.amount != null && data.amount! > 0) {
        _amountCtrl.text = formatEuroAmountInput(data.amount!);
      }
      // A receipt cannot come from the future: that date was misread.
      if (data.date != null && !data.date!.isAfter(_today)) {
        _date = data.date!;
      }
      final String suggestedNote = data.buildSuggestedNote();
      if (suggestedNote.isNotEmpty) {
        _noteCtrl.text = suggestedNote;
      }
      HapticFeedback.mediumImpact();
    } else {
      HapticFeedback.heavyImpact();
    }
  }

  String _defaultCategoryFor(TransactionKind kind) {
    final List<FinanceCategory> cats = widget.finance.categoriesByKind(kind);
    return cats.isNotEmpty ? cats.first.id : '';
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    FocusScope.of(context).unfocus();
    final DateTime? picked = await showAdaptiveDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      // Transactions already happened; plans belong in the calendar.
      lastDate: _date.isAfter(_today) ? _date : _today,
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  Future<void> _openScanSourcePicker() async {
    final AppSettingsController? settings = widget.settings;
    if (settings == null || !settings.isAnyReceiptScanningReady) return;
    if (_scanningReceipt) return;
    FocusScope.of(context).unfocus();
    HapticFeedback.selectionClick();

    final bool ocrReady = settings.ocrReceiptEnabled;
    final bool aiReady = settings.isAiReceiptScanningReady;
    String selectedEngineId = settings.effectiveReceiptEngine;

    final AppLocalizations l10n = AppLocalizations.of(context);
    final ({String source, ReceiptScanEngine engine})? choice =
        await showModalBottomSheet<({String source, ReceiptScanEngine engine})>(
      context: context,
      builder: (BuildContext pickerCtx) {
        final ColorScheme scheme = Theme.of(pickerCtx).colorScheme;
        final TextTheme textTheme = Theme.of(pickerCtx).textTheme;
        return StatefulBuilder(
          builder: (BuildContext _, StateSetter setLocal) {
            final ReceiptScanEngine resolvedEngine = selectedEngineId == 'ai'
                ? ReceiptScanEngine.gemini
                : ReceiptScanEngine.ocr;
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    EditorialEyebrow(
                      resolvedEngine == ReceiptScanEngine.ocr
                          ? l10n.settingsOcrRowTitle
                          : l10n.settingsProAiEyebrow,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.receiptScanButton,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                      ),
                    ),
                    if (ocrReady && aiReady) ...<Widget>[
                      const SizedBox(height: 14),
                      AppleSegmentedControl<String>(
                        values: const <String>['ocr', 'ai'],
                        selected: selectedEngineId,
                        labelBuilder: (String id) => id == 'ai'
                            ? l10n.settingsReceiptEngineAi
                            : l10n.settingsReceiptEngineOcr,
                        onChanged: (String v) {
                          setLocal(() => selectedEngineId = v);
                          settings.setPreferredReceiptEngine(v);
                        },
                      ),
                    ],
                    const SizedBox(height: 16),
                    AppleGroupedCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: <Widget>[
                          AppleListRow(
                            icon: PixiiIcons.camera,
                            iconColor: scheme.onSurface,
                            useMonochromeIcon: true,
                            title: l10n.avatarTakePhoto,
                            showDivider: true,
                            onTap: () => Navigator.of(pickerCtx).pop((
                              source: 'camera',
                              engine: resolvedEngine,
                            )),
                          ),
                          AppleListRow(
                            icon: PixiiIcons.gallery,
                            iconColor: scheme.onSurface,
                            useMonochromeIcon: true,
                            title: l10n.avatarChooseGallery,
                            onTap: () => Navigator.of(pickerCtx).pop((
                              source: 'gallery',
                              engine: resolvedEngine,
                            )),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (choice == null || !mounted) return;
    await _runReceiptScan(source: choice.source, engine: choice.engine);
  }

  void _cancelScan() {
    HapticFeedback.selectionClick();
    setState(() {
      _scanId++;
      _scanningReceipt = false;
    });
  }

  Future<void> _runReceiptScan({
    required String source,
    required ReceiptScanEngine engine,
  }) async {
    final AppSettingsController? settings = widget.settings;
    if (settings == null) return;
    if (engine == ReceiptScanEngine.gemini && !settings.hasGeminiApiKey) return;

    final int scanId = ++_scanId;
    bool isCancelled() => !mounted || scanId != _scanId;
    // Set before the camera or gallery opens: loading a large photo takes time,
    // and on iOS 26 the "Use Photo" tap can leak through to this sheet.
    setState(() {
      _scanningReceipt = true;
      _scanningEngine = engine;
      _lastScanResult = null;
    });

    ReceiptScanResult? result;
    try {
      result = await _pickAndScan(settings, source, engine, isCancelled);
    } finally {
      if (!isCancelled()) {
        setState(() {
          _scanningReceipt = false;
          if (result != null) _applyScanResult(result);
        });
      }
    }
  }

  /// Returns `null` when the user backs out or a permission is missing.
  Future<ReceiptScanResult?> _pickAndScan(
    AppSettingsController settings,
    String source,
    ReceiptScanEngine engine,
    bool Function() isCancelled,
  ) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    String? imagePath;

    if (source == 'camera') {
      bool allowed = await NativePermissionsService.getCameraStatus();
      if (!allowed || !settings.cameraPermissionAsked) {
        allowed = await NativePermissionsService.requestCameraPermission();
        await settings.saveCameraPermission(granted: allowed);
      }
      if (!mounted || isCancelled()) return null;
      if (!allowed) {
        showAppToast(context, l10n.permissionCameraDeniedToast);
        return null;
      }
      final CameraCaptureResult capture =
          await NativeFileService.takeCameraPhoto(preferRearCamera: true);
      if (!mounted || isCancelled()) return null;
      if (capture.hasError) {
        showAppToast(context, l10n.avatarCameraErrorToast);
        return null;
      }
      imagePath = capture.path;
    } else {
      bool allowed = await NativePermissionsService.getGalleryStatus();
      if (!allowed || !settings.galleryPermissionAsked) {
        allowed = await NativePermissionsService.requestGalleryPermission();
        await settings.saveGalleryPermission(granted: allowed);
      }
      if (!mounted || isCancelled()) return null;
      if (!allowed) {
        showAppToast(context, l10n.permissionGalleryDeniedToast);
        return null;
      }
      imagePath = await NativeFileService.pickGalleryImage();
    }

    if (isCancelled() || imagePath == null) return null;
    // The native side reports an unreadable photo as an empty path.
    if (imagePath.isEmpty) {
      return const ReceiptScanResult.failure('image_invalid');
    }

    return ReceiptScanCoordinator.scan(
      engine: engine,
      imagePath: imagePath,
      apiKey: settings.geminiApiKey,
      enhanceOcrImage: settings.ocrEnhanceImage,
      deleteSourceAfter: true,
      isCancelled: isCancelled,
      notificationTitle: l10n.receiptScanNotifTitle,
      notificationBodyBuilder: (ReceiptScanResult r) {
        if (!r.isSuccess || r.data == null) return l10n.receiptScanNotifError;
        if (!settings.showNotificationDetails) {
          return l10n.receiptScanNotifReadyFallback;
        }
        final String summary = ReceiptScanCoordinator.formatNotificationSummary(
          r.data!,
          widget.currencySymbol,
        );
        return summary.isEmpty
            ? l10n.receiptScanNotifReadyFallback
            : '$summary · ${l10n.receiptScanNotifReadyFallback}';
      },
    );
  }

  String _scanErrorLabel(AppLocalizations l10n, ReceiptScanResult res) {
    return switch (res.errorCode) {
      'ocr_empty' => l10n.receiptScanErrorOcrEmpty,
      'invalid_key' => l10n.receiptScanErrorInvalidKey,
      'quota' => l10n.receiptScanErrorQuota,
      'network' || 'server_overload' => l10n.receiptScanErrorNetwork,
      _ => l10n.receiptScanErrorGeneric,
    };
  }

  Future<void> _save() async {
    final double? amount = parseEuroAmount(_amountCtrl.text);
    if (_categoryId.isEmpty) {
      HapticFeedback.heavyImpact();
      setState(() => _categoryMissing = true);
      return;
    }
    if (amount == null || amount <= 0) return;

    HapticFeedback.mediumImpact();
    if (!_isEditing) {
      await widget.finance.addTransaction(
        kind: _kind,
        categoryId: _categoryId,
        amount: amount,
        date: _date,
        note: _noteCtrl.text,
      );
    } else {
      await widget.finance.updateTransaction(
        widget.existing!.copyWith(
          kind: _kind,
          categoryId: _categoryId,
          amount: amount,
          date: _date,
          note: _noteCtrl.text,
        ),
      );
    }
    if (mounted) Navigator.of(context).pop(_date);
  }

  Future<void> _delete() async {
    if (widget.existing == null) return;
    HapticFeedback.mediumImpact();
    await widget.finance.deleteTransaction(widget.existing!.id);
    if (mounted) Navigator.of(context).pop();
  }

  /// Compact `− Expense | + Income` switch, with the active one lit.
  Widget _buildKindPills(AppLocalizations l10n) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    Widget pill(TransactionKind kind, String label, Color color) {
      final bool active = kind == _kind;
      return Semantics(
        button: true,
        selected: active,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            if (!active) HapticFeedback.selectionClick();
            _setKind(kind);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: active ? 0.16 : 0),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: active
                    ? color
                    : scheme.onSurfaceVariant.withValues(alpha: 0.7),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          pill(
            TransactionKind.expense,
            '− ${l10n.commonExpenseSingle}',
            AppTheme.expenseColor(scheme.brightness),
          ),
          pill(
            TransactionKind.income,
            '+ ${l10n.commonIncomeSingle}',
            AppTheme.incomeColor(scheme.brightness),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryPicker(
    AppLocalizations l10n,
    List<FinanceCategory> cats,
  ) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                _categoryMissing
                    ? l10n.financeChooseCategory
                    : l10n.commonCategory,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: _categoryMissing
                          ? AppTheme.expenseColor(scheme.brightness)
                          : scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
            TextButton.icon(
              onPressed: () {
                HapticFeedback.selectionClick();
                showCategoryManagerSheet(
                  context: context,
                  finance: widget.finance,
                  initialKind: _kind,
                );
              },
              style: TextButton.styleFrom(
                minimumSize: const Size(0, 34),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                textStyle: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              icon: Icon(PixiiIcons.edit, size: 13),
              label: Text(l10n.commonEdit),
            ),
          ],
        ),
        _CategoryStrip(
          key: ValueKey<TransactionKind>(_kind),
          categories: cats,
          selectedId: _categoryId,
          onSelected: (String id) => setState(() {
            _categoryId = id;
            _categoryMissing = false;
          }),
        ),
      ],
    );
  }

  Widget _buildCreateView(
    BuildContext context,
    AppLocalizations l10n,
    List<FinanceCategory> cats,
  ) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();
    // Receipts are always expenses.
    final bool scanReady = _kind == TransactionKind.expense &&
        (widget.settings?.isAnyReceiptScanningReady ?? false);
    final bool prefersAi =
        (widget.settings?.effectiveReceiptEngine ?? 'ocr') == 'ai';

    final TextStyle amountTextStyle = tabularAmountStyle(
      TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        letterSpacing: -1.0,
        color: scheme.onSurface,
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.financeAddTransaction,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            _buildKindPills(l10n),
          ],
        ),

        // Scan receipt action card (on-device offline OCR or Gemini AI)
        if (scanReady) ...<Widget>[
          const SizedBox(height: 14),
          AppleGroupedCard(
            tintSoft: true,
            padding: EdgeInsets.zero,
            child: InkWell(
              onTap: _scanningReceipt ? null : _openScanSourcePicker,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 34,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: _scanningReceipt
                          ? SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: scheme.onSurface,
                              ),
                            )
                          : Icon(
                              prefersAi
                                  ? PixiiIcons.receiptScan
                                  : PixiiIcons.ocrScan,
                              size: 18,
                              color: scheme.onSurface,
                            ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            _scanningReceipt
                                ? (_scanningEngine == ReceiptScanEngine.ocr
                                    ? l10n.receiptScanAnalyzingOcr
                                    : l10n.receiptScanAnalyzing)
                                : l10n.receiptScanButton,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _scanningReceipt
                                ? (_scanningEngine == ReceiptScanEngine.ocr
                                    ? l10n.receiptScanAnalyzingOcrSub
                                    : l10n.receiptScanAnalyzingSub)
                                : (prefersAi
                                    ? l10n.receiptScanButtonSub
                                    : l10n.receiptScanButtonSubOcr),
                            style: TextStyle(
                              fontSize: 12,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_scanningReceipt)
                      TextButton(
                        onPressed: _cancelScan,
                        child: Text(l10n.commonCancel),
                      )
                    else if (prefersAi)
                      const AiProviderIcon(
                        provider: AiProviderKind.gemini,
                        size: 18,
                      )
                    else
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'OCR',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],

        // Receipt scan outcome banner (confirmation or warning)
        if (scanReady && _lastScanResult != null) ...<Widget>[
          const SizedBox(height: 10),
          Builder(
            builder: (BuildContext _) {
              final ReceiptScanResult res = _lastScanResult!;
              final bool ok = res.isSuccess;
              final bool missingAmount = ok && res.data?.amount == null;
              final Color accent = !ok
                  ? AppTheme.expenseColor(scheme.brightness)
                  : missingAmount
                      ? AppTheme.paydayAmber
                      : AppTheme.incomeColor(scheme.brightness);
              final String msg = !ok
                  ? _scanErrorLabel(l10n, res)
                  : missingAmount
                      ? l10n.receiptScanMissingAmountHint
                      : l10n.receiptScanConfirmHint;
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: accent.withValues(alpha: 0.35),
                    width: 0.8,
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      ok ? PixiiIcons.checkCircle : PixiiIcons.info,
                      size: 17,
                      color: accent,
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        msg,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: scheme.onSurface,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
        const SizedBox(height: 10),

        // Amount input
        TextField(
          controller: _amountCtrl,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: false,
          ),
          inputFormatters: const <TextInputFormatter>[
            EuroAmountInputFormatter(),
          ],
          textAlign: TextAlign.center,
          style: amountTextStyle,
          decoration: InputDecoration(
            hintText: '0,00',
            // Keeps sign and currency in sight while the field is empty.
            floatingLabelBehavior: FloatingLabelBehavior.always,
            hintStyle: amountTextStyle.copyWith(
              color: scheme.onSurfaceVariant.withValues(alpha: 0.48),
            ),
            prefixText: _kind == TransactionKind.income ? '+ ' : '− ',
            prefixStyle: amountTextStyle.copyWith(
              fontSize: 28,
              color: scheme.onSurfaceVariant,
            ),
            suffixText: widget.currencySymbol,
            suffixStyle: amountTextStyle.copyWith(
              fontSize: 26,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: 8),

        _buildCategoryPicker(l10n, cats),
        const SizedBox(height: 8),

        // Description / Note
        Text(
          '${l10n.commonNote} (${l10n.commonOptional})',
          style: textTheme.labelMedium?.copyWith(
            color: scheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _noteCtrl,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            hintText: l10n.financeNoteHint,
            prefixIcon: Icon(PixiiIcons.tag, size: 18),
          ),
        ),
        const SizedBox(height: 10),

        // Date (defaults to today; native iOS wheel / Android picker)
        AppleGroupedCard(
          tintSoft: true,
          padding: EdgeInsets.zero,
          child: AppleListRow(
            icon: PixiiIcons.calendar,
            iconColor: scheme.onSurface,
            useMonochromeIcon: true,
            title: l10n.commonDate,
            trailingText: DateFormat.yMMMd(localeName).format(_date),
            onTap: _pickDate,
          ),
        ),
        const SizedBox(height: 12),

        FilledButton(
          onPressed: _scanningReceipt ? null : _save,
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }

  Widget _buildEditView(
    BuildContext context,
    AppLocalizations l10n,
    List<FinanceCategory> cats,
  ) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String localeName = Localizations.localeOf(context).toLanguageTag();

    final Color kindColor = _kind == TransactionKind.income
        ? AppTheme.incomeColor(scheme.brightness)
        : AppTheme.expenseColor(scheme.brightness);

    final TextStyle amountTextStyle = tabularAmountStyle(
      TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        letterSpacing: -1.0,
        color: kindColor,
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.financeEditTransaction,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
            ),
            IconButton(
              onPressed: _delete,
              tooltip: l10n.commonDelete,
              icon: Icon(
                PixiiIcons.delete,
                color: AppTheme.expenseColor(scheme.brightness),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        AppleSegmentedControl<TransactionKind>(
          values: const <TransactionKind>[
            TransactionKind.expense,
            TransactionKind.income,
          ],
          selected: _kind,
          labelBuilder: (TransactionKind k) => k == TransactionKind.expense
              ? '−  ${l10n.commonExpenseSingle}'
              : '+  ${l10n.commonIncomeSingle}',
          onChanged: _setKind,
        ),
        const SizedBox(height: 16),

        TextField(
          controller: _amountCtrl,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: false,
          ),
          inputFormatters: const <TextInputFormatter>[
            EuroAmountInputFormatter(),
          ],
          textAlign: TextAlign.center,
          style: amountTextStyle,
          decoration: InputDecoration(
            hintText: '0,00',
            // Keeps sign and currency in sight while the field is empty.
            floatingLabelBehavior: FloatingLabelBehavior.always,
            hintStyle: amountTextStyle.copyWith(
              color: kindColor.withValues(alpha: 0.42),
            ),
            prefixText: _kind == TransactionKind.income ? '+ ' : '− ',
            prefixStyle: amountTextStyle.copyWith(
              fontSize: 28,
              color: kindColor,
            ),
            suffixText: widget.currencySymbol,
            suffixStyle: amountTextStyle.copyWith(
              fontSize: 26,
              color: kindColor,
            ),
          ),
        ),
        const SizedBox(height: 18),

        _buildCategoryPicker(l10n, cats),
        const SizedBox(height: 16),

        AppleGroupedCard(
          padding: EdgeInsets.zero,
          child: AppleListRow(
            icon: PixiiIcons.calendar,
            iconColor: scheme.primary,
            title: l10n.commonDate,
            trailingText: DateFormat.yMMMd(localeName).format(_date),
            onTap: _pickDate,
          ),
        ),
        const SizedBox(height: 12),

        TextField(
          controller: _noteCtrl,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: '${l10n.commonNote} (${l10n.commonOptional})',
            hintText: l10n.financeNoteHint,
            prefixIcon: Icon(PixiiIcons.tag, size: 18),
          ),
        ),
        const SizedBox(height: 18),

        FilledButton(
          onPressed: _save,
          child: Text(l10n.commonSave),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return AnimatedBuilder(
      animation: widget.finance,
      builder: (BuildContext context, Widget? _) {
        final List<FinanceCategory> cats =
            widget.finance.categoriesForPicking(_kind);
        if (cats.isNotEmpty &&
            !cats.any((FinanceCategory c) => c.id == _categoryId)) {
          _categoryId = _isEditing ? cats.first.id : '';
        }

        final ThemeData theme = Theme.of(context);
        // During a scan neither a tap outside, nor back, nor a downward drag
        // may close the sheet: the result appears right here.
        return PopScope(
          canPop: !_scanningReceipt,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragStart: _scanningReceipt ? (_) {} : null,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SizedBox(
                  height: kMinInteractiveDimension,
                  child: Center(
                    child: Container(
                      width: 32,
                      height: 4,
                      decoration: BoxDecoration(
                        color: theme.bottomSheetTheme.dragHandleColor ??
                            theme.colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 4,
                      bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                    ),
                    child: SingleChildScrollView(
                      child: _isEditing
                          ? _buildEditView(context, l10n, cats)
                          : _buildCreateView(context, l10n, cats),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Single row of categories that scrolls sideways, so that the fields below
/// stay visible with the keyboard open.
class _CategoryStrip extends StatefulWidget {
  const _CategoryStrip({
    super.key,
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });

  final List<FinanceCategory> categories;
  final String selectedId;
  final ValueChanged<String> onSelected;

  @override
  State<_CategoryStrip> createState() => _CategoryStripState();
}

class _CategoryStripState extends State<_CategoryStrip> {
  static const double _tileWidth = 70;

  late final ScrollController _scroll;

  @override
  void initState() {
    super.initState();
    // Opens on the selected category, with the previous one in sight.
    final int index = widget.categories
        .indexWhere((FinanceCategory c) => c.id == widget.selectedId);
    _scroll = ScrollController(
      initialScrollOffset: index <= 1 ? 0 : (index - 1) * _tileWidth,
    );
  }

  @override
  void didUpdateWidget(_CategoryStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A category just created comes first: bring it into view.
    if (widget.categories.length > oldWidget.categories.length &&
        _scroll.hasClients) {
      _scroll.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 66,
      child: ListView.builder(
        controller: _scroll,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        itemExtent: _tileWidth,
        itemCount: widget.categories.length,
        itemBuilder: (BuildContext _, int index) {
          final FinanceCategory cat = widget.categories[index];
          final bool selected = cat.id == widget.selectedId;
          return Semantics(
            button: true,
            selected: selected,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                widget.onSelected(cat.id);
              },
              child: Container(
                margin: const EdgeInsets.only(right: 4),
                padding: const EdgeInsets.fromLTRB(3, 5, 3, 2),
                decoration: BoxDecoration(
                  color: selected ? scheme.surfaceContainerHighest : null,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: selected ? scheme.primary : Colors.transparent,
                    width: 1.4,
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    Container(
                      width: 28,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: cat.color.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(
                        PixiiIcons.resolveCategory(cat.iconKey),
                        size: 16,
                        color: cat.color,
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          cat.localizedName(l10n),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          textScaler: TextScaler.noScaling,
                          style: TextStyle(
                            fontSize: 10.5,
                            height: 1.1,
                            letterSpacing: -0.2,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
