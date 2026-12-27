import 'package:flutter/foundation.dart';

import '../models/finance_models.dart';
import '../utils/amount_input_formatter.dart';
import 'gemini_receipt_service.dart';
import 'native_notifications_service.dart';
import 'ocr_receipt_service.dart';

enum ReceiptScanEngine { ocr, gemini }

class PendingReceiptReview {
  const PendingReceiptReview({
    required this.kind,
    required this.categoryId,
    required this.result,
    required this.engine,
  });

  final TransactionKind kind;
  final String categoryId;
  final ReceiptScanResult result;
  final ReceiptScanEngine engine;
}

/// Coordina la scansione scontrini (sia **OCR nativo locale** sia **Gemini AI**)
/// in modo disaccoppiato dal lifecycle del bottom sheet: anche se l'utente chiude
/// il modale durante un'analisi AI, l'analisi prosegue, invia una notifica locale
/// al termine e rende disponibile il risultato per la conferma immediata in app.
class ReceiptScanCoordinator extends ChangeNotifier {
  ReceiptScanCoordinator._();

  static final ReceiptScanCoordinator instance = ReceiptScanCoordinator._();

  bool _isScanning = false;
  ReceiptScanEngine _activeEngine = ReceiptScanEngine.ocr;
  PendingReceiptReview? _pendingReview;

  bool get isScanning => _isScanning;
  ReceiptScanEngine get activeEngine => _activeEngine;
  PendingReceiptReview? get pendingReview => _pendingReview;

  Future<ReceiptScanResult> startScan({
    required ReceiptScanEngine engine,
    required String imagePath,
    required TransactionKind kind,
    required String categoryId,
    required bool deleteSourceAfter,
    String? apiKey,
    bool enhanceOcrImage = true,
    String notificationTitle = '',
    String Function(ReceiptScanResult res)? notificationBodyBuilder,
    bool notifyWhenDone = false,
  }) async {
    _isScanning = true;
    _activeEngine = engine;
    _pendingReview = null;
    notifyListeners();

    final ReceiptScanResult res = switch (engine) {
      ReceiptScanEngine.ocr => await OcrReceiptService.analyzeReceiptImage(
          imagePath: imagePath,
          enhanceImage: enhanceOcrImage,
          deleteSourceAfter: deleteSourceAfter,
        ),
      ReceiptScanEngine.gemini => await GeminiReceiptService.analyzeReceiptImage(
          imagePath: imagePath,
          apiKey: apiKey ?? '',
          deleteSourceAfter: deleteSourceAfter,
        ),
    };

    _isScanning = false;
    _pendingReview = PendingReceiptReview(
      kind: kind,
      categoryId: categoryId,
      result: res,
      engine: engine,
    );
    notifyListeners();

    if (notifyWhenDone &&
        notificationTitle.isNotEmpty &&
        notificationBodyBuilder != null) {
      await NativeNotificationsService.showLocalNotification(
        title: notificationTitle,
        body: notificationBodyBuilder(res),
      );
    }

    return res;
  }

  PendingReceiptReview? consumePendingReview() {
    final PendingReceiptReview? current = _pendingReview;
    _pendingReview = null;
    if (current != null) notifyListeners();
    return current;
  }

  void clearPendingReview() {
    if (_pendingReview != null) {
      _pendingReview = null;
      notifyListeners();
    }
  }

  static String formatNotificationSummary(
    ReceiptScanData data,
    String fallbackCurrency,
  ) {
    final List<String> parts = <String>[];
    if (data.amount != null) {
      parts.add('${formatEuroAmountInput(data.amount!)} $fallbackCurrency');
    }
    if (data.merchant != null && data.merchant!.isNotEmpty) {
      parts.add(data.merchant!);
    }
    return parts.join(' · ');
  }
}
