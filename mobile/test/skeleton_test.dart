import 'dart:async';

import 'package:diamond_aevum/app/diamond_aevum_app.dart';
import 'package:diamond_aevum/core/models/finance_models.dart';
import 'package:diamond_aevum/core/services/native_security_service.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/core/widgets/skeleton.dart';
import 'package:diamond_aevum/features/onboarding/onboarding_wizard_screen.dart';
import 'package:diamond_aevum/features/security/app_lock_screen.dart';
import 'package:diamond_aevum/features/shell/main_shell.dart';
import 'package:diamond_aevum/features/shell/widgets/shell_skeleton.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const MethodChannel _security = MethodChannel('diamond_aevum/security');

void _phone(WidgetTester tester) {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
}

void main() {
  /// Opens the app while the secure storage has not answered yet.
  Future<(Completer<void>, AppSettingsController, FinanceController)> open(
    WidgetTester tester, {
    bool setUp = true,
  }) async {
    _phone(tester);
    SharedPreferences.setMockInitialValues(<String, Object>{
      'app_locale_code': 'it',
      'first_launch_intro_seen_v1': true,
      'onboarding_completed_v3': setUp,
      'usage_counting_v1': false,
      'notification_prompt_dismissed_forever_v1': true,
    });
    final Completer<void> storage = Completer<void>();
    final TestDefaultBinaryMessenger messenger =
        tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_security, (MethodCall call) async {
      if (call.method.toLowerCase().contains('read')) await storage.future;
      return null;
    });
    NativeSecurityService.secureStorageEnabledInTests = true;
    addTearDown(() {
      NativeSecurityService.secureStorageEnabledInTests = false;
      messenger.setMockMethodCallHandler(_security, null);
    });
    final AppSettingsController settings = AppSettingsController();
    final FinanceController finance = FinanceController();
    await tester.pumpWidget(
      DiamondAevumApp(settingsController: settings, financeController: finance),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    return (storage, settings, finance);
  }

  testWidgets('a slow start shows the skeleton, then the Home page',
      (WidgetTester tester) async {
    final (Completer<void> storage, AppSettingsController settings, _) =
        await open(tester);
    expect(settings.isLoaded, isFalse);
    expect(find.byType(ShellSkeleton), findsOneWidget);
    expect(find.textContaining('€'), findsNothing);
    expect(tester.takeException(), isNull);

    storage.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(ShellSkeleton), findsNothing);
    expect(find.byType(MainShell), findsOneWidget);
  });

  testWidgets('a first setup never sees the outline of the Home page',
      (WidgetTester tester) async {
    final (Completer<void> storage, _, _) = await open(tester, setUp: false);
    expect(find.byType(ShellSkeleton), findsNothing);
    storage.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(OnboardingWizardScreen), findsOneWidget);
  });

  testWidgets('with a passcode the lock comes before late data',
      (WidgetTester tester) async {
    _phone(tester);
    SharedPreferences.setMockInitialValues(<String, Object>{
      'app_locale_code': 'it',
      'onboarding_completed_v3': true,
      'usage_counting_v1': false,
      'notification_prompt_dismissed_forever_v1': true,
    });
    final AppSettingsController settings = AppSettingsController();
    await settings.load();
    await settings.setPasscode('1234');
    await tester.pumpWidget(
      DiamondAevumApp(
        settingsController: settings,
        financeController: _LateFinance(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(AppLockScreen), findsOneWidget);
    expect(find.byType(MainShell), findsNothing);
  });

  testWidgets('late amounts keep the skeleton on screen',
      (WidgetTester tester) async {
    _phone(tester);
    SharedPreferences.setMockInitialValues(<String, Object>{
      'app_locale_code': 'it',
      'onboarding_completed_v3': true,
      'usage_counting_v1': false,
      'notification_prompt_dismissed_forever_v1': true,
    });
    final AppSettingsController settings = AppSettingsController();
    await settings.load();
    final _LateFinance finance = _LateFinance();
    await tester.pumpWidget(
      DiamondAevumApp(settingsController: settings, financeController: finance),
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(ShellSkeleton), findsOneWidget);
    finance.arrive();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(ShellSkeleton), findsNothing);
    expect(find.byType(MainShell), findsOneWidget);
  });

  testWidgets('with less motion the skeleton stays still',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: Material(child: SkeletonRow()),
        ),
      ),
    );
    // Would time out if the light kept moving.
    await tester.pumpAndSettle();
    expect(find.byType(SkeletonBlock), findsNWidgets(2));
  });

  testWidgets('a request to a server shows the skeleton of each section',
      (WidgetTester tester) async {
    _phone(tester);
    SharedPreferences.setMockInitialValues(<String, Object>{
      'app_locale_code': 'it',
      'onboarding_completed_v3': true,
      'usage_counting_v1': false,
      'notification_prompt_dismissed_forever_v1': true,
    });
    final AppSettingsController settings = AppSettingsController();
    final FinanceController finance = FinanceController();
    await settings.load();
    await finance.load();
    await tester.pumpWidget(
      DiamondAevumApp(settingsController: settings, financeController: finance),
    );
    Future<void> settle() async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 600));
    }

    await settle();
    expect(find.byType(SkeletonShimmer), findsNothing);

    final Completer<void> answer = Completer<void>();
    final Future<void> request = finance.whileFetching(() => answer.future);
    await settle();
    for (final String tab in <String>[
      'Home',
      'Finanza',
      'Grafico',
      'Calendario',
    ]) {
      await tester.tap(find.text(tab).last);
      await settle();
      expect(find.byType(SkeletonShimmer), findsWidgets, reason: tab);
      expect(tester.takeException(), isNull, reason: tab);
    }

    answer.complete();
    await request;
    await settle();
    expect(find.byType(SkeletonShimmer), findsNothing);
  });

  test('saved data stays visible, and a failed request ends the wait',
      () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final FinanceController finance = FinanceController();
    await finance.load();
    final Completer<void> answer = Completer<void>();
    final Future<void> failing = expectLater(
      finance.whileFetching(() => answer.future),
      throwsStateError,
    );
    expect(finance.isAwaitingData, isTrue);
    answer.completeError(StateError('offline'));
    await failing;
    expect(finance.isAwaitingData, isFalse);

    await finance.addTransaction(
      kind: TransactionKind.expense,
      categoryId: 'exp_leisure',
      amount: 12,
      date: DateTime(2027),
    );
    await finance.whileFetching(() async {
      expect(finance.isAwaitingData, isFalse);
    });
  });

  test('two readings at once become a single one', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final FinanceController first = FinanceController();
    await first.load();
    await first.addTransaction(
      kind: TransactionKind.expense,
      categoryId: 'exp_leisure',
      amount: 12,
      date: DateTime(2027),
    );
    final FinanceController again = FinanceController();
    final Future<void> one = again.load();
    expect(identical(one, again.load()), isTrue);
    await one;
    expect(again.transactions, hasLength(1));
  });
}

class _LateFinance extends FinanceController {
  bool _here = false;

  @override
  bool get isLoaded => _here;

  @override
  Future<void> load() async {}

  void arrive() {
    _here = true;
    notifyListeners();
  }
}
