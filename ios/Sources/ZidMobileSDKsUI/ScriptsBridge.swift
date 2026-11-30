import ZidMobileSDKs
import SwiftUI
import WebKit

/// Runs the store's tracking snippets in one hidden WebView. iOS suspends WebContent for a backgrounded app by itself, so there is no timer to pause here.
@MainActor
public final class ScriptsBridge: NSObject, ObservableObject, WKNavigationDelegate {
    @Published public private(set) var html: String?
    @Published private(set) var mounted = false
    var idleNanoseconds: UInt64 = 30_000_000_000
    private var release: Task<Void, Never>?
    private(set) var baseURL: URL?
    private var webView: WKWebView?
    private var pending: [String] = []
    private var loaded = false
    private var started = false
    private var resolved = false

    public override init() { super.init() }

    /// Fetches the store's scripts once, after the first frame so the fetch never competes with it.
    public func start(storeHost: String, scripts: Bool = true) async {
        await start(storeHost: storeHost, scripts: scripts, load: Self.fetch)
    }

    func start(storeHost: String, scripts: Bool, load: (String) async throws -> (JSONValue?, String)) async {
        guard scripts else { return finish(nil) }
        guard !started else { return }
        started = true
        await Task.yield()
        do {
            let (payload, uuid) = try await load(storeHost)
            baseURL = try storeOrigin(storeHost)
            finish(scriptsBridgeHtml(payload, storeUuid: uuid))
        } catch { finish(nil) }
    }

    private static func fetch(_ storeHost: String) async throws -> (JSONValue?, String) {
        let config = try storefrontConfiguration(storeHost)
        async let scriptsPayload = StorefrontAPI.storeScripts(apiConfiguration: config)
        async let uuid = storeUuid(storeHost)
        return try await (scriptsPayload, uuid)
    }

    // Store is a non-Sendable class: keep it off the main actor so only its uuid String crosses.
    nonisolated private static func storeUuid(_ storeHost: String) async throws -> String {
        let config = try storefrontConfiguration(storeHost)
        return try await StorefrontAPI.storeSettings(apiConfiguration: config).uuid.uuidString.lowercased()
    }

    private func finish(_ page: String?) {
        resolved = true
        html = page
        if page == nil { pending.removeAll() } else if !pending.isEmpty { keepMounted() }
    }

    private func keepMounted() {
        mounted = true
        release?.cancel()
        release = Task { [weak self, idleNanoseconds] in
            try? await Task.sleep(nanoseconds: idleNanoseconds)
            guard !Task.isCancelled, let self else { return }
            self.webView = nil
            self.loaded = false
            self.mounted = false
        }
    }

    var pendingCount: Int { pending.count }

    public func send(_ event: ScriptsEvent, product: JSONValue, quantity: Int = 1) {
        guard !resolved || html != nil else { return }
        let js = scriptsEventCall(event, product: product, quantity: quantity) + "true;"
        if loaded, let webView {
            webView.evaluateJavaScript(js, completionHandler: nil)
        } else {
            pending.append(js)
        }
        if html != nil { keepMounted() }
    }

    func makeWebView(html: String, baseURL: URL) -> WKWebView {
        if let webView { return webView }
        let view = WKWebView(frame: .zero, configuration: WKWebViewConfiguration())
        webView = view
        view.navigationDelegate = self
        #if canImport(UIKit)
        view.isUserInteractionEnabled = false
        #endif
        view.loadHTMLString(html, baseURL: baseURL)
        return view
    }

    public func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        guard webView === self.webView else { return }
        loaded = true
        for js in pending { webView.evaluateJavaScript(js, completionHandler: nil) }
        pending.removeAll()
    }
}

/// Mount it once at the app root; it is invisible and holds a WebView only while events arrive.
public struct ZidScriptsBridge: View {
    let storeHost: String
    let scripts: Bool
    @ObservedObject var bridge: ScriptsBridge

    public init(storeHost: String, scripts: Bool = true, bridge: ScriptsBridge) {
        self.storeHost = storeHost
        self.scripts = scripts
        self.bridge = bridge
    }

    public var body: some View {
        Group {
            if bridge.mounted, let html = bridge.html, let baseURL = bridge.baseURL {
                HiddenWebView(html: html, baseURL: baseURL, bridge: bridge)
                    .frame(width: 1, height: 1)
                    .offset(x: -10, y: -10)
                    .allowsHitTesting(false)
            }
        }
        .task { await bridge.start(storeHost: storeHost, scripts: scripts) }
    }
}

#if canImport(UIKit)
private struct HiddenWebView: UIViewRepresentable {
    let html: String, baseURL: URL, bridge: ScriptsBridge
    func makeUIView(context: Context) -> WKWebView { bridge.makeWebView(html: html, baseURL: baseURL) }
    func updateUIView(_ view: WKWebView, context: Context) {}
}
#else
private struct HiddenWebView: NSViewRepresentable {
    let html: String, baseURL: URL, bridge: ScriptsBridge
    func makeNSView(context: Context) -> WKWebView { bridge.makeWebView(html: html, baseURL: baseURL) }
    func updateNSView(_ view: WKWebView, context: Context) {}
}
#endif
