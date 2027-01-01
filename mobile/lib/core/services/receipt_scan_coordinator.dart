import 'package:flutter/widgets.dart';

import '../models/receipt_engine.dart';
import '../utils/amount_input_formatter.dart';
import 'chatgpt_receipt_service.dart';
import 'claude_receipt_service.dart';
import 'gemini_receipt_service.dart';
import 'local_receipt_service.dart';
import 'native_notifications_service.dart';
import 'ocr_receipt_service.dart';

/// Runs receipt scans (native OCR, Gemini, Claude, ChatGPT or the user's model) for the
/// transaction editor, which stays open and shows both progress and result.
///
/// A system notification is posted only when the user has left the app in the
/// meantime: with the editor on screen it would repeat what is already visible.
class ReceiptScanCoordinator {
  ReceiptScanCoordinator._();

  static bool get _appInBackground =>
      switch (WidgetsBinding.instance.lifecycleState) {
        AppLifecycleState.hidden ||
        AppLifecycleState.paused ||
        AppLifecycleState.detached =>
          true,
        _ => false,
      };

  static Future<ReceiptScanResult> scan({
    required ReceiptScanEngine engine,
    required String imagePath,
    required bool deleteSourceAfter,
    required bool Function() isCancelled,
    required String notificationTitle,
    required String Function(ReceiptScanResult res) notificationBodyBuilder,
    String? apiKey,
    LocalModelConfig? localModel,
    bool enhanceOcrImage = true,
  }) async {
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
      ReceiptScanEngine.claude => await ClaudeReceiptService.analyzeReceiptImage(
          imagePath: imagePath,
          apiKey: apiKey ?? '',
          deleteSourceAfter: deleteSourceAfter,
        ),
      ReceiptScanEngine.chatgpt =>
        await ChatGptReceiptService.analyzeReceiptImage(
          imagePath: imagePath,
          apiKey: apiKey ?? '',
          deleteSourceAfter: deleteSourceAfter,
        ),
      ReceiptScanEngine.local => await LocalReceiptService.analyzeReceiptImage(
          imagePath: imagePath,
          config: localModel!,
          deleteSourceAfter: deleteSourceAfter,
        ),
    };

    if (_appInBackground && !isCancelled()) {
      await NativeNotificationsService.showLocalNotification(
        title: notificationTitle,
        body: notificationBodyBuilder(res),
      );
    }
    return res;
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
