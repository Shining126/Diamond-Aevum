import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var notificationChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    if let tabRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumNativeTabBar") {
      let factory = NativeIosTabBarFactory(messenger: tabRegistrar.messenger())
      tabRegistrar.register(factory, withId: "diamond_aevum/ios_tab_bar")
    }

    if let notifRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "DiamondAevumNotifications") {
      let channel = FlutterMethodChannel(
        name: "diamond_aevum/notifications",
        binaryMessenger: notifRegistrar.messenger()
      )
      channel.setMethodCallHandler { call, result in
        switch call.method {
        case "requestPermission":
          UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .badge, .sound]
          ) { granted, _ in
            DispatchQueue.main.async {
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
      let currentItems = tabBar.items ?? []
      let needsRebuild =
        currentItems.count != labels.count
        || zip(currentItems, labels).contains { $0.0.title != $0.1 }
      if needsRebuild {
        var newItems: [UITabBarItem] = []
        for index in 0..<labels.count {
          let symbolName = index < symbols.count ? symbols[index] : "circle"
          let selectedSymbolName =
            index < selectedSymbols.count ? selectedSymbols[index] : symbolName
          let image = UIImage(systemName: symbolName)
          let selectedImage = UIImage(systemName: selectedSymbolName)
          let item = UITabBarItem(
            title: labels[index],
            image: image,
            selectedImage: selectedImage
          )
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
    channel.invokeMethod("onSelect", arguments: item.tag)
  }
}
