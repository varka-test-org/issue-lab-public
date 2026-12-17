import Foundation

struct Preferences {
    @UserDefault("hotkey", default: "fn") var hotkey: String
    @UserDefault("language", default: "auto") var language: String
}

@propertyWrapper
struct UserDefault<T> {
    let key: String
    let `default`: T
    init(_ key: String, default value: T) { self.key = key; self.default = value }
    var wrappedValue: T {
        get { UserDefaults.standard.object(forKey: key) as? T ?? `default` }
        set { UserDefaults.standard.set(newValue, forKey: key) }
    }
}
