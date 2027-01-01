import AVFoundation
import CoreImage
import EventKit
import Flutter
import ImageIO
import LocalAuthentication
import Photos
import PhotosUI
import Security
import UIKit
import UniformTypeIdentifiers
import UserNotifications
import Vision

private extension Notification.Name {
  static let diamondAevumShakeDetected = Notification.Name("diamondAevumShakeDetected")
}

/// Broadcasts device shake gestures to the active Flutter security bridge.
extension UIWindow {
  open override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
    super.motionEnded(motion, with: event)
    if motion == .motionShake {
      NotificationCenter.default.post(name: .diamondAevumShakeDetected, object: nil)
    }
  }
}

/// Main iOS application delegate registering native UIKit views and platform channels:
/// - `diamond_aevum/ios_tab_bar`: Native UIKit `UITabBar` with iOS 26 Liquid Glass support.
/// - `diamond_aevum/notifications`: `UNUserNotificationCenter` permissions and foreground banners.
/// - `diamond_aevum/permissions`: Camera (`AVCaptureDevice`) and Photo Library (`PHPhotoLibrary`).
/// - `diamond_aevum/security`: Face ID / Touch ID (`LAContext`), shake gestures, blur privacy shield,
///   and hardware-protected iOS Keychain storage.
/// - `diamond_aevum/files`: Share sheet export, bounded document import, `PHPicker`, camera capture,
///   and offline Apple Vision (`VNRecognizeTextRequest`) receipt OCR.
/// - `diamond_aevum/calendar`: Two-way device calendar integration via Apple `EventKit`.
/// - `diamond_aevum/widget`: What the home screen widget shows, in `WidgetStore`.
/// - `diamond_aevum/alerts`: System `UIAlertController`, drawn in Liquid Glass by iOS 26.
@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private static let keychainService = "com.diamondaevum.diamond_aevum.secure"
  private var notificationChannel: FlutterMethodChannel?
  private var permissionsChannel: FlutterMethodChannel?
  private var securityChannel: FlutterMethodChannel?
  private var filesChannel: FlutterMethodChannel?
  private var filesBridge: NativeIosFilesBridge?
  private var calendarChannel: FlutterMethodChannel?
  private var calendarBridge: NativeIosCalendarBridge?
  private var alertsChannel: FlutterMethodChannel?
  private var widgetChannel: FlutterMethodChannel?
  private var shakeObserver: NSObjectProtocol?
  private var resignActiveObserver: NSObjectProtocol?
  private var becomeActiveObserver: NSObjectProtocol?
  private var privacyShieldEnabled: Bool = false
  private var privacyShieldView: UIVisualEffectView?
  private var activeSystemModalCount: Int = 0

  private func beginSystemModal() {
    activeSystemModalCount += 1
    hidePrivacyShield()
  }

  private func endSystemModal() {
    activeSystemModalCount = max(0, activeSystemModalCount - 1)
  }

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    if #available(iOS 14.0, *) {
      completionHandler([.banner, .sound, .list])
    } else {
      completionHandler([.alert, .sound])
    }
  }

  override func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    if response.actionIdentifier == Self.paydaySnoozeAction {
      Self.snoozePayday(completion: completionHandler)
    } else {
      completionHandler()
    }
  }

  deinit {
    if let observer = shakeObserver {
      NotificationCenter.default.removeObserver(observer)
    }
    if let observer = resignActiveObserver {
      NotificationCenter.default.removeObserver(observer)
    }
    if let observer = becomeActiveObserver {
      NotificationCenter.default.removeObserver(observer)
    }
  }

  private func keyWindow() -> UIWindow? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    return scenes.flatMap { $0.windows }.first(where: { $0.isKeyWindow })
      ?? scenes.flatMap { $0.windows }.first
  }

  private func showPrivacyShield() {
    guard privacyShieldEnabled,
      activeSystemModalCount == 0,
      privacyShieldView == nil,
      let window = keyWindow()
    else {
      return
    }
    let blur = UIVisualEffectView(effect: UIBlurEffect(style: .systemChromeMaterial))
    blur.frame = window.bounds
    blur.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    blur.tag = 99421

    let iconConfig = UIImage.SymbolConfiguration(pointSize: 42, weight: .medium)
    let iconView = UIImageView(image: UIImage(systemName: "lock.shield.fill", withConfiguration: iconConfig))
    iconView.tintColor = .secondaryLabel
    iconView.translatesAutoresizingMaskIntoConstraints = false
    blur.contentView.addSubview(iconView)
    NSLayoutConstraint.activate([
      iconView.centerXAnchor.constraint(equalTo: blur.contentView.centerXAnchor),
      iconView.centerYAnchor.constraint(equalTo: blur.contentView.centerYAnchor),
    ])

    window.addSubview(blur)
    privacyShieldView = blur
  }

  private func hidePrivacyShield() {
    guard let shield = privacyShieldView else { return }
    privacyShieldView = nil
    shield.removeFromSuperview()
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    // 1. Native iOS 26 Liquid Glass UITabBar
    if let tabRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumNativeTabBar") {
      let factory = NativeIosTabBarFactory(messenger: tabRegistrar.messenger())
      tabRegistrar.register(factory, withId: "diamond_aevum/ios_tab_bar")
    }

    // 2. Native OS Notifications
    if let notifRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumNotifications") {
      let channel = FlutterMethodChannel(
        name: "diamond_aevum/notifications",
        binaryMessenger: notifRegistrar.messenger()
      )
      channel.setMethodCallHandler { call, result in
        switch call.method {
        case "requestPermission":
          self.beginSystemModal()
          UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .badge, .sound]
          ) { granted, _ in
            DispatchQueue.main.async {
              self.endSystemModal()
              result(granted)
            }
          }
        case "getStatus":
          UNUserNotificationCenter.current().getNotificationSettings { settings in
            let enabled =
              settings.authorizationStatus == .authorized
              || settings.authorizationStatus == .provisional
              || settings.authorizationStatus == .ephemeral
            DispatchQueue.main.async {
              result(enabled)
            }
          }
        case "schedulePaydayReminders":
          let args = call.arguments as? [String: Any]
          Self.schedulePaydayReminders(
            dates: args?["dates"] as? [String] ?? [],
            hour: args?["hour"] as? Int ?? 9,
            eveningHour: args?["eveningHour"] as? Int ?? 20,
            texts: args?["texts"] as? [String: String] ?? [:]
          )
          result(true)
        case "snoozePaydayReminder":
          Self.snoozePayday { result(true) }
        case "cancelPaydaySnooze":
          Self.clearPaydayNotifications(includingPending: true)
          result(true)
        case "isPaydaySnoozed":
          UNUserNotificationCenter.current().getPendingNotificationRequests { requests in
            let snoozed = requests.contains { $0.identifier == Self.paydayEveningId }
            DispatchQueue.main.async { result(snoozed) }
          }
        case "showLocalNotification":
          let args = call.arguments as? [String: Any]
          let title = args?["title"] as? String ?? "Diamond-Aevum"
          let body = args?["body"] as? String ?? ""
          let content = UNMutableNotificationContent()
          content.title = title
          content.body = body
          content.sound = .default
          let req = UNNotificationRequest(
            identifier: "diamond_aevum_receipt_\(Int(Date().timeIntervalSince1970))",
            content: content,
            trigger: nil
          )
          UNUserNotificationCenter.current().add(req) { _ in
            DispatchQueue.main.async {
              result(true)
            }
          }
        default:
          result(FlutterMethodNotImplemented)
        }
      }
      self.notificationChannel = channel
    }

    // 2b. Native Camera & Photo Library Permissions
    if let permRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumPermissions") {
      let channel = FlutterMethodChannel(
        name: "diamond_aevum/permissions",
        binaryMessenger: permRegistrar.messenger()
      )
      channel.setMethodCallHandler { call, result in
        switch call.method {
        case "getCameraStatus":
          let status = AVCaptureDevice.authorizationStatus(for: .video)
          result(status == .authorized)
        case "requestCameraPermission":
          let status = AVCaptureDevice.authorizationStatus(for: .video)
          if status == .authorized {
            result(true)
          } else if status == .notDetermined {
            self.beginSystemModal()
            AVCaptureDevice.requestAccess(for: .video) { granted in
              DispatchQueue.main.async {
                self.endSystemModal()
                result(granted)
              }
            }
          } else {
            result(false)
          }
        case "getGalleryStatus":
          let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
          result(status == .authorized || status == .limited)
        case "requestGalleryPermission":
          let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
          if status == .authorized || status == .limited {
            result(true)
          } else if status == .notDetermined {
            self.beginSystemModal()
            PHPhotoLibrary.requestAuthorization(for: .readWrite) { newStatus in
              DispatchQueue.main.async {
                self.endSystemModal()
                result(newStatus == .authorized || newStatus == .limited)
              }
            }
          } else {
            result(false)
          }
        case "openNotificationSettings":
          let urlString: String
          if #available(iOS 16.0, *) {
            urlString = UIApplication.openNotificationSettingsURLString
          } else {
            urlString = UIApplication.openSettingsURLString
          }
          if let url = URL(string: urlString) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
          }
          result(true)
        case "openAppSettings":
          if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
          }
          result(true)
        default:
          result(FlutterMethodNotImplemented)
        }
      }
      self.permissionsChannel = channel
    }

    // 3. Native Security (Face ID / Touch ID + Shake detection)
    if let secRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumSecurity") {
      let channel = FlutterMethodChannel(
        name: "diamond_aevum/security",
        binaryMessenger: secRegistrar.messenger()
      )
      channel.setMethodCallHandler { call, result in
        switch call.method {
        case "getCapabilities":
          let context = LAContext()
          var authError: NSError?
          let available = context.canEvaluatePolicy(
            .deviceOwnerAuthenticationWithBiometrics,
            error: &authError
          )
          let laCode = (authError as? LAError)?.code
          let notEnrolled = laCode == .biometryNotEnrolled
          let supported = available || notEnrolled || context.biometryType != .none
          let biometryType: String
          switch context.biometryType {
          case .faceID:
            biometryType = "faceId"
          case .touchID:
            biometryType = "touchId"
          default:
            biometryType = supported ? "biometric" : "none"
          }
          let statusLabel: String
          if available {
            statusLabel = "BIOMETRIC_SUCCESS"
          } else if notEnrolled {
            statusLabel = "BIOMETRIC_ERROR_NONE_ENROLLED"
          } else if let err = authError {
            statusLabel = "LAERROR_\(err.code)"
          } else {
            statusLabel = "BIOMETRIC_UNAVAILABLE"
          }
          result([
            "biometricsSupported": supported,
            "biometricsAvailable": available,
            "biometricsEnrolled": available,
            "biometryType": biometryType,
            "biometricStatus": statusLabel,
            "shakeSupported": true,
          ])
        case "authenticate":
          let args = call.arguments as? [String: Any]
          let reason = args?["reason"] as? String ?? "Unlock Diamond-Aevum"
          let context = LAContext()
          var authError: NSError?
          guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &authError) else {
            result(false)
            return
          }
          self.beginSystemModal()
          context.evaluatePolicy(
            .deviceOwnerAuthenticationWithBiometrics,
            localizedReason: reason
          ) { success, _ in
            DispatchQueue.main.async {
              self.endSystemModal()
              result(success)
            }
          }
        case "setPrivacyShieldEnabled":
          let args = call.arguments as? [String: Any]
          let enabled = args?["enabled"] as? Bool ?? false
          self.privacyShieldEnabled = enabled
          if !enabled {
            self.hidePrivacyShield()
          }
          result(nil)
        case "readSecureValue":
          let args = call.arguments as? [String: Any]
          guard let key = args?["key"] as? String, !key.isEmpty else {
            result(nil)
            return
          }
          result(Self.readKeychainSecret(account: key))
        case "writeSecureValue":
          let args = call.arguments as? [String: Any]
          guard let key = args?["key"] as? String, !key.isEmpty,
            let value = args?["value"] as? String
          else {
            result(false)
            return
          }
          result(Self.writeKeychainSecret(account: key, value: value))
        case "deleteSecureValue":
          let args = call.arguments as? [String: Any]
          guard let key = args?["key"] as? String, !key.isEmpty else {
            result(false)
            return
          }
          result(Self.deleteKeychainSecret(account: key))
        default:
          result(FlutterMethodNotImplemented)
        }
      }
      self.securityChannel = channel

      if let existing = shakeObserver {
        NotificationCenter.default.removeObserver(existing)
      }
      shakeObserver = NotificationCenter.default.addObserver(
        forName: .diamondAevumShakeDetected,
        object: nil,
        queue: .main
      ) { [weak channel] _ in
        let impact = UIImpactFeedbackGenerator(style: .medium)
        impact.prepare()
        impact.impactOccurred()
        channel?.invokeMethod("onShake", arguments: nil)
      }

      if let existing = resignActiveObserver {
        NotificationCenter.default.removeObserver(existing)
      }
      resignActiveObserver = NotificationCenter.default.addObserver(
        forName: UIApplication.willResignActiveNotification,
        object: nil,
        queue: .main
      ) { [weak self] _ in
        self?.showPrivacyShield()
      }

      if let existing = becomeActiveObserver {
        NotificationCenter.default.removeObserver(existing)
      }
      becomeActiveObserver = NotificationCenter.default.addObserver(
        forName: UIApplication.didBecomeActiveNotification,
        object: nil,
        queue: .main
      ) { [weak self] _ in
        self?.hidePrivacyShield()
      }
    }

    // 4. Native Files (Export CSV/XLSX share sheet, Import document picker, Gallery PHPicker)
    if let filesRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumFiles") {
      let bridge = NativeIosFilesBridge(
        onModalBegin: { [weak self] in self?.beginSystemModal() },
        onModalEnd: { [weak self] in self?.endSystemModal() }
      )
      let channel = FlutterMethodChannel(
        name: "diamond_aevum/files",
        binaryMessenger: filesRegistrar.messenger()
      )
      channel.setMethodCallHandler { [weak bridge] call, result in
        guard let bridge = bridge else {
          result(nil)
          return
        }
        bridge.handle(call: call, result: result)
      }
      self.filesBridge = bridge
      self.filesChannel = channel
    }

    // 5. Native Device Calendar (EventKit — iCloud, Google, Outlook, Exchange, CalDAV)
    if let calRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumCalendar") {
      let bridge = NativeIosCalendarBridge(
        onModalBegin: { [weak self] in self?.beginSystemModal() },
        onModalEnd: { [weak self] in self?.endSystemModal() }
      )
      let channel = FlutterMethodChannel(
        name: "diamond_aevum/calendar",
        binaryMessenger: calRegistrar.messenger()
      )
      channel.setMethodCallHandler { [weak bridge] call, result in
        guard let bridge = bridge else {
          result(nil)
          return
        }
        bridge.handle(call: call, result: result)
      }
      self.calendarBridge = bridge
      self.calendarChannel = channel
    }

    // Home screen widget
    if let widgetRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumWidget") {
      let channel = FlutterMethodChannel(
        name: "diamond_aevum/widget",
        binaryMessenger: widgetRegistrar.messenger()
      )
      channel.setMethodCallHandler { call, result in
        switch call.method {
        case "update":
          let args = call.arguments as? [String: Any]
          result(WidgetAction.show(args?["data"] as? String ?? ""))
        case "takeAction":
          result(WidgetAction.take())
        default:
          result(FlutterMethodNotImplemented)
        }
      }
      WidgetAction.onReceived = { [weak channel] in
        channel?.invokeMethod("action", arguments: nil)
      }
      self.widgetChannel = channel
    }

    // 6. System alerts
    if let alertsRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumAlerts") {
      let channel = FlutterMethodChannel(
        name: "diamond_aevum/alerts",
        binaryMessenger: alertsRegistrar.messenger()
      )
      channel.setMethodCallHandler { [weak self] call, result in
        guard let self = self, call.method == "show" else {
          result(FlutterMethodNotImplemented)
          return
        }
        self.showAlert(call.arguments as? [String: Any] ?? [:], result: result)
      }
      self.alertsChannel = channel
    }
  }

  /// Answers `true` when the alert is closed, `false` at once if it cannot be shown.
  private func showAlert(_ args: [String: Any], result: @escaping FlutterResult) {
    var top = keyWindow()?.rootViewController
    while let presented = top?.presentedViewController {
      top = presented
    }
    guard let presenter = top, !presenter.isBeingDismissed else {
      result(false)
      return
    }
    let alert = UIAlertController(
      title: args["title"] as? String,
      message: args["message"] as? String,
      preferredStyle: .alert
    )
    // The app has its own theme, which may differ from the phone's.
    alert.overrideUserInterfaceStyle = args["dark"] as? Bool == true ? .dark : .light
    let action = UIAlertAction(title: args["button"] as? String ?? "OK", style: .default) { _ in
      result(true)
    }
    alert.addAction(action)
    alert.preferredAction = action
    presenter.present(alert, animated: true)
  }

  /// Replaces the scheduled payday notifications. Dates are local days as `yyyy-MM-dd`, and iOS
  /// keeps the requests across restarts and time zone changes.
  private static func schedulePaydayReminders(
    dates: [String], hour: Int, eveningHour: Int, texts: [String: String]
  ) {
    let prefix = "diamond_aevum_payday_"
    let center = UNUserNotificationCenter.current()
    // Read again when the notification itself is put off, with the app closed.
    let defaults = UserDefaults.standard
    defaults.set(texts, forKey: paydayTextsKey)
    defaults.set(eveningHour, forKey: paydayEveningHourKey)
    center.setNotificationCategories([
      UNNotificationCategory(
        identifier: paydayCategory,
        actions: [
          UNNotificationAction(
            identifier: paydaySnoozeAction,
            title: texts["snoozeLabel"] ?? "",
            options: []
          )
        ],
        intentIdentifiers: [],
        options: []
      )
    ])
    if dates.isEmpty {
      center.removePendingNotificationRequests(withIdentifiers: [paydayEveningId])
    }
    center.removePendingNotificationRequests(withIdentifiers: (0..<12).map { "\(prefix)\($0)" })
    for (index, date) in dates.prefix(12).enumerated() {
      let parts = date.split(separator: "-").compactMap { Int($0) }
      guard parts.count == 3 else { continue }
      let content = UNMutableNotificationContent()
      content.title = texts["title"] ?? ""
      content.body = texts["body"] ?? ""
      content.sound = .default
      content.categoryIdentifier = paydayCategory
      let when = DateComponents(year: parts[0], month: parts[1], day: parts[2], hour: hour)
      center.add(
        UNNotificationRequest(
          identifier: "\(prefix)\(index)",
          content: content,
          trigger: UNCalendarNotificationTrigger(dateMatching: when, repeats: false)
        )
      )
    }
  }

  private static let paydayCategory = "diamond_aevum_payday"
  private static let paydaySnoozeAction = "diamond_aevum_payday_snooze"
  private static let paydayEveningId = "diamond_aevum_payday_evening"
  private static let paydayTextsKey = "diamond_aevum_payday_texts"
  private static let paydayEveningHourKey = "diamond_aevum_payday_evening_hour"

  /// Puts today's reminder off until the evening, or by one hour if it is evening already.
  private static func snoozePayday(completion: @escaping () -> Void) {
    clearPaydayNotifications(includingPending: false)
    let defaults = UserDefaults.standard
    let texts = defaults.dictionary(forKey: paydayTextsKey) as? [String: String] ?? [:]
    let hour = defaults.object(forKey: paydayEveningHourKey) as? Int ?? 20
    let content = UNMutableNotificationContent()
    content.title = texts["eveningTitle"] ?? ""
    content.body = texts["eveningBody"] ?? ""
    content.sound = .default
    let now = Date()
    let evening = Calendar.current.date(bySettingHour: hour, minute: 0, second: 0, of: now) ?? now
    let wait = evening.timeIntervalSince(now)
    let trigger = UNTimeIntervalNotificationTrigger(
      timeInterval: wait > 0 ? max(wait, 1) : 3600,
      repeats: false
    )
    UNUserNotificationCenter.current().add(
      UNNotificationRequest(identifier: paydayEveningId, content: content, trigger: trigger)
    ) { _ in
      DispatchQueue.main.async { completion() }
    }
  }

  /// Removes the payday notifications on screen and, if asked, the evening one still to come.
  private static func clearPaydayNotifications(includingPending: Bool) {
    let center = UNUserNotificationCenter.current()
    if includingPending {
      center.removePendingNotificationRequests(withIdentifiers: [paydayEveningId])
    }
    center.removeDeliveredNotifications(
      withIdentifiers: (0..<12).map { "diamond_aevum_payday_\($0)" } + [paydayEveningId]
    )
  }

  /// Stores a UTF-8 secret inside the iOS Keychain bound to this device only.
  private static func writeKeychainSecret(account: String, value: String) -> Bool {
    guard let data = value.data(using: .utf8) else { return false }
    let baseQuery: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: account,
    ]
    SecItemDelete(baseQuery as CFDictionary)
    var addQuery = baseQuery
    addQuery[kSecValueData as String] = data
    addQuery[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
    let status = SecItemAdd(addQuery as CFDictionary, nil)
    return status == errSecSuccess
  }

  /// Reads a UTF-8 secret from the iOS Keychain for the given account key.
  private static func readKeychainSecret(account: String) -> String? {
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: account,
      kSecReturnData as String: true,
      kSecMatchLimit as String: kSecMatchLimitOne,
    ]
    var item: CFTypeRef?
    let status = SecItemCopyMatching(query as CFDictionary, &item)
    guard status == errSecSuccess, let data = item as? Data else {
      return nil
    }
    return String(data: data, encoding: .utf8)
  }

  /// Removes a secret from the iOS Keychain.
  private static func deleteKeychainSecret(account: String) -> Bool {
    let query: [String: Any] = [
      kSecClass as String: kSecClassGenericPassword,
      kSecAttrService as String: keychainService,
      kSecAttrAccount as String: account,
    ]
    let status = SecItemDelete(query as CFDictionary)
    return status == errSecSuccess || status == errSecItemNotFound
  }
}

private final class NativeIosFilesBridge: NSObject, UIDocumentPickerDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIAdaptivePresentationControllerDelegate {
  private let onModalBegin: () -> Void
  private let onModalEnd: () -> Void
  private var pendingImportResult: FlutterResult?
  private var pendingGalleryResult: FlutterResult?
  private var pendingCameraResult: FlutterResult?
  private var modalOpen = false
  private weak var shieldedView: UIView?

  init(onModalBegin: @escaping () -> Void, onModalEnd: @escaping () -> Void) {
    self.onModalBegin = onModalBegin
    self.onModalEnd = onModalEnd
    super.init()
  }

  private func markModalOpened() {
    if !modalOpen {
      modalOpen = true
      onModalBegin()
    }
  }

  /// On iOS 26 the "Use Photo" tap can leak through `UIImagePickerController` and
  /// dismiss the Flutter sheet underneath (flutter/packages#10533), so the
  /// presenting view ignores touches until the picker is gone.
  private func shieldTouches(of presenter: UIViewController) {
    restoreTouches()
    presenter.view.isUserInteractionEnabled = false
    shieldedView = presenter.view
  }

  private func restoreTouches() {
    shieldedView?.isUserInteractionEnabled = true
    shieldedView = nil
  }

  private func markModalClosed() {
    restoreTouches()
    if modalOpen {
      modalOpen = false
      onModalEnd()
    }
  }

  private func clearPendingPickers() {
    if let res = pendingImportResult {
      pendingImportResult = nil
      res(nil)
    }
    if let res = pendingGalleryResult {
      pendingGalleryResult = nil
      res(nil)
    }
    if let res = pendingCameraResult {
      pendingCameraResult = nil
      res(nil)
    }
    markModalClosed()
  }

  private func topViewController() -> UIViewController? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    let window = scenes.flatMap { $0.windows }.first(where: { $0.isKeyWindow })
      ?? scenes.flatMap { $0.windows }.first
    var vc = window?.rootViewController
    while let presented = vc?.presentedViewController {
      vc = presented
    }
    return vc
  }

  func handle(call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getAppDocumentsDir":
      let dir = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first
      result(dir)

    case "getAppCacheDir":
      let dir = NSSearchPathForDirectoriesInDomains(.cachesDirectory, .userDomainMask, true).first
      result(dir)

    case "openExternalUrl":
      guard let args = call.arguments as? [String: Any],
        let urlStr = args["url"] as? String,
        let url = URL(string: urlStr.trimmingCharacters(in: .whitespacesAndNewlines)),
        url.scheme?.lowercased() == "https",
        let host = url.host, !host.isEmpty
      else {
        result(false)
        return
      }
      UIApplication.shared.open(url, options: [:]) { ok in
        result(ok)
      }

    case "writeEmail":
      let args = call.arguments as? [String: Any]
      var link = URLComponents()
      link.scheme = "mailto"
      link.path = args?["address"] as? String ?? ""
      link.queryItems = [URLQueryItem(name: "subject", value: args?["subject"] as? String ?? "")]
      guard let url = link.url, !link.path.isEmpty else {
        result(false)
        return
      }
      UIApplication.shared.open(url, options: [:]) { ok in
        result(ok)
      }

    case "prepareReceiptImage":
      guard let args = call.arguments as? [String: Any],
        let path = args["path"] as? String
      else {
        result(nil)
        return
      }
      DispatchQueue.global(qos: .userInitiated).async {
        let prepared = Self.prepareReceiptJpegData(path: path)
        DispatchQueue.main.async {
          if let data = prepared {
            result(FlutterStandardTypedData(bytes: data))
          } else {
            result(nil)
          }
        }
      }

    case "recognizeReceiptOcr":
      guard let args = call.arguments as? [String: Any],
        let path = args["path"] as? String
      else {
        result(nil)
        return
      }
      let enhance = args["enhance"] as? Bool ?? true
      DispatchQueue.global(qos: .userInitiated).async {
        let payload = Self.recognizeReceiptWithAppleVision(path: path, enhance: enhance)
        DispatchQueue.main.async {
          result(payload)
        }
      }

    case "exportFile":
      guard
        let args = call.arguments as? [String: Any],
        let rawFileName = args["fileName"] as? String,
        let typedData = args["bytes"] as? FlutterStandardTypedData,
        let presenter = topViewController()
      else {
        result(false)
        return
      }
      // Strip any directory components so the temporary export file stays strictly inside temporaryDirectory.
      let safeName = (rawFileName as NSString).lastPathComponent
      let fileName = safeName.isEmpty ? "diamond_aevum_export.dat" : safeName
      let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(fileName)
      do {
        try typedData.data.write(to: tempURL, options: .atomic)
        let activityVC = UIActivityViewController(
          activityItems: [tempURL],
          applicationActivities: nil
        )
        if let popover = activityVC.popoverPresentationController {
          popover.sourceView = presenter.view
          popover.sourceRect = CGRect(
            x: presenter.view.bounds.midX,
            y: presenter.view.bounds.midY,
            width: 1,
            height: 1
          )
        }
        activityVC.completionWithItemsHandler = { [weak self] _, _, _, _ in
          try? FileManager.default.removeItem(at: tempURL)
          self?.markModalClosed()
        }
        markModalOpened()
        presenter.present(activityVC, animated: true) {
          result(true)
        }
      } catch {
        try? FileManager.default.removeItem(at: tempURL)
        markModalClosed()
        result(false)
      }

    case "pickImportFile":
      clearPendingPickers()
      guard let presenter = topViewController() else {
        result(nil)
        return
      }
      pendingImportResult = result
      let contentTypes: [UTType] =
        [.commaSeparatedText, .tabSeparatedText, .plainText, .html, .zip]
        + ["xlsx", "xls", "ods"].compactMap { UTType(filenameExtension: $0) }
      let picker = UIDocumentPickerViewController(
        forOpeningContentTypes: contentTypes,
        asCopy: true
      )
      picker.delegate = self
      picker.allowsMultipleSelection = false
      picker.presentationController?.delegate = self
      markModalOpened()
      presenter.present(picker, animated: true)

    case "pickGalleryImage":
      clearPendingPickers()
      guard let presenter = topViewController() else {
        result(nil)
        return
      }
      pendingGalleryResult = result
      var config = PHPickerConfiguration(photoLibrary: .shared())
      config.filter = .images
      config.selectionLimit = 1
      // Skip the slow system transcoding; ImageIO reads HEIC and RAW directly.
      config.preferredAssetRepresentationMode = .current
      let picker = PHPickerViewController(configuration: config)
      picker.delegate = self
      picker.presentationController?.delegate = self
      markModalOpened()
      presenter.present(picker, animated: true)

    case "takeCameraPhoto":
      clearPendingPickers()
      guard let presenter = topViewController(),
        UIImagePickerController.isSourceTypeAvailable(.camera)
      else {
        result(
          FlutterError(
            code: "CAMERA_UNAVAILABLE",
            message: "Camera is not available on this device",
            details: nil
          )
        )
        return
      }
      let args = call.arguments as? [String: Any]
      let preferRearCamera = args?["preferRearCamera"] as? Bool ?? false
      pendingCameraResult = result
      let picker = UIImagePickerController()
      picker.sourceType = .camera
      if preferRearCamera, UIImagePickerController.isCameraDeviceAvailable(.rear) {
        picker.cameraDevice = .rear
      } else if !preferRearCamera, UIImagePickerController.isCameraDeviceAvailable(.front) {
        picker.cameraDevice = .front
      }
      picker.allowsEditing = false
      picker.delegate = self
      picker.presentationController?.delegate = self
      markModalOpened()
      shieldTouches(of: presenter)
      presenter.present(picker, animated: true)

    default:
      result(FlutterMethodNotImplemented)
    }
  }

  func presentationControllerDidDismiss(_ presentationController: UIPresentationController) {
    clearPendingPickers()
  }

  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    markModalClosed()
    let res = pendingImportResult
    pendingImportResult = nil
    let maxImportBytes = 20 * 1024 * 1024
    guard let url = urls.first,
      let attrs = try? FileManager.default.attributesOfItem(atPath: url.path),
      let fileSize = (attrs[.size] as? NSNumber)?.intValue,
      // Without bytes, the app explains that the file is too large or empty.
      let data = fileSize <= maxImportBytes ? (try? Data(contentsOf: url)) : Data()
    else {
      res?(nil)
      return
    }
    res?([
      "name": url.lastPathComponent,
      "bytes": FlutterStandardTypedData(bytes: data),
    ])
  }

  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    markModalClosed()
    let res = pendingImportResult
    pendingImportResult = nil
    res?(nil)
  }

  func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
    let res = pendingGalleryResult
    pendingGalleryResult = nil
    picker.dismiss(animated: true) { [weak self] in
      self?.markModalClosed()
    }
    guard let provider = results.first?.itemProvider else {
      res?(nil)
      return
    }
    // Runs on a background queue. An empty path tells Dart the photo was unreadable.
    provider.loadFileRepresentation(forTypeIdentifier: UTType.image.identifier) { url, _ in
      let path = autoreleasepool { () -> String? in
        guard let url = url,
          let source = CGImageSourceCreateWithURL(url as CFURL, nil),
          let image = Self.downsampledImage(from: source)
        else { return nil }
        return Self.writeTemporaryJpeg(image, prefix: "diamond_aevum_picked_")
      }
      DispatchQueue.main.async {
        res?(path ?? "")
      }
    }
  }

  /// Decodes at most `maxPickedSide` pixels instead of the full 12–48 MP photo.
  /// The large preview embedded in RAW files is used as is; the tiny ones found
  /// in ordinary photos are not legible enough, so those are decoded.
  private static func downsampledImage(from source: CGImageSource) -> UIImage? {
    func thumbnail(_ creationKey: CFString) -> CGImage? {
      let options: [CFString: Any] = [
        creationKey: true,
        kCGImageSourceCreateThumbnailWithTransform: true,
        kCGImageSourceThumbnailMaxPixelSize: maxPickedSide,
      ]
      return CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary)
    }
    if let embedded = thumbnail(kCGImageSourceCreateThumbnailFromImageIfAbsent),
      max(embedded.width, embedded.height) >= 1600
    {
      return UIImage(cgImage: embedded)
    }
    return thumbnail(kCGImageSourceCreateThumbnailFromImageAlways).map { UIImage(cgImage: $0) }
  }

  private static let maxPickedSide = 2600

  private static func writeTemporaryJpeg(_ image: UIImage, prefix: String) -> String? {
    guard let jpeg = image.jpegData(compressionQuality: 0.92) else { return nil }
    let url = FileManager.default.temporaryDirectory.appendingPathComponent(
      "\(prefix)\(UUID().uuidString).jpg"
    )
    do {
      try jpeg.write(to: url, options: .atomic)
      return url.path
    } catch {
      return nil
    }
  }

  func imagePickerController(
    _ picker: UIImagePickerController,
    didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]
  ) {
    let res = pendingCameraResult
    pendingCameraResult = nil
    picker.dismiss(animated: true) { [weak self] in
      self?.markModalClosed()
    }
    guard let photo = info[.originalImage] as? UIImage else {
      res?(nil)
      return
    }
    // Resizing and encoding a full camera frame would freeze the interface.
    DispatchQueue.global(qos: .userInitiated).async {
      let path = autoreleasepool { () -> String? in
        guard let upright = Self.uprightImage(photo, maxSide: CGFloat(Self.maxPickedSide)) else {
          return nil
        }
        return Self.writeTemporaryJpeg(upright, prefix: "diamond_aevum_camera_")
      }
      DispatchQueue.main.async {
        res?(path)
      }
    }
  }

  func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
    let res = pendingCameraResult
    pendingCameraResult = nil
    picker.dismiss(animated: true) { [weak self] in
      self?.markModalClosed()
    }
    res?(nil)
  }

  /// Normalizes EXIF orientation and scales proportionally to `maxSide` without cropping.
  private static func renderUprightReceiptImage(path: String, maxSide: CGFloat) -> UIImage? {
    guard let image = UIImage(contentsOfFile: path) else { return nil }
    return uprightImage(image, maxSide: maxSide)
  }

  private static func uprightImage(_ image: UIImage, maxSide: CGFloat) -> UIImage? {
    let size = image.size
    guard size.width > 0, size.height > 0 else { return nil }
    let longest = max(size.width, size.height)
    let scale = longest > maxSide ? (maxSide / longest) : 1.0
    let targetSize = CGSize(
      width: max(1, floor(size.width * scale)),
      height: max(1, floor(size.height * scale))
    )
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1.0
    format.opaque = true
    let renderer = UIGraphicsImageRenderer(size: targetSize, format: format)
    return renderer.image { _ in
      image.draw(in: CGRect(origin: .zero, size: targetSize))
    }
  }

  /// Enhances receipt legibility with CoreImage (grayscale conversion, calibrated
  /// contrast, and luminance sharpening) prior to running Apple Vision OCR.
  private static func enhanceReceiptCGImageForOcr(_ cgImage: CGImage) -> CGImage? {
    var ciImage = CIImage(cgImage: cgImage)
    if let colorControls = CIFilter(name: "CIColorControls") {
      colorControls.setValue(ciImage, forKey: kCIInputImageKey)
      colorControls.setValue(0.0, forKey: kCIInputSaturationKey)
      colorControls.setValue(1.40, forKey: kCIInputContrastKey)
      colorControls.setValue(0.04, forKey: kCIInputBrightnessKey)
      if let output = colorControls.outputImage {
        ciImage = output
      }
    }
    if let sharpen = CIFilter(name: "CISharpenLuminance") {
      sharpen.setValue(ciImage, forKey: kCIInputImageKey)
      sharpen.setValue(0.65, forKey: kCIInputSharpnessKey)
      if let output = sharpen.outputImage {
        ciImage = output
      }
    }
    let context = CIContext(options: [.useSoftwareRenderer: false])
    return context.createCGImage(ciImage, from: ciImage.extent)
  }

  private static func runVisionOcrPass(on cgImage: CGImage) -> (String, [[String: Any]]) {
    let request = VNRecognizeTextRequest()
    request.recognitionLevel = .accurate
    request.usesLanguageCorrection = true
    request.recognitionLanguages = ["it-IT", "en-US", "es-ES", "fr-FR", "de-DE"]
    if #available(iOS 16.0, *) {
      request.automaticallyDetectsLanguage = true
    }

    let handler = VNImageRequestHandler(cgImage: cgImage, orientation: .up, options: [:])
    do {
      try handler.perform([request])
    } catch {
      return ("", [])
    }

    let observations = request.results ?? []
    var lines: [[String: Any]] = []
    var rawParts: [String] = []
    for obs in observations {
      guard let candidate = obs.topCandidates(1).first else { continue }
      let clean = candidate.string.trimmingCharacters(in: .whitespacesAndNewlines)
      if clean.isEmpty { continue }
      rawParts.append(clean)
      let box = obs.boundingBox
      // Convert Vision bottom-left normalized coordinates into top-left normalized coordinates.
      let top = max(0.0, min(1.0, 1.0 - Double(box.maxY)))
      let bottom = max(0.0, min(1.0, 1.0 - Double(box.minY)))
      let left = max(0.0, min(1.0, Double(box.minX)))
      let right = max(0.0, min(1.0, Double(box.maxX)))
      lines.append([
        "text": clean,
        "left": left,
        "top": top,
        "right": right,
        "bottom": bottom,
      ])
    }
    return (rawParts.joined(separator: "\n"), lines)
  }

  private static func recognizeReceiptWithAppleVision(
    path: String,
    enhance: Bool
  ) -> [String: Any]? {
    guard let upright = renderUprightReceiptImage(path: path, maxSide: 2400),
      let baseCG = upright.cgImage
    else {
      return nil
    }

    let finalPass: (String, [[String: Any]])
    if enhance, let enhancedCG = enhanceReceiptCGImageForOcr(baseCG) {
      let enhancedPass = runVisionOcrPass(on: enhancedCG)
      if enhancedPass.0.trimmingCharacters(in: .whitespacesAndNewlines).count < 20 {
        let rawPass = runVisionOcrPass(on: baseCG)
        finalPass = rawPass.0.count > enhancedPass.0.count ? rawPass : enhancedPass
      } else {
        finalPass = enhancedPass
      }
    } else {
      finalPass = runVisionOcrPass(on: baseCG)
    }

    return [
      "engine": "ios_vision",
      "rawText": finalPass.0,
      "lines": finalPass.1,
    ]
  }

  /// Normalizes EXIF orientation, scales proportionally up to 2048px without cropping,
  /// and encodes as JPEG at 88% quality (capped at 18 MB).
  private static func prepareReceiptJpegData(path: String) -> Data? {
    let maxPayloadBytes = 18 * 1024 * 1024
    let url = URL(fileURLWithPath: path)
    guard let normalized = renderUprightReceiptImage(path: path, maxSide: 2048.0) else {
      if let raw = try? Data(contentsOf: url), raw.count <= maxPayloadBytes {
        return raw
      }
      return nil
    }
    if let jpeg = normalized.jpegData(compressionQuality: 0.88), jpeg.count <= maxPayloadBytes {
      return jpeg
    }
    if let raw = try? Data(contentsOf: url), raw.count <= maxPayloadBytes {
      return raw
    }
    return nil
  }
}

private final class NativeIosCalendarBridge {
  private let store = EKEventStore()
  private let onModalBegin: () -> Void
  private let onModalEnd: () -> Void

  init(onModalBegin: @escaping () -> Void, onModalEnd: @escaping () -> Void) {
    self.onModalBegin = onModalBegin
    self.onModalEnd = onModalEnd
  }

  private func hasFullAccess() -> Bool {
    let status = EKEventStore.authorizationStatus(for: .event)
    if #available(iOS 17.0, *) {
      return status == .fullAccess || status == .authorized
    }
    return status == .authorized
  }

  private static func cgColorToArgb(_ cgColor: CGColor?) -> Int {
    guard let color = cgColor else { return 0xFF3B82F6 }
    let ui = UIColor(cgColor: color)
    var r: CGFloat = 0.23
    var g: CGFloat = 0.51
    var b: CGFloat = 0.96
    var a: CGFloat = 1.0
    ui.getRed(&r, green: &g, blue: &b, alpha: &a)
    let ri = Int(round(max(0, min(1, r)) * 255))
    let gi = Int(round(max(0, min(1, g)) * 255))
    let bi = Int(round(max(0, min(1, b)) * 255))
    return (0xFF << 24) | (ri << 16) | (gi << 8) | bi
  }

  private static func midnight(of date: Date, from source: Calendar, to target: Calendar) -> Date {
    target.date(from: source.dateComponents([.year, .month, .day], from: date)) ?? date
  }

  private static func gregorian(_ timeZone: TimeZone) -> Calendar {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = timeZone
    return calendar
  }

  /// All-day events travel as UTC midnights with an exclusive end, as Android
  /// stores them, while EventKit wants local dates with an inclusive end.
  private static func eventDates(startMs: Double, endMs: Double, allDay: Bool) -> (Date, Date) {
    let start = Date(timeIntervalSince1970: startMs / 1000.0)
    let end = Date(timeIntervalSince1970: max(endMs, startMs) / 1000.0)
    guard allDay else { return (start, end) }
    let utc = gregorian(TimeZone(secondsFromGMT: 0)!)
    let local = gregorian(.current)
    let first = midnight(of: start, from: utc, to: local)
    let last = midnight(of: end.addingTimeInterval(-1), from: utc, to: local)
    return (first, max(first, last))
  }

  /// The reverse of `eventDates`.
  private static func eventBounds(_ ev: EKEvent) -> (Double, Double) {
    guard ev.isAllDay else {
      return (ev.startDate.timeIntervalSince1970, ev.endDate.timeIntervalSince1970)
    }
    let utc = gregorian(TimeZone(secondsFromGMT: 0)!)
    let local = gregorian(.current)
    let first = midnight(of: ev.startDate, from: local, to: utc)
    let last = midnight(of: ev.endDate, from: local, to: utc)
    return (first.timeIntervalSince1970, last.timeIntervalSince1970 + 86400.0)
  }

  func handle(call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPermissionStatus":
      result(hasFullAccess())

    case "requestPermission":
      if hasFullAccess() {
        result(true)
        return
      }
      onModalBegin()
      if #available(iOS 17.0, *) {
        store.requestFullAccessToEvents { [weak self] granted, _ in
          DispatchQueue.main.async {
            self?.onModalEnd()
            result(granted)
          }
        }
      } else {
        store.requestAccess(to: .event) { [weak self] granted, _ in
          DispatchQueue.main.async {
            self?.onModalEnd()
            result(granted)
          }
        }
      }

    case "listCalendars":
      guard hasFullAccess() else {
        result([])
        return
      }
      let defaultId = store.defaultCalendarForNewEvents?.calendarIdentifier
      let list: [[String: Any]] = store.calendars(for: .event).map { cal in
        [
          "id": cal.calendarIdentifier,
          "name": cal.title,
          "accountName": cal.source?.title ?? "",
          "colorValue": Self.cgColorToArgb(cal.cgColor),
          "isWritable": cal.allowsContentModifications,
          "isPrimary": cal.calendarIdentifier == defaultId,
        ]
      }
      result(list)

    case "getEvents":
      guard hasFullAccess(), let args = call.arguments as? [String: Any] else {
        result([])
        return
      }
      let calIds = Set(args["calendarIds"] as? [String] ?? [])
      let startMs = (args["startMs"] as? NSNumber)?.doubleValue ?? 0
      let endMs = (args["endMs"] as? NSNumber)?.doubleValue ?? 0
      guard endMs > startMs else {
        result([])
        return
      }
      let startDate = Date(timeIntervalSince1970: startMs / 1000.0)
      let endDate = Date(timeIntervalSince1970: endMs / 1000.0)
      let allCals = store.calendars(for: .event)
      let selectedCals = calIds.isEmpty ? allCals : allCals.filter { calIds.contains($0.calendarIdentifier) }
      guard !selectedCals.isEmpty else {
        result([])
        return
      }
      let predicate = store.predicateForEvents(withStart: startDate, end: endDate, calendars: selectedCals)
      let events = store.events(matching: predicate)
      let payload: [[String: Any]] = events.compactMap { ev in
        let title = (ev.title ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty, let evId = ev.eventIdentifier else { return nil }
        let cal = ev.calendar
        let (startSeconds, endSeconds) = Self.eventBounds(ev)
        return [
          "eventId": evId,
          "calendarId": cal?.calendarIdentifier ?? "",
          "calendarName": cal?.title ?? "",
          "calendarColor": Self.cgColorToArgb(cal?.cgColor),
          "title": title,
          "startMs": Int64(startSeconds * 1000.0),
          "endMs": Int64(endSeconds * 1000.0),
          "allDay": ev.isAllDay,
          "isWritable": cal?.allowsContentModifications ?? false,
        ]
      }
      result(payload)

    case "createEvent":
      guard hasFullAccess(), let args = call.arguments as? [String: Any] else {
        result(nil)
        return
      }
      let calId = args["calendarId"] as? String ?? ""
      let title = args["title"] as? String ?? ""
      let startMs = (args["startMs"] as? NSNumber)?.doubleValue ?? 0
      let endMs = (args["endMs"] as? NSNumber)?.doubleValue ?? (startMs + 3600000.0)
      let allDay = args["allDay"] as? Bool ?? false
      let targetCal = store.calendar(withIdentifier: calId) ?? store.defaultCalendarForNewEvents
      guard let cal = targetCal, cal.allowsContentModifications else {
        result(nil)
        return
      }
      let ev = EKEvent(eventStore: store)
      ev.calendar = cal
      ev.title = title
      let (startDate, endDate) = Self.eventDates(startMs: startMs, endMs: endMs, allDay: allDay)
      ev.isAllDay = allDay
      ev.startDate = startDate
      ev.endDate = endDate
      if let minutes = (args["reminderMinutes"] as? NSNumber)?.doubleValue {
        ev.addAlarm(EKAlarm(relativeOffset: -minutes * 60.0))
      }
      if let notes = args["notes"] as? String {
        ev.notes = notes
      }
      do {
        try store.save(ev, span: .thisEvent, commit: true)
        result(ev.eventIdentifier)
      } catch {
        result(nil)
      }

    case "updateEvent":
      guard hasFullAccess(), let args = call.arguments as? [String: Any],
        let eventId = args["eventId"] as? String,
        let ev = store.event(withIdentifier: eventId),
        ev.calendar?.allowsContentModifications == true
      else {
        result(false)
        return
      }
      let title = args["title"] as? String ?? ev.title ?? ""
      let startMs = (args["startMs"] as? NSNumber)?.doubleValue ?? 0
      let endMs = (args["endMs"] as? NSNumber)?.doubleValue ?? (startMs + 3600000.0)
      let allDay = args["allDay"] as? Bool ?? false
      ev.title = title
      let (startDate, endDate) = Self.eventDates(startMs: startMs, endMs: endMs, allDay: allDay)
      ev.isAllDay = allDay
      ev.startDate = startDate
      ev.endDate = endDate
      do {
        try store.save(ev, span: .thisEvent, commit: true)
        result(true)
      } catch {
        result(false)
      }

    case "deleteEvent":
      guard hasFullAccess(), let args = call.arguments as? [String: Any],
        let eventId = args["eventId"] as? String,
        let ev = store.event(withIdentifier: eventId),
        ev.calendar?.allowsContentModifications == true
      else {
        result(false)
        return
      }
      do {
        try store.remove(ev, span: .thisEvent, commit: true)
        result(true)
      } catch {
        result(false)
      }

    default:
      result(FlutterMethodNotImplemented)
    }
  }
}

private final class PassthroughTabContainerView: UIView {
  weak var targetTabBar: UITabBar?

  override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
    if isHidden || !isUserInteractionEnabled {
      return nil
    }
    guard let tabBar = targetTabBar, !tabBar.isHidden else {
      return nil
    }
    let converted = convert(point, to: tabBar)
    return tabBar.hitTest(converted, with: event)
  }
}

private final class NativeIosTabBarFactory: NSObject, FlutterPlatformViewFactory {
  private let messenger: FlutterBinaryMessenger

  init(messenger: FlutterBinaryMessenger) {
    self.messenger = messenger
    super.init()
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    return FlutterStandardMessageCodec.sharedInstance()
  }

  func create(
    withFrame frame: CGRect,
    viewIdentifier viewId: Int64,
    arguments args: Any?
  ) -> FlutterPlatformView {
    return NativeIosTabBarPlatformView(
      frame: frame,
      viewId: viewId,
      arguments: args,
      messenger: messenger
    )
  }
}

private final class NativeIosTabBarPlatformView: NSObject, FlutterPlatformView, UITabBarDelegate {
  private let container: PassthroughTabContainerView
  private let tabBar: UITabBar
  private let channel: FlutterMethodChannel
  private var lastRawLabels: [String] = []

  init(
    frame: CGRect,
    viewId: Int64,
    arguments args: Any?,
    messenger: FlutterBinaryMessenger
  ) {
    container = PassthroughTabContainerView(frame: frame)
    container.backgroundColor = .clear
    container.isOpaque = false
    container.clipsToBounds = false

    tabBar = UITabBar()
    tabBar.translatesAutoresizingMaskIntoConstraints = false
    tabBar.tintColor = .label
    // Enforce equal item distribution (20% each) so Home stays centered on screen.
    tabBar.itemPositioning = .fill

    channel = FlutterMethodChannel(
      name: "diamond_aevum/ios_tab_bar_\(viewId)",
      binaryMessenger: messenger
    )

    super.init()

    tabBar.delegate = self
    container.targetTabBar = tabBar
    container.addSubview(tabBar)

    NSLayoutConstraint.activate([
      tabBar.leadingAnchor.constraint(equalTo: container.leadingAnchor),
      tabBar.trailingAnchor.constraint(equalTo: container.trailingAnchor),
      tabBar.bottomAnchor.constraint(equalTo: container.safeAreaLayoutGuide.bottomAnchor),
    ])

    if let params = args as? [String: Any] {
      applyParams(params)
    }

    channel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else {
        result(nil)
        return
      }
      if call.method == "update", let params = call.arguments as? [String: Any] {
        self.applyParams(params)
        result(nil)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
  }

  func view() -> UIView {
    return container
  }

  /// Symmetrically balances the typographic widths of mirrored tab pairs `(0, 4)`
  /// and `(1, 3)` around **Home (2)** using thin spaces `\u{2009}` wrapped inside
  /// word-joiners `\u{2060}` (preserved by UIKit) so the iOS 26 Liquid Glass
  /// capsule keeps Home centered on the screen axis.
  private func symmetricallyBalancedLabels(_ rawLabels: [String]) -> [String] {
    guard rawLabels.count == 5 else { return rawLabels }
    let font = UIFont.systemFont(ofSize: 10.0, weight: .medium)
    let attrs: [NSAttributedString.Key: Any] = [.font: font]
    let widths = rawLabels.map { ($0 as NSString).size(withAttributes: attrs).width }
    let thinSpaceWidth = max(("\u{2009}" as NSString).size(withAttributes: attrs).width, 1.5)

    func padLabel(_ text: String, currentWidth: CGFloat, targetWidth: CGFloat) -> String {
      let diff = targetWidth - currentWidth
      guard diff > thinSpaceWidth else { return text }
      let halfCount = Int(round((diff / 2.0) / thinSpaceWidth))
      guard halfCount > 0 else { return text }
      let pad = String(repeating: "\u{2009}", count: halfCount)
      return "\u{2060}\(pad)\(text)\(pad)\u{2060}"
    }

    let outerTarget = max(widths[0], widths[4])
    let innerTarget = max(widths[1], widths[3])
    return [
      padLabel(rawLabels[0], currentWidth: widths[0], targetWidth: outerTarget),
      padLabel(rawLabels[1], currentWidth: widths[1], targetWidth: innerTarget),
      rawLabels[2],
      padLabel(rawLabels[3], currentWidth: widths[3], targetWidth: innerTarget),
      padLabel(rawLabels[4], currentWidth: widths[4], targetWidth: outerTarget),
    ]
  }

  /// Hides at once, before a sheet can cover the bar, and slides back in when it
  /// is gone. Only the transform is animated: fading breaks the glass effect.
  private func setHidden(_ hidden: Bool) {
    let wasHidden = container.isHidden
    container.isHidden = hidden
    tabBar.isHidden = hidden
    container.isUserInteractionEnabled = !hidden
    if hidden {
      tabBar.layer.removeAllAnimations()
      tabBar.transform = .identity
    } else if wasHidden && container.window != nil && !UIAccessibility.isReduceMotionEnabled {
      tabBar.transform = CGAffineTransform(translationX: 0, y: container.bounds.height)
      UIView.animate(
        withDuration: 0.32,
        delay: 0,
        usingSpringWithDamping: 0.86,
        initialSpringVelocity: 0,
        options: [.allowUserInteraction, .beginFromCurrentState]
      ) {
        self.tabBar.transform = .identity
      }
    }
  }

  private func applyParams(_ params: [String: Any]) {
    if let isDark = params["isDark"] as? Bool {
      container.overrideUserInterfaceStyle = isDark ? .dark : .light
    }

    if let hidden = params["hidden"] as? Bool {
      setHidden(hidden)
    }

    let labels = params["labels"] as? [String] ?? []
    let symbols = params["symbols"] as? [String] ?? []
    let selectedSymbols = params["selectedSymbols"] as? [String] ?? []
    let selectedIndex = params["selectedIndex"] as? Int ?? 0

    if !labels.isEmpty {
      let needsRebuild = lastRawLabels != labels || (tabBar.items?.count ?? 0) != labels.count
      if needsRebuild {
        lastRawLabels = labels
        let displayLabels = symmetricallyBalancedLabels(labels)
        var newItems: [UITabBarItem] = []
        for index in 0..<labels.count {
          let symbolName = index < symbols.count ? symbols[index] : "circle"
          let selectedSymbolName =
            index < selectedSymbols.count ? selectedSymbols[index] : symbolName
          let image = UIImage(systemName: symbolName)
          let selectedImage = UIImage(systemName: selectedSymbolName)
          let item = UITabBarItem(
            title: displayLabels[index],
            image: image,
            selectedImage: selectedImage
          )
          item.accessibilityLabel = labels[index]
          item.tag = index
          newItems.append(item)
        }
        tabBar.setItems(newItems, animated: false)
      }
    }

    if let items = tabBar.items, selectedIndex >= 0, selectedIndex < items.count {
      if tabBar.selectedItem !== items[selectedIndex] {
        tabBar.selectedItem = items[selectedIndex]
      }
    }
  }

  func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
    let feedback = UISelectionFeedbackGenerator()
    feedback.prepare()
    feedback.selectionChanged()
    channel.invokeMethod("onSelect", arguments: item.tag)
  }
}
