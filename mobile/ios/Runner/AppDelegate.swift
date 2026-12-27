import AVFoundation
import Flutter
import LocalAuthentication
import Photos
import PhotosUI
import UIKit
import UniformTypeIdentifiers
import UserNotifications

private extension Notification.Name {
  static let diamondAevumShakeDetected = Notification.Name("diamondAevumShakeDetected")
}

extension UIWindow {
  open override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
    super.motionEnded(motion, with: event)
    if motion == .motionShake {
      NotificationCenter.default.post(name: .diamondAevumShakeDetected, object: nil)
    }
  }
}

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var notificationChannel: FlutterMethodChannel?
  private var permissionsChannel: FlutterMethodChannel?
  private var securityChannel: FlutterMethodChannel?
  private var filesChannel: FlutterMethodChannel?
  private var filesBridge: NativeIosFilesBridge?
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
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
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
  }
}

private final class NativeIosFilesBridge: NSObject, UIDocumentPickerDelegate, PHPickerViewControllerDelegate, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIAdaptivePresentationControllerDelegate {
  private let onModalBegin: () -> Void
  private let onModalEnd: () -> Void
  private var pendingImportResult: FlutterResult?
  private var pendingGalleryResult: FlutterResult?
  private var pendingCameraResult: FlutterResult?
  private var modalOpen = false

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

  private func markModalClosed() {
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

    case "exportFile":
      guard
        let args = call.arguments as? [String: Any],
        let fileName = args["fileName"] as? String,
        let typedData = args["bytes"] as? FlutterStandardTypedData,
        let presenter = topViewController()
      else {
        result(false)
        return
      }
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
          self?.markModalClosed()
        }
        markModalOpened()
        presenter.present(activityVC, animated: true) {
          result(true)
        }
      } catch {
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
      var contentTypes: [UTType] = [.commaSeparatedText, .plainText]
      if let xlsxType = UTType(filenameExtension: "xlsx") {
        contentTypes.append(xlsxType)
      }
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
      pendingCameraResult = result
      let picker = UIImagePickerController()
      picker.sourceType = .camera
      if UIImagePickerController.isCameraDeviceAvailable(.front) {
        picker.cameraDevice = .front
      }
      picker.allowsEditing = false
      picker.delegate = self
      picker.presentationController?.delegate = self
      markModalOpened()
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
    guard let url = urls.first, let data = try? Data(contentsOf: url) else {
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
    guard let provider = results.first?.itemProvider,
      provider.canLoadObject(ofClass: UIImage.self)
    else {
      res?(nil)
      return
    }
    provider.loadObject(ofClass: UIImage.self) { object, _ in
      DispatchQueue.main.async {
        guard let image = object as? UIImage, let jpeg = image.jpegData(compressionQuality: 0.92) else {
          res?(nil)
          return
        }
        let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(
          "diamond_aevum_picked_\(Int(Date().timeIntervalSince1970)).jpg"
        )
        do {
          try jpeg.write(to: tempURL, options: .atomic)
          res?(tempURL.path)
        } catch {
          res?(nil)
        }
      }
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
    guard let image = info[.originalImage] as? UIImage,
      let jpeg = image.jpegData(compressionQuality: 0.92)
    else {
      res?(nil)
      return
    }
    let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(
      "diamond_aevum_camera_\(Int(Date().timeIntervalSince1970)).jpg"
    )
    do {
      try jpeg.write(to: tempURL, options: .atomic)
      res?(tempURL.path)
    } catch {
      res?(nil)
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
    // Forza distribuzione equa (20% ciascuno): Home resta perfettamente al centro.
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

  /// Bilancia simmetricamente le larghezze tipografiche delle coppie speculari
  /// `(0, 4)` e `(1, 3)` attorno a **Home (2)** usando spazi sottili `\u{2009}`
  /// racchiusi in word-joiner `\u{2060}` (non rimossi da UIKit): così la capsula
  /// Liquid Glass di iOS 26 mantiene Home perfettamente centrata sull'asse dello schermo.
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

  private func applyParams(_ params: [String: Any]) {
    if let isDark = params["isDark"] as? Bool {
      container.overrideUserInterfaceStyle = isDark ? .dark : .light
    }

    if let hidden = params["hidden"] as? Bool {
      container.isHidden = hidden
      tabBar.isHidden = hidden
      container.isUserInteractionEnabled = !hidden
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
