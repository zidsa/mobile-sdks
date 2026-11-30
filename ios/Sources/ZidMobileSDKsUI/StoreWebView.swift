import ZidMobileSDKs
import Foundation
import SwiftUI
import WebKit

/// The shopper session is Vitrin's cookies. The generated client keeps them in `HTTPCookieStorage.shared`
/// (URLSession's default); a WebView keeps its own jar, so the SDK copies the store's cookies across.
@MainActor
public enum StoreSession {
    public static func copyToWebView(storeHost: String, jar: WKHTTPCookieStore = WKWebsiteDataStore.default().httpCookieStore) async {
        for cookie in storeCookies(HTTPCookieStorage.shared.cookies ?? [], storeHost) {
            await jar.setCookie(cookie)
        }
    }

    public static func copyFromWebView(storeHost: String, jar: WKHTTPCookieStore = WKWebsiteDataStore.default().httpCookieStore) async {
        for cookie in storeCookies(await jar.allCookies(), storeHost) {
            HTTPCookieStorage.shared.setCookie(cookie)
        }
    }

    static func storeCookies(_ cookies: [HTTPCookie], _ storeHost: String) -> [HTTPCookie] {
        cookies.filter { matches($0, storeHost) }
    }

    public static func logout(storeHost: String, jar: WKHTTPCookieStore = WKWebsiteDataStore.default().httpCookieStore) async {
        for cookie in storeCookies(HTTPCookieStorage.shared.cookies ?? [], storeHost) {
            HTTPCookieStorage.shared.deleteCookie(cookie)
        }
        for cookie in storeCookies(await jar.allCookies(), storeHost) {
            await jar.deleteCookie(cookie)
        }
    }

    static func matches(_ cookie: HTTPCookie, _ storeHost: String) -> Bool {
        guard let host = (try? storeOrigin(storeHost))?.host?.lowercased() else { return false }
        let domain = cookie.domain.lowercased().trimmingCharacters(in: CharacterSet(charactersIn: "."))
        return host == domain || host.hasSuffix("." + domain)
    }
}

/// The store's own login or checkout page in a WebView, sharing the API client's session.
public struct StoreWebView: View {
    public enum Flow: Sendable {
        /// Calls `done` once the shopper is back on a store page after logging in.
        case login(done: @MainActor () -> Void)
        /// Calls `completed` with the order code when the thank-you page loads.
        case checkout(completed: @MainActor (_ orderCode: String) -> Void)
    }

    let storeHost: String
    let flow: Flow
    @State private var ready = false

    public init(storeHost: String, flow: Flow) {
        self.storeHost = storeHost
        self.flow = flow
    }

    public var body: some View {
        Group {
            switch (ready, Result { try startURL }) {
            case (_, .failure(let error)): Text(verbatim: "Cannot open \(storeHost): \(error)")
            case (true, .success(let url)): WebView(url: url, storeHost: storeHost, flow: flow)
            case (false, _): ProgressView()
            }
        }
        .task {
            await StoreSession.copyToWebView(storeHost: storeHost)
            ready = true
        }
    }

    var startURL: URL {
        get throws {
            switch flow {
            case .login: try loginURL(storeHost)
            case .checkout: try checkoutURL(storeHost)
            }
        }
    }
}

@MainActor
final class WebViewCoordinator: NSObject, WKNavigationDelegate {
    let storeHost: String
    let flow: StoreWebView.Flow
    private var finished = false

    init(storeHost: String, flow: StoreWebView.Flow) {
        self.storeHost = storeHost
        self.flow = flow
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if let url = webView.url, let callback = handOff(url) { finish(callback) }
    }

    func handOff(_ url: URL) -> (@MainActor () -> Void)? {
        guard !finished else { return nil }
        switch flow {
        case .login(let done) where isLoginDone(url, storeHost: storeHost):
            finished = true
            return done
        case .checkout(let completed):
            guard let code = orderCode(from: url, storeHost: storeHost) else { return nil }
            finished = true
            return { completed(code) }
        default:
            return nil
        }
    }

    private func finish(_ callback: @escaping @MainActor () -> Void) {
        Task {
            await StoreSession.copyFromWebView(storeHost: storeHost)
            callback()
        }
    }
}

#if canImport(UIKit)
struct WebView: UIViewRepresentable {
    let url: URL, storeHost: String, flow: StoreWebView.Flow
    func makeCoordinator() -> WebViewCoordinator { WebViewCoordinator(storeHost: storeHost, flow: flow) }
    func makeUIView(context: Context) -> WKWebView { load(context.coordinator) }
    func updateUIView(_ view: WKWebView, context: Context) {}
}
#else
struct WebView: NSViewRepresentable {
    let url: URL, storeHost: String, flow: StoreWebView.Flow
    func makeCoordinator() -> WebViewCoordinator { WebViewCoordinator(storeHost: storeHost, flow: flow) }
    func makeNSView(context: Context) -> WKWebView { load(context.coordinator) }
    func updateNSView(_ view: WKWebView, context: Context) {}
}
#endif

extension WebView {
    @MainActor func load(_ coordinator: WebViewCoordinator) -> WKWebView {
        let view = WKWebView(frame: .zero, configuration: WKWebViewConfiguration())
        view.navigationDelegate = coordinator
        view.load(URLRequest(url: url))
        return view
    }
}
