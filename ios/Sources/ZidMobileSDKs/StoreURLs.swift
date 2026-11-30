import Foundation

public func storeOrigin(_ storeHost: String) throws -> URL {
    guard let url = URL(string: String(try storeApiBase(storeHost).dropLast("/api/v1".count))) else { throw StorefrontError.invalidHost }
    return url
}

public func loginURL(_ storeHost: String) throws -> URL {
    guard let url = URL(string: "\(try storeOrigin(storeHost))/auth/login?redirect_to=%2F") else { throw StorefrontError.invalidHost }
    return url
}

public func checkoutURL(_ storeHost: String) throws -> URL {
    try storeOrigin(storeHost).appendingPathComponent("checkout")
}

/// Login is over once the WebView is back on a store page outside the login and SSO flows.
public func isLoginDone(_ url: URL, storeHost: String) -> Bool {
    guard let path = storePath(url, storeHost) else { return false }
    return path.range(of: #"^/(auth|sso|api)(/|$)"#, options: .regularExpression) == nil
}

/// The order code when the URL is the store's thank-you page (Vitrin `customer/routes/orders.py`: `order_completed`, `order_invoice_alias`), else nil.
public func orderCode(from url: URL, storeHost: String) -> String? {
    guard let parts = storePath(url, storeHost)?.split(separator: "/").map(String.init) else { return nil }
    switch parts.count == 3 ? (parts[0], parts[2]) : ("", "") {
    case ("order-completed", "invoice"), ("orders", "completed"): return parts[1]
    default: return nil
    }
}

/// The URL path without Vitrin's optional locale prefix (/ar/..., /en-sa/...), or nil when the URL is off the store.
func storePath(_ url: URL, _ storeHost: String) -> String? {
    guard url.scheme == "https", let origin = try? storeOrigin(storeHost), url.host?.lowercased() == origin.host?.lowercased() else { return nil }
    return url.path.replacingOccurrences(of: #"^/[a-zA-Z]{2}(-[a-zA-Z]{2})?(?=/|$)"#, with: "", options: .regularExpression)
}
