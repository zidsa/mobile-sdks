import Foundation
import SwiftUI
import ZidMobileSDKs
import ZidMobileSDKsUI

@main
struct ZidStorefrontExampleApp: App {
    var body: some Scene {
        #if os(macOS)
        WindowGroup { ContentView() }.defaultSize(width: 480, height: 800)
        #else
        WindowGroup { ContentView() }
        #endif
    }
}

enum Route: Hashable {
    case screen(String, product: String? = nil, category: String? = nil, brand: String? = nil, query: String? = nil, post: String? = nil, page: String? = nil)
    case login, checkout
}

let home = Route.screen("home")

func screenURL(_ file: String) -> URL? { Bundle.module.url(forResource: file, withExtension: nil, subdirectory: "screens") }

let screens: [String: Screen] = {
    var screens: [String: Screen] = [:]
    for name in ["home", "new-arrivals"] {
        if let url = screenURL("\(name).json"), let screen = try? Screen(data: Data(contentsOf: url)) { screens["\(name).json"] = screen }
    }
    for name in ["products", "product", "categories", "category", "brands", "brand", "not_found", "cart", "reviews", "questions", "blogs", "blog", "page", "faqs", "shipping_payment"] { screens[name] = try? kitPage(name) }
    screens["home"] = screens["home.json"]
    return screens
}()

struct ContentView: View {
    let storeHost = ProcessInfo.processInfo.environment["ZID_STORE"] ?? "shop.zid.store"
    let scriptsOn = ProcessInfo.processInfo.environment["ZID_SCRIPTS"] != "off"
    @State private var route = ProcessInfo.processInfo.environment["ZID_PRODUCT"].map { Route.screen("product", product: $0) } ?? home
    @State private var message = ""
    @State private var search = ""
    @State private var theme = readTheme(nil)
    @State private var storeHome = homeScreen(nil)
    @StateObject private var scripts = ScriptsBridge()
    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Button("Home") { route = home }
                Button("Categories") { route = .screen("categories") }
                Button("Brands") { route = .screen("brands") }
                Button("404") { route = .screen("not_found") }
                Spacer()
                Button("Log in") { route = .login }
                Button("Cart") { route = .screen("cart") }
            }
            .font(.callout)
            .padding()
            HStack(spacing: 12) {
                Button("Blog") { route = .screen("blogs") }
                Button("FAQs") { route = .screen("faqs") }
                Button("Shipping") { route = .screen("shipping_payment") }
                Button("Page") { openFirstPage() }
                Spacer()
            }
            .font(.callout)
            .padding(.horizontal)
            TextField("Search products", text: $search)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.search)
                .onSubmit { route = .screen("products", query: search.isEmpty ? nil : search) }
                .padding(.horizontal)
            if !message.isEmpty { Text(message).padding(8) }
            switch route {
            case .screen(let name, let product, let category, let brand, let query, let post, let page):
                if let screen = name == "home" ? Optional(storeHome) : screens[name] {
                    ScreenView(screen: screen, storeHost: storeHost, productSlug: product, categoryIds: category, brandSlug: brand,
                               query: query, post: post, page: page, theme: theme, onAction: onAction, onError: { message = String(describing: $0) },
                               onCartChange: { event, item, quantity in scripts.send(event, product: ["id": item["product_id"] ?? .null], quantity: quantity) })
                        .id(route)
                        .onAppear { if let product { scripts.send(.productView, product: ["id": .string(product)]) } }
                } else {
                    Text("No screen \(name)").padding()
                }
            case .login:
                StoreWebView(storeHost: storeHost, flow: .login { message = "Logged in"; route = home })
            case .checkout:
                StoreWebView(storeHost: storeHost, flow: .checkout { code in message = "Order \(code) placed"; route = home })
            }
        }
        .background(ZidScriptsBridge(storeHost: storeHost, scripts: scriptsOn, bridge: scripts))
        .onAppear { print("ZidExample: scripts=\(scriptsOn ? "on" : "off")") }
        .task {
            guard let config = try? storefrontConfiguration(storeHost) else { return }
            let settings = try? await StorefrontAPI.templateSettings(template: .home, apiConfiguration: config)
            theme = readTheme(settings)
            if let settings { storeHome = homeScreen(settings) }
        }
    }

    func onAction(_ action: Action) {
        switch action {
        case .openProduct(let slug): route = .screen("product", product: slug)
        case .openCategory(let category): route = .screen("category", category: category)
        case .openBrand(let brand): route = .screen("brand", brand: brand)
        case .openBlog(let post): route = .screen("blog", post: post)
        case .openPage(let page): route = .screen("page", page: page)
        // The product carries over, so the product page's See all opens that product's reviews or questions.
        case .openScreen(let name):
            var product: String? = nil
            if case .screen(_, let p, _, _, _, _, _) = route { product = p }
            route = screens[name] != nil ? .screen(name, product: product) : .screen("not_found")
        case .openUrl(let url, _): if let url = URL(string: url) { openURL(url) }
        case .openCart: route = .screen("cart")
        case .openCheckout: route = .checkout
        case .addToCart(let product, let quantity): Task { message = await add(product, quantity, scripts) }
        case .search(let query): route = .screen("products", query: query)
        }
    }

    func openFirstPage() {
        Task {
            do {
                if let slug = try await firstPageSlug() { onAction(.openPage(slug)) } else { message = "This store has no pages" }
            } catch { message = String(describing: error) }
        }
    }

    nonisolated func firstPageSlug() async throws -> String? {
        try await StorefrontAPI.listBlogs(apiConfiguration: try storefrontConfiguration(storeHost)).first?.slug
    }

    nonisolated func add(_ product: String, _ quantity: Int, _ scripts: ScriptsBridge) async -> String {
        do {
            let config = try storefrontConfiguration(storeHost)
            _ = try await CheckoutAPI.addCartItem(bodyAddCartItemCartItemsPost: BodyAddCartItemCartItemsPost(productId: product, quantity: quantity), apiConfiguration: config)
            await scripts.send(.addToCart, product: ["id": .string(product)], quantity: quantity)
            let cart = try await CheckoutAPI.getCart(apiConfiguration: config)
            return "Added to cart (\(cart.productsCount.map(String.init) ?? "?") items)"
        } catch { return String(describing: error) }
    }
}
