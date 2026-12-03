import Foundation
import Security

/// The session secret and this phone's device key, kept in the Keychain. The device key survives deleting and
/// reinstalling the app, so a reinstall keeps the same device slot (as ANDROID_ID does on Android).
enum Keychain {
    private static let service = "com.markhorprep.app"

    static var token: String? {
        get { read("session") }
        set { if let newValue { write("session", newValue) } else { delete("session") } }
    }

    static var deviceKey: String {
        if let k = read("device-key") { return k }
        let k = UUID().uuidString.lowercased()
        write("device-key", k)
        return k
    }

    private static func query(_ account: String) -> [String: Any] {
        [kSecClass as String: kSecClassGenericPassword, kSecAttrService as String: service, kSecAttrAccount as String: account]
    }

    private static func read(_ account: String) -> String? {
        var q = query(account)
        q[kSecReturnData as String] = true
        q[kSecMatchLimit as String] = kSecMatchLimitOne
        var out: AnyObject?
        guard SecItemCopyMatching(q as CFDictionary, &out) == errSecSuccess, let data = out as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    private static func write(_ account: String, _ value: String) {
        let data = Data(value.utf8)
        let q = query(account)
        if SecItemUpdate(q as CFDictionary, [kSecValueData as String: data] as CFDictionary) == errSecItemNotFound {
            var add = q
            add[kSecValueData as String] = data
            add[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
            SecItemAdd(add as CFDictionary, nil)
        }
    }

    private static func delete(_ account: String) { SecItemDelete(query(account) as CFDictionary) }
}
