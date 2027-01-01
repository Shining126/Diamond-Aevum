import 'package:diamond_aevum/app/diamond_aevum_app.dart';
import 'package:diamond_aevum/core/icons/pixii_icons.dart';
import 'package:diamond_aevum/core/state/app_settings_controller.dart';
import 'package:diamond_aevum/core/state/finance_controller.dart';
import 'package:diamond_aevum/features/onboarding/onboarding_wizard_screen.dart';
import 'package:diamond_aevum/features/security/app_lock_screen.dart';
import 'package:diamond_aevum/features/settings/widgets/data_erase_overlay.dart';
import 'package:diamond_aevum/features/shell/main_shell.dart';
import 'package:diamond_aevum/features/shell/widgets/native_ios_tab_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<(AppSettingsController, FinanceController)> openApp(
    WidgetTester tester, {
    String? pin,
  }) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(<String, Object>{
      'app_locale_code': 'it',
      'first_launch_intro_seen_v1': true,
      'onboarding_completed_v3': true,
      'usage_counting_v1': false,
      'notification_prompt_dismissed_forever_v1': true,
    });
    final AppSettingsController settings = AppSettingsController();
    final FinanceController finance = FinanceController();
    await settings.load();
    await finance.load();
    if (pin != null) await settings.setPasscode(pin);
    await tester.pumpWidget(
      DiamondAevumApp(settingsController: settings, financeController: finance),
    );
    await tester.pump(const Duration(milliseconds: 600));
    return (settings, finance);
  }

  Future<void> enterPin(WidgetTester tester, String pin) async {
    for (final String digit in pin.split('')) {
      await tester.tap(
        find.descendant(
          of: find.byType(AppLockScreen),
          matching: find.text(digit),
        ),
      );
      await tester.pump();
    }
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
  }

  void leaveAndReturn(WidgetTester tester) {
    for (final AppLifecycleState s in <AppLifecycleState>[
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
  }

  void openSheet(WidgetTester tester) {
    showModalBottomSheet<void>(
      context: tester.element(find.byType(MainShell)),
      builder: (_) => const SizedBox(
        height: 300,
        child: Center(child: TextField(key: Key('secret'), autofocus: true)),
      ),
    );
  }

  testWidgets('nothing is built behind the lock before the first unlock',
      (WidgetTester tester) async {
    await openApp(tester, pin: '1234');
    expect(find.byType(AppLockScreen), findsOneWidget);
    expect(find.byType(MainShell), findsNothing);
    await enterPin(tester, '1234');
    expect(find.byType(AppLockScreen), findsNothing);
    expect(find.byType(MainShell), findsOneWidget);
  });

  testWidgets('the lock covers an open sheet, which survives the unlock',
      (WidgetTester tester) async {
    await openApp(tester, pin: '1234');
    await enterPin(tester, '1234');
    openSheet(tester);
    await tester.pumpAndSettle();
    final Finder secret = find.byKey(const Key('secret'));
    expect(secret.hitTestable(), findsOneWidget);
    expect(tester.testTextInput.isVisible, isTrue);

    leaveAndReturn(tester);
    await tester.pump();
    // One frame is enough: no fade during which the content could be read.
    expect(
      tester
          .widget<FadeTransition>(
            find
                .ancestor(
                  of: find.byType(AppLockScreen),
                  matching: find.byType(FadeTransition),
                )
                .first,
          )
          .opacity
          .value,
      1,
    );
    expect(secret.hitTestable(), findsNothing);
    expect(tester.testTextInput.isVisible, isFalse);
    expect(find.bySemanticsLabel(RegExp('secret')), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pump(const Duration(milliseconds: 600));
    expect(secret, findsOneWidget);
    expect(find.byType(AppLockScreen), findsOneWidget);

    await enterPin(tester, '9999');
    expect(find.byType(AppLockScreen), findsOneWidget);
    await enterPin(tester, '1234');
    expect(find.byType(AppLockScreen), findsNothing);
    expect(secret.hitTestable(), findsOneWidget);
  });

  testWidgets('the iOS bar waits for a closing sheet and for the lock',
      (WidgetTester tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform_views,
      (_) async => null,
    );
    try {
      await openApp(tester, pin: '1234');
      bool hidden() =>
          tester.widget<NativeIosTabBar>(find.byType(NativeIosTabBar)).hidden;
      await enterPin(tester, '1234');
      expect(hidden(), isFalse);

      openSheet(tester);
      await tester.pump();
      expect(hidden(), isTrue);
      await tester.pump(const Duration(seconds: 1));

      Navigator.of(tester.element(find.byKey(const Key('secret')))).pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 80));
      expect(find.byKey(const Key('secret')), findsOneWidget);
      expect(hidden(), isTrue);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      expect(hidden(), isFalse);

      leaveAndReturn(tester);
      await tester.pump();
      expect(hidden(), isTrue);
    } finally {
      debugDefaultTargetPlatformOverride = null;
      tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform_views, null);
    }
  });

  testWidgets('the bin animation covers the wizard until it is over',
      (WidgetTester tester) async {
    final (AppSettingsController settings, _) = await openApp(tester);
    bool done = false;
    tester
        .state<DataEraseOverlayState>(find.byType(DataEraseOverlay))
        .play(settings.restartOnboarding)
        .then((_) => done = true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1500));
    expect(settings.onboardingCompleted, isFalse);
    expect(done, isFalse);
    expect(find.byType(OnboardingWizardScreen), findsNothing);

    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(done, isTrue);
    expect(find.byType(OnboardingWizardScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('with a passcode, notification details are opt-in and saved', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final AppSettingsController settings = AppSettingsController();
    await settings.load();
    expect(settings.showNotificationDetails, isTrue);
    await settings.setPasscode('1234');
    expect(settings.showNotificationDetails, isFalse);
    await settings.setShowNotificationDetails(true);
    final AppSettingsController reloaded = AppSettingsController();
    await reloaded.load();
    expect(reloaded.showNotificationDetails, isTrue);
  });

  testWidgets('guest shortcut needs a still, long press',
      (WidgetTester tester) async {
    int calls = 0;
    await tester.pumpWidget(
      Center(
        child: GuestLongPress(
          onLongPress: () => calls++,
          child: const ColoredBox(
            color: Color(0xFFFFFFFF),
            child: SizedBox(width: 100, height: 100),
          ),
        ),
      ),
    );
    final Offset center = tester.getCenter(find.byType(GuestLongPress));
    await tester.tapAt(center);
    await tester.pump(const Duration(seconds: 1));
    final TestGesture drag = await tester.startGesture(center);
    await drag.moveBy(const Offset(40, 0));
    await tester.pump(const Duration(seconds: 1));
    await drag.up();
    expect(calls, 0);
    final TestGesture hold = await tester.startGesture(center);
    await tester.pump(const Duration(seconds: 1));
    await hold.up();
    expect(calls, 1);
  });

  testWidgets('shaking says whether the amounts are hidden', (
    WidgetTester tester,
  ) async {
    final (AppSettingsController settings, _) = await openApp(tester);
    Future<void> shake() async {
      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        'diamond_aevum/security',
        const StandardMethodCodec().encodeMethodCall(const MethodCall('onShake')),
        (_) {},
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    await shake();
    expect(settings.amountsHidden, isFalse, reason: 'off until chosen');
    expect(find.text('Dati nascosti'), findsNothing);

    await settings.setShakeToHideEnabled(true);
    await shake();
    expect(settings.amountsHidden, isTrue);
    expect(find.text('Dati nascosti'), findsOneWidget);
    expect(find.byIcon(PixiiIcons.eyeSlash), findsWidgets);

    await shake();
    expect(settings.amountsHidden, isFalse);
    expect(find.text('Dati nascosti'), findsNothing);
    expect(find.text('Dati visibili'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Dati visibili'), findsNothing);
  });

  testWidgets('the payday alert is turned off from Permissions, Notifications', (
    WidgetTester tester,
  ) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('diamond_aevum/notifications'),
      (MethodCall call) async => true,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('diamond_aevum/notifications'),
        null,
      ),
    );
    final (AppSettingsController settings, _) = await openApp(tester);
    await settings.setNotificationsEnabled(true);
    expect(settings.paydayReminderEnabled, isTrue, reason: 'on by default');
    await tester.tap(find.text('Impostazioni').last);
    await tester.pump(const Duration(seconds: 1));
    final Finder page = find.byType(Scrollable).hitTestable().first;
    for (int i = 0; i < 20 && find.text('Notifiche').evaluate().isEmpty; i++) {
      await tester.drag(page, const Offset(0, -250));
      await tester.pump(const Duration(milliseconds: 500));
    }
    await tester.ensureVisible(find.text('Notifiche'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Avviso dello stipendio'), findsNothing);

    await tester.tap(find.text('Notifiche'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Avviso dello stipendio'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(settings.paydayReminderEnabled, isFalse);
    await tester.tap(find.byType(Switch));
    await tester.pump(const Duration(milliseconds: 300));
    expect(settings.paydayReminderEnabled, isTrue);
  });
}
