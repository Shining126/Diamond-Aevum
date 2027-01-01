import Foundation
import Security

/// The texts the app leaves for its widget. Compiled in both.
///
/// They pass through the Keychain and not through an App Group: programs that
/// install the app with a free Apple ID, such as Sideloadly, do not get App
/// Groups, while app and widget always share at least one Keychain group.
enum WidgetStore {
  private static let item: [String: Any] = [
    kSecClass as String: kSecClassGenericPassword,
    kSecAttrService as String: "com.diamondaevum.widget",
    kSecAttrAccount as String: "data",
  ]

  /// Returns the outcome in words, for the app's log.
  static func save(_ data: String) -> String {
    // Without naming a group this removes the copies in all of them.
    SecItemDelete(item as CFDictionary)
    var new = item
    new[kSecValueData as String] = Data(data.utf8)
    // The widget is also refreshed while the phone is locked.
    new[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly

    var status = errSecMissingEntitlement
    for (name, group) in groups {
      new[kSecAttrAccessGroup as String] = group
      status = SecItemAdd(new as CFDictionary, nil)
      if status == errSecSuccess { return "saved (\(name))" }
    }
    return "error \(status)"
  }

  /// Looks in every group of the widget, whichever the app has written to.
  static func load() -> (data: Data?, status: OSStatus) {
    var query = item
    query[kSecReturnData as String] = true
    query[kSecMatchLimit as String] = kSecMatchLimitOne
    var result: CFTypeRef?
    let status = SecItemCopyMatching(query as CFDictionary, &result)
    return (result as? Data, status)
  }

  /// Our own group; the one of the whole team, which iOS takes literally with
  /// its asterisk and is what Sideloadly gives to both; the app's first one.
  private static var groups: [(String, String?)] {
    guard let team = team else { return [("default", nil)] }
    return [
      ("own", "\(team).com.diamondaevum.diamondAevum.shared"),
      ("team", "\(team).*"),
      ("default", nil),
    ]
  }

  /// The team that signed this copy: in the profile added by whoever installed
  /// it or, without one, in the value written by Xcode.
  private static var team: String? {
    if let url = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
      let file = try? Data(contentsOf: url),
      let start = file.range(of: Data("<?xml".utf8)),
      let end = file.range(of: Data("</plist>".utf8), in: start.lowerBound..<file.endIndex),
      let profile = try? PropertyListSerialization.propertyList(
        from: file.subdata(in: start.lowerBound..<end.upperBound), format: nil
      ) as? [String: Any],
      let entitlements = profile["Entitlements"] as? [String: Any],
      let id = entitlements["application-identifier"] as? String,
      let team = id.split(separator: ".").first
    {
      return String(team)
    }
    let built = Bundle.main.object(forInfoDictionaryKey: "AppIdentifierPrefix") as? String
    return built?.split(separator: ".").first.map(String.init)
  }
}
