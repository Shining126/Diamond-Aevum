import Flutter
import UIKit
import WidgetKit

/// Besides Flutter's own work, receives the link of the home screen widget.
class SceneDelegate: FlutterSceneDelegate {
  override func scene(
    _ scene: UIScene, willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    WidgetAction.receive(connectionOptions.urlContexts)
    super.scene(scene, willConnectTo: session, options: connectionOptions)
  }

  override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    WidgetAction.receive(URLContexts)
    super.scene(scene, openURLContexts: URLContexts)
  }
}

/// The app's side of the widget: what it has to show, and what was pressed on it
/// until Dart asks for it.
///
/// It is not in `AppDelegate.swift` because there WidgetKit, which brings SwiftUI
/// along, would hide the photo picker of PhotosUI.
enum WidgetAction {
  static func show(_ data: String) -> String {
    let outcome = WidgetStore.save(data)
    WidgetCenter.shared.reloadAllTimelines()
    return outcome
  }

  private static var pending: String?

  /// Tells Dart that there is something to take.
  static var onReceived: (() -> Void)?

  static func receive(_ contexts: Set<UIOpenURLContext>) {
    guard let url = contexts.first(where: { $0.url.scheme == "diamondaevum" })?.url else { return }
    pending = url.host
    onReceived?()
  }

  static func take() -> String? {
    defer { pending = nil }
    return pending
  }
}
