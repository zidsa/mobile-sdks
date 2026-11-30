import Foundation

public enum StorefrontError: Error { case emptyHost, invalidHost }

/// Vitrin picks the store from the request's Host header, so every call goes to the store's own domain.
public func storeApiBase(_ storeHost: String) throws -> String {
    var host = storeHost.trimmingCharacters(in: .whitespaces)
    for scheme in ["https://", "http://"] where host.hasPrefix(scheme) { host.removeFirst(scheme.count) }
    host = String(host.prefix { $0 != "/" })
    guard !host.isEmpty else { throw StorefrontError.emptyHost }
    guard URL(string: "https://\(host)")?.host != nil else { throw StorefrontError.invalidHost }
    return "https://\(host)/api/v1"
}

public func storefrontConfiguration(_ storeHost: String) throws -> ZidStorefrontAPIAPIConfiguration {
    let codable = CodableHelper()
    codable.dateFormatter = VitrinDateFormatter()
    return ZidStorefrontAPIAPIConfiguration(basePath: try storeApiBase(storeHost), codableHelper: codable)
}

/// Vitrin sends UTC datetimes with no offset (cart `created_at`: `2026-11-25T12:38:59`), which the generated formatter rejects.
final class VitrinDateFormatter: OpenISO8601DateFormatter, @unchecked Sendable {
    static let naiveUTC: DateFormatter = {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .iso8601)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        return formatter
    }()

    override func date(from string: String) -> Date? {
        super.date(from: string) ?? Self.naiveUTC.date(from: String(string.prefix(19)))
    }
}
