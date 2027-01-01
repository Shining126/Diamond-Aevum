import 'dart:io';

import 'package:flutter/foundation.dart';

import '../config/app_version.dart';
import '../config/site.dart';
import '../state/app_settings_controller.dart';
import 'ai_http.dart';
import 'app_logger.dart';
import 'native_file_service.dart';

enum FeedbackOutcome { sent, invalidEmail, tooMany, failed }

/// Everything the app sends to the developer's website, and nothing else.
class SiteService {
  SiteService._();

  static Future<int> _post(Uri uri, Map<String, Object> body) async =>
      (await aiHttp(
        uri,
        headers: const <String, String>{},
        jsonBody: body,
        timeout: const Duration(seconds: 20),
      ))
          .status;

  /// Replaced in tests, which must not reach the website.
  @visibleForTesting
  static Future<int> Function(Uri uri, Map<String, Object> body) post = _post;

  /// Development builds are not counted, unless they use another address.
  @visibleForTesting
  static bool countsUsage = kReleaseMode || Site.isTest;

  /// `Android 16`, `iOS 26.1`
  static Future<String> systemLabel() async {
    if (kIsWeb) return '';
    if (Platform.isAndroid) {
      final String? version = await NativeFileService.getAndroidVersion();
      return version == null ? 'Android' : 'Android $version';
    }
    if (Platform.isIOS) {
      // "Version 26.1 (Build 23B85)"
      final String? version = RegExp(r'\d+(\.\d+)*')
          .firstMatch(Platform.operatingSystemVersion)
          ?.group(0);
      return version == null ? 'iOS' : 'iOS $version';
    }
    return Platform.operatingSystem;
  }

  /// Only called when the person presses the button.
  static Future<FeedbackOutcome> sendFeedback({
    required String message,
    required String email,
    required String lang,
    required String system,
  }) async {
    final int status = await post(Site.feedback, <String, String>{
      'kind': 'report',
      'product': Site.product,
      'message': message.trim(),
      'email': email.trim(),
      'lang': lang,
      'source': 'app',
      'appVersion': AppVersion.name,
      'platform': system,
    });
    AppLogger.instance.info('SITE', 'Feedback: status=$status');
    return switch (status) {
      201 => FeedbackOutcome.sent,
      // The message is already checked: only the email can be refused.
      422 when email.trim().isNotEmpty => FeedbackOutcome.invalidEmail,
      429 => FeedbackOutcome.tooMany,
      _ => FeedbackOutcome.failed,
    };
  }

  static bool _counting = false;

  /// Tells the website that the app was opened today, once a day and only with
  /// the person's consent. Nothing tells one installation from another, so the
  /// website cannot recognise duplicates: the day is checked here. A failure is
  /// silent: the next opening retries.
  static Future<void> countUsage(
    AppSettingsController settings, {
    DateTime? now,
  }) async {
    final String day =
        (now ?? DateTime.now()).toIso8601String().substring(0, 10);
    if (!countsUsage ||
        _counting ||
        !settings.onboardingCompleted ||
        settings.usageCounting != true ||
        settings.usageCountedDay == day) {
      return;
    }
    _counting = true;
    try {
      final int status = await post(Site.usage, <String, Object>{
        'product': Site.product,
        'first': settings.usageCountedDay == null,
      });
      if (status == 201) await settings.markUsageCounted(day);
    } finally {
      _counting = false;
    }
  }
}
