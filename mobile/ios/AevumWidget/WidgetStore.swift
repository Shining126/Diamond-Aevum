import Foundation

/// The box shared by the app and its widget: the app writes the texts of the
/// next days, the widget reads them. Compiled in both.
enum WidgetStore {
  private static let key = "widget_data"

  static func save(_ data: String) {
    UserDefaults(suiteName: group)?.set(data, forKey: key)
  }

  static func load() -> Data? {
    UserDefaults(suiteName: group)?.string(forKey: key)?.data(using: .utf8)
  }

  /// Programs that install an app with the user's own Apple ID rename the
  /// group: the name in use is in the profile they add to the bundle.
  private static let group: String = {
    let fallback = "group.com.diamondaevum.diamondAevum"
    guard
      let url = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
      let file = try? Data(contentsOf: url),
      let start = file.range(of: Data("<?xml".utf8)),
      let end = file.range(of: Data("</plist>".utf8), in: start.lowerBound..<file.endIndex),
      let profile = try? PropertyListSerialization.propertyList(
        from: file.subdata(in: start.lowerBound..<end.upperBound), format: nil
      ) as? [String: Any],
      let entitlements = profile["Entitlements"] as? [String: Any],
      let groups = entitlements["com.apple.security.application-groups"] as? [String]
    else { return fallback }
    return groups.sorted().first { $0.lowercased().contains("diamondaevum") }
      ?? groups.sorted().first ?? fallback
  }()
}
