import ZidMobileSDKs
import Foundation
import SwiftUI

/// Renders a builder screen natively. Taps call `onAction`; the app decides where they go.
/// Give it a bounded slot: it is its own vertical scroller.
public struct ScreenView: View {
    let storeHost: String, lang: String, productSlug: String?, categoryIds: String?, brandSlug: String?, searchQuery: String?
    let postSlug: String?, pageSlug: String?
    let theme: KitTheme
    let onAction: (Action) -> Void, onError: (Error) -> Void
    let onCartChange: (ScriptsEvent, JSONValue, Int) -> Void
    let screen: Screen?, url: URL?
    @State private var loaded: (url: URL, result: Result<Screen, Error>)?

    /// `productSlug` is the product a product screen shows when its product_detail block names none.
    /// `categoryIds` (comma-separated ids) is the category a category screen shows when its product_grid names none.
    /// `brandSlug` and `query` are the brand and search a products or brand screen is opened for.
    /// `post` and `page` are the blog post and page a screen is opened for.
    /// `onError` gets each skipped block (`ScreenError.invalid`) and each failed request; that block renders empty.
    /// `onCartChange` is called after the cart block changed a quantity, with the add or remove event, the cart item
    /// (API JSON) and the quantity changed, so the app can forward it to the scripts bridge.
    public init(screen: Screen, storeHost: String, lang: String = "en", productSlug: String? = nil, categoryIds: String? = nil,
                brandSlug: String? = nil, query: String? = nil, post: String? = nil, page: String? = nil, theme: KitTheme = readTheme(nil),
                onAction: @escaping (Action) -> Void, onError: @escaping (Error) -> Void = { _ in },
                onCartChange: @escaping (ScriptsEvent, JSONValue, Int) -> Void = { _, _, _ in }) {
        self.init(storeHost: storeHost, lang: lang, productSlug: productSlug, categoryIds: categoryIds, brandSlug: brandSlug,
                  query: query, post: post, page: page, theme: theme, screen: screen, url: nil, onAction: onAction, onError: onError, onCartChange: onCartChange)
    }

    /// Loads the screen JSON from `url` (https or a bundled file) and shows an error view when it is not a v1 screen.
    public init(url: URL, storeHost: String, lang: String = "en", productSlug: String? = nil, categoryIds: String? = nil,
                brandSlug: String? = nil, query: String? = nil, post: String? = nil, page: String? = nil, theme: KitTheme = readTheme(nil),
                onAction: @escaping (Action) -> Void, onError: @escaping (Error) -> Void = { _ in },
                onCartChange: @escaping (ScriptsEvent, JSONValue, Int) -> Void = { _, _, _ in }) {
        self.init(storeHost: storeHost, lang: lang, productSlug: productSlug, categoryIds: categoryIds, brandSlug: brandSlug,
                  query: query, post: post, page: page, theme: theme, screen: nil, url: url, onAction: onAction, onError: onError, onCartChange: onCartChange)
    }

    private init(storeHost: String, lang: String, productSlug: String?, categoryIds: String?, brandSlug: String?, query: String?,
                 post: String?, page: String?, theme: KitTheme, screen: Screen?, url: URL?, onAction: @escaping (Action) -> Void,
                 onError: @escaping (Error) -> Void, onCartChange: @escaping (ScriptsEvent, JSONValue, Int) -> Void) {
        self.storeHost = storeHost; self.lang = lang; self.productSlug = productSlug; self.categoryIds = categoryIds
        self.brandSlug = brandSlug; self.searchQuery = query; self.theme = theme
        self.postSlug = post; self.pageSlug = page
        self.onAction = onAction; self.onError = onError; self.onCartChange = onCartChange; self.screen = screen; self.url = url
    }

    public var body: some View {
        if let screen { render(screen) } else if let url {
            switch loaded?.url == url ? loaded?.result : nil {
            case .success(let screen)?: render(screen)
            case .failure(let error)?: Text("This screen could not be shown.\n\(String(describing: error))").foregroundColor(.secondary).padding()
            case nil: ProgressView().task(id: url) {
                do { loaded = (url, .success(try await Screen.load(from: url))) } catch { loaded = (url, .failure(error)); onError(error) }
            }
            }
        }
    }

    func render(_ screen: Screen) -> some View {
        let floating = screen.blocks.first { if case .cartButton(_, "floating") = $0 { return true } else { return false } }
        return ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let title = screen.title { Text(title.resolve(lang)).font(.title2.bold()) }
                ForEach(Array(screen.blocks.enumerated()), id: \.offset) { _, block in
                    if block != floating { blockView(block) }
                }
            }
            // The product, category, brand, query, post and page are the identity, so changing one reloads a mounted screen's blocks.
            .id([productSlug, categoryIds, brandSlug, searchQuery, postSlug, pageSlug])
            .padding()
            .foregroundColor(Color(hex: theme.colors["foreground"]) ?? .primary)
        }
        .background(Color(hex: theme.colors["background"]) ?? .clear)
        .overlay(alignment: .bottomTrailing) {
            if case .cartButton(let label, _)? = floating { cartButton(label).padding() }
        }
        .onAppear { screen.skipped.forEach { onError(ScreenError.invalid($0)) } }
    }

    @ViewBuilder func blockView(_ block: Block) -> some View {
        let config = try? storefrontConfiguration(storeHost)
        switch block {
        case .text(let text, let style, let align, let action):
            tappable(action) {
                Text(text.resolve(lang))
                    .font(["title": .title2, "subtitle": .headline, "caption": .caption][style] ?? .body)
                    .multilineTextAlignment(["center": .center, "end": .trailing][align] ?? .leading)
                    .frame(maxWidth: .infinity, alignment: ["center": .center, "end": .trailing][align] ?? .leading)
            }
        case .image(let src, let alt, let ratio, let action):
            tappable(action) { remoteImage(src, ratio: ratio ?? 1).accessibilityLabel(alt?.resolve(lang) ?? "") }
        case .banner(let slides, let ratio, let autoplay):
            Banner(slides: slides, ratio: ratio ?? 1.5, autoplaySeconds: autoplay, lang: lang, onAction: onAction)
        case .productGrid(let title, let source, let limit, let layout, let columns, let action):
            Loaded(key: block, onError: onError) {
                guard let config else { throw StorefrontError.invalidHost }
                let brand = try await brandId(source, config)
                var categories = categories(source)
                if let ref = categories, ref.range(of: #"^\d+(,\d+)*$"#, options: .regularExpression) == nil {
                    guard let id = categoryId(try await CategoriesAPI.listCategories(apiConfiguration: config).arrayValue ?? [], ref) else { return [] }
                    categories = id
                }
                return try await ProductsAPI.listProducts(pageSize: String(limit), q: query(source), sortBy: source["sort_by"], order: source["order"],
                                                          categories: categories, brand: brand,
                                                          onSale: source["on_sale"], availability: source["availability"], apiConfiguration: config)["results"]?.arrayValue ?? []
            } content: { products in
                VStack(alignment: .leading) {
                    if let title { tappable(action) { Text(title.resolve(lang)).font(.headline) } }
                    if layout == "carousel" {
                        ScrollView(.horizontal) { HStack { ForEach(Array(products.enumerated()), id: \.offset) { productCard($0.element).frame(width: 160) } } }
                    } else {
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: gridColumns(columns, theme))) { ForEach(Array(products.enumerated()), id: \.offset) { productCard($0.element) } }
                    }
                }
            }
        case .categoryList(let title, let parent, let ids, let layout, let columns):
            Loaded(key: block, onError: onError) {
                guard let config else { throw StorefrontError.invalidHost }
                return categoryList(try await CategoriesAPI.listCategories(apiConfiguration: config).arrayValue ?? [], parent: parent, ids: ids)
            } content: { categories in
                VStack(alignment: .leading) {
                    if let title { Text(title.resolve(lang)).font(.headline) }
                    let cells = ForEach(Array(categories.enumerated()), id: \.offset) { categoryCard($0.element, image: layout != "list") }
                    switch layout {
                    case "carousel": ScrollView(.horizontal) { HStack { cells } }
                    case "list": VStack(alignment: .leading) { cells }
                    default: LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: columns)) { cells }
                    }
                }
            }
        case .brandList(let title, let layout, let columns):
            Loaded(key: block, onError: onError) {
                guard let config else { throw StorefrontError.invalidHost }
                return try await Self.brands(config)
            } content: { brands in
                VStack(alignment: .leading) {
                    if let title { Text(title.resolve(lang)).font(.headline) }
                    let cells = ForEach(Array(brands.enumerated()), id: \.offset) { brandCard($0.element, image: layout != "list") }
                    switch layout {
                    case "carousel": ScrollView(.horizontal) { HStack { cells } }
                    case "list": VStack(alignment: .leading) { cells }
                    default: LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: columns)) { cells }
                    }
                }
            }
        case .productDetail(let product):
            if let slug = product ?? productSlug {
                Loaded(key: slug, onError: onError) {
                    guard let config else { throw StorefrontError.invalidHost }
                    return [try await ProductsAPI.productBySlug(slug: slug, apiConfiguration: config)]
                } content: { rows in
                    if let p = rows.first { productDetail(p) }
                }
            }
        case .cartButton(let label, _):
            cartButton(label).frame(maxWidth: .infinity)
        case .cart:
            if let config { CartView(config: config, theme: theme, onAction: onAction, onCartChange: onCartChange, onError: onError) }
        case .feedback(let kind, let limit):
            if let slug = productSlug {
                Loaded(key: [kind, slug, limit.map(String.init)], onError: onError) {
                    guard let config else { throw StorefrontError.invalidHost }
                    return [try await Self.feedback(kind, product: slug, limit: limit, config)]
                } content: { rows in
                    if let page = rows.first { feedback(kind, page, preview: limit != nil) }
                }
            }
        case .faqs:
            Loaded(key: "faqs", onError: onError, load: {
                guard let config else { throw StorefrontError.invalidHost }
                return [try await Self.loadPage("faqs", config)]
            }, content: { rows in
                ContentLines(lines: Self.faqLines(rows.first))
            }, showsError: true)
        case .shippingPayment:
            Loaded(key: "shipping-payment", onError: onError, load: {
                guard let config else { throw StorefrontError.invalidHost }
                return [try await Self.loadShippingPayment(config)]
            }, content: { rows in
                ContentLines(lines: Self.shippingPaymentLines(rows.first, lang))
            }, showsError: true)
        case .blogList(let limit):
            BlogList(limit: limit, config: config, theme: theme, onAction: onAction, onError: onError)
        case .blogPost(let post):
            if let slug = post ?? postSlug {
                Loaded(key: ["blog", slug], onError: onError, load: {
                    guard let config else { throw StorefrontError.invalidHost }
                    return [try await Self.loadBlogPost(slug, config)]
                }, content: { rows in
                    if let data = rows.first {
                        VStack(alignment: .leading, spacing: 8) {
                            if let cover = Self.blogCover(data) { remoteImage(cover, ratio: 16.0 / 9, radius: theme.radius) }
                            Article(title: data["title"]?.stringValue, text: data["content"]?.stringValue.map(htmlText) ?? "")
                        }
                    }
                }, showsError: true)
            }
        case .page(let page):
            if let slug = page ?? pageSlug {
                Loaded(key: ["page", slug], onError: onError, load: {
                    guard let config else { throw StorefrontError.invalidHost }
                    return [try await Self.loadPage(slug, config)]
                }, content: { rows in
                    if let data = rows.first {
                        Article(title: data["title"]?.stringValue, text: data["content"]?.stringValue.map(htmlText) ?? "")
                    }
                }, showsError: true)
            }
        case .links(let title, let items):
            VStack(alignment: .leading, spacing: 12) {
                if let title { Text(title.resolve(lang)).font(.headline) }
                ForEach(Array(items.enumerated()), id: \.offset) { _, item in
                    Button(item.label.resolve(lang)) { onAction(item.action) }
                }
            }
        case .testimonials(let title, let items):
            VStack(alignment: .leading, spacing: 8) {
                if let title { Text(title.resolve(lang)).font(.headline) }
                ForEach(Array(items.enumerated()), id: \.offset) { _, item in
                    let row = TestimonialRow(item, lang)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(row.text)
                        if let name = row.name { Text(name).fontWeight(.semibold) }
                        if let rating = row.rating, let stars = row.stars {
                            Text(stars)
                                .foregroundColor(Color(hex: theme.colors["primary"]) ?? .primary)
                                .accessibilityLabel("\(rating)/5")
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .overlay(RoundedRectangle(cornerRadius: theme.radius).stroke(Color(hex: theme.colors["border"]) ?? .gray))
                }
            }
        }
    }

    func categories(_ source: [String: String]) -> String? { source["categories"] ?? categoryIds }
    func query(_ source: [String: String]) -> String? { source["q"] ?? searchQuery }
    func brandFilter(_ source: [String: String]) -> String? { source["brand"] ?? brandSlug }

    /// The products API filters brands by id, while an open_brand action may name one by slug.
    func brandId(_ source: [String: String], _ config: ZidStorefrontAPIAPIConfiguration) async throws -> UUID? {
        guard let brand = brandFilter(source) else { return nil }
        if let id = UUID(uuidString: brand) { return id }
        return try await Self.brandId(slug: brand, config)
    }

    // Brand and PaginatedBrands are non-Sendable classes: fetch them off the main actor so only Sendable values cross.
    nonisolated static func brands(_ config: ZidStorefrontAPIAPIConfiguration) async throws -> [JSONValue] {
        try await BrandsAPI.listBrands(apiConfiguration: config).results.map {
            .dictionary(["id": .string($0.id.uuidString), "slug": .string($0.slug), "name": .string($0.name), "logo": .string($0.logo)])
        }
    }

    nonisolated static func brandId(slug: String, _ config: ZidStorefrontAPIAPIConfiguration) async throws -> UUID {
        try await BrandsAPI.brandDetails(slug: slug, apiConfiguration: config).id
    }

    /// Both endpoints match the product id only, while open_product may name the product by slug.
    nonisolated static func feedback(_ kind: String, product: String, limit: Int?, _ config: ZidStorefrontAPIAPIConfiguration) async throws -> JSONValue {
        let id = UUID(uuidString: product) != nil ? product : try await ProductsAPI.productBySlug(slug: product, apiConfiguration: config)["id"]?.stringValue ?? product
        let size = String(limit ?? 48)
        return kind == "reviews" ? try await ProductsAPI.listProductReviews(productId: id, pageSize: size, apiConfiguration: config)
                                 : try await ProductsAPI.listProductQuestions(productId: id, pageSize: size, apiConfiguration: config)
    }

    // The generated models are non-Sendable classes: fetch them off the main actor and hand back the JSON C blocks render.
    nonisolated static func loadBlogCategories(_ config: ZidStorefrontAPIAPIConfiguration) async throws -> JSONValue {
        try JSONValue(try await StorefrontAPI.listBlogCategories(apiConfiguration: config))
    }

    nonisolated static func loadBlogPosts(limit: Int, category: String?, _ config: ZidStorefrontAPIAPIConfiguration) async throws -> JSONValue {
        try JSONValue(try await StorefrontAPI.listBlogsPosts(pageSize: limit, category: category, apiConfiguration: config))
    }

    nonisolated static func loadBlogPost(_ slug: String, _ config: ZidStorefrontAPIAPIConfiguration) async throws -> JSONValue {
        try JSONValue(try await StorefrontAPI.blogs(slug: slug, apiConfiguration: config))
    }

    nonisolated static func loadPage(_ slug: String, _ config: ZidStorefrontAPIAPIConfiguration) async throws -> JSONValue {
        try JSONValue(try await StorefrontAPI.pages(slug: slug, apiConfiguration: config))
    }

    nonisolated static func loadShippingPayment(_ config: ZidStorefrontAPIAPIConfiguration) async throws -> JSONValue {
        try await StorefrontAPI.shippingPayment(apiConfiguration: config)
    }

    nonisolated static func blogCategories(_ page: JSONValue?) -> [BlogCategoryItem] {
        (page?["results"]?.arrayValue ?? []).compactMap { category in
            guard let name = category["name"]?.stringValue, let slug = category["slug"]?.stringValue else { return nil }
            return BlogCategoryItem(name: name, slug: slug)
        }
    }

    nonisolated static func blogPosts(_ page: JSONValue?) -> [BlogPostItem] {
        (page?["results"]?.arrayValue ?? []).compactMap { post in
            guard let title = post["title"]?.stringValue, let slug = post["slug"]?.stringValue else { return nil }
            return BlogPostItem(title: title, snippet: post["snippet"]?.stringValue.flatMap { $0.isEmpty ? nil : $0 },
                                cover: blogCover(post), action: .openBlog(slug))
        }
    }

    nonisolated static func blogCover(_ post: JSONValue) -> URL? {
        (post["cover"]?["image"]?["large"]?.stringValue ?? post["cover"]?["image"]?["full_size"]?.stringValue)
            .flatMap(URL.init(string:))
    }

    nonisolated static func faqLines(_ page: JSONValue?) -> [ContentLine] {
        (page?["content"]?.arrayValue ?? []).flatMap { faq -> [ContentLine] in
            [ContentLine(faq["question"]?.stringValue ?? "", .strong), ContentLine(htmlText(faq["answer"]?.stringValue ?? ""))]
        }
    }

    nonisolated static func shippingPaymentLines(_ data: JSONValue?, _ lang: String) -> [ContentLine] {
        var lines = [ContentLine("Shipping", .header)]
        for method in data?["shipping_methods"]?.arrayValue ?? [] {
            lines.append(ContentLine(LocalizedText.parse(method["name"])?.resolve(lang) ?? "", .strong))
            for cost in method["cost"]?.arrayValue ?? [] {
                lines.append(ContentLine("\(cost["title"]?.stringValue ?? "") \(cost["cost_string"]?.stringValue ?? "")".trimmingCharacters(in: .whitespaces)))
            }
            for fee in method["cod_fee"]?.arrayValue ?? [] where isTruthy(fee["is_cod_enabled"]) {
                let title = "Cash on delivery \(fee["title"]?.stringValue ?? "")".trimmingCharacters(in: .whitespaces)
                lines.append(ContentLine("\(title) \(fee["cod_fee_string"]?.stringValue ?? "")".trimmingCharacters(in: .whitespaces)))
            }
        }
        lines.append(ContentLine("Payment", .header))
        for method in data?["payment_methods"]?.arrayValue ?? [] where isTruthy(method["enabled"]) {
            lines.append(ContentLine(LocalizedText.parse(method["name"])?.resolve(lang) ?? "", .strong))
            if (contentNumber(method["fees"]) ?? 0) != 0 { lines.append(ContentLine(method["fees_string"]?.stringValue ?? "")) }
        }
        let banks = (data?["banks"]?.arrayValue ?? []).filter { isTruthy($0["is_visible"]) }
        if !banks.isEmpty {
            lines.append(ContentLine("Bank accounts", .header))
            for bank in banks {
                lines.append(ContentLine(bank["bank"]?["name"]?.stringValue ?? "", .strong))
                for key in ["beneficiary_name", "account_number", "iban"] {
                    if let value = bank[key]?.stringValue, !value.isEmpty { lines.append(ContentLine(value)) }
                }
            }
        }
        return lines
    }

    func feedback(_ kind: String, _ page: JSONValue, preview: Bool) -> some View {
        let results = page["results"]?.arrayValue ?? []
        let count = page["count"]?.intValue ?? 0
        return VStack(alignment: .leading, spacing: 6) {
            Text("\(kind == "reviews" ? "Reviews" : "Questions") (\(count))").font(.headline)
            ForEach(Array(results.enumerated()), id: \.offset) { _, r in
                VStack(alignment: .leading, spacing: 4) {
                    if kind == "reviews" {
                        Text(reviewHeading(r))
                        if let comment = r["comment"]?.stringValue, !comment.isEmpty { Text(comment) }
                        if let reply = r["reply"]?["text"]?.stringValue { Text(reply).padding(.leading, 12) }
                    } else {
                        Text(r["question"]?.stringValue ?? "").bold()
                        ForEach(Array((r["answers"]?.arrayValue ?? []).enumerated()), id: \.offset) { Text($0.element["answer"]?.stringValue ?? "").padding(.leading, 12) }
                    }
                }
            }
            if preview && count > 0 { Button("See all") { onAction(.openScreen(kind)) } }
        }
    }

    func cartButton(_ label: LocalizedText?) -> some View {
        primary(Button(label.map { $0.resolve(lang) } ?? "Cart") { onAction(.openCart) })
    }

    func primary(_ button: some View) -> some View {
        button.buttonStyle(.borderedProminent)
            .tint(Color(hex: theme.colors["primary"]) ?? .accentColor)
            .foregroundColor(Color(hex: theme.colors["primaryForeground"]) ?? .white)
    }

    func productCard(_ p: JSONValue) -> some View {
        Button { p["slug"]?.stringValue.map { onAction(.openProduct($0)) } } label: {
            VStack(alignment: .leading) {
                remoteImage(productImage(p), ratio: 1, radius: theme.radius)
                Text(p["name"]?.stringValue ?? "").lineLimit(2)
                Text(p["formatted_price"]?.stringValue ?? "").font(.caption)
            }
        }.buttonStyle(.plain)
    }

    func categoryCard(_ c: JSONValue, image: Bool) -> some View {
        Button { c["slug"]?.stringValue.map { onAction(.openCategory($0)) } } label: {
            VStack(alignment: .leading) {
                if image, let url = c["image"]?.stringValue.flatMap(URL.init(string:)) { remoteImage(url, ratio: 1, radius: theme.radius) }
                Text(c["name"]?.stringValue ?? "")
            }
        }.buttonStyle(.plain)
    }

    func brandCard(_ b: JSONValue, image: Bool) -> some View {
        Button { (b["slug"]?.stringValue ?? b["id"]?.stringValue).map { onAction(.openBrand($0)) } } label: {
            VStack(alignment: .leading) {
                if image, let logo = b["logo"]?.stringValue, !logo.isEmpty, let url = URL(string: logo) { remoteImage(url, ratio: 1, radius: theme.radius) }
                Text(b["name"]?.stringValue ?? "")
            }
        }.buttonStyle(.plain)
    }

    func productDetail(_ p: JSONValue) -> some View {
        let images = (p["images"]?.arrayValue ?? []).compactMap(mediumURL)
        let related = p["related_products"]?.arrayValue ?? []
        let description = p["description"]?.stringValue.map(htmlText) ?? ""
        return VStack(alignment: .leading, spacing: 8) {
            ScrollView(.horizontal) { HStack { ForEach(images.isEmpty ? Array(productImage(p).map { [$0] } ?? []) : images, id: \.self) { remoteImage($0, ratio: 1, radius: theme.radius).frame(width: 280) } } }
            Text(p["name"]?.stringValue ?? "").font(.title2.bold())
            Text(p["formatted_price"]?.stringValue ?? "").font(.headline)
            primary(Button("Add to cart") { addToCart(p).map(onAction) }).frame(maxWidth: .infinity)
            if !description.isEmpty { Text(description) }
            if !related.isEmpty {
                VStack(alignment: .leading) {
                    if let title = p["related_products_title"]?.stringValue { Text(title).font(.headline) }
                    ScrollView(.horizontal) { HStack { ForEach(Array(related.enumerated()), id: \.offset) { productCard($0.element).frame(width: 160) } } }
                }
            }
        }
    }

    @ViewBuilder func tappable(_ action: Action?, @ViewBuilder content: () -> some View) -> some View {
        if let action { Button { onAction(action) } label: { content() }.buttonStyle(.plain) } else { content() }
    }
}

struct BlogCategoryItem: Equatable {
    let name: String, slug: String
}

struct BlogPostItem: Equatable {
    let title: String, snippet: String?, cover: URL?, action: Action
}

struct TestimonialRow: Equatable {
    let text: String, name: String?, rating: Int?

    init(_ item: Testimonial, _ lang: String) {
        text = item.text.resolve(lang)
        name = item.name?.resolve(lang)
        rating = item.rating
    }

    var stars: String? { rating.map { String(repeating: "★", count: $0) } }
}

struct ContentLine: Equatable {
    enum Style { case header, strong, body }
    let text: String, style: Style

    init(_ text: String, _ style: Style = .body) {
        self.text = text; self.style = style
    }
}

struct BlogList: View {
    let limit: Int, config: ZidStorefrontAPIAPIConfiguration?, theme: KitTheme
    let onAction: (Action) -> Void, onError: (Error) -> Void
    @State private var category: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Loaded(key: "blog-categories", onError: onError, load: {
                guard let config else { throw StorefrontError.invalidHost }
                return [try await ScreenView.loadBlogCategories(config)]
            }, content: { rows in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(Array(ScreenView.blogCategories(rows.first).enumerated()), id: \.offset) { _, item in
                            Button(item.name) { category = item.slug }
                                .buttonStyle(.bordered)
                                .tint(Color(hex: item.slug == category ? theme.colors["primary"] : theme.colors["border"]))
                                .accessibilityLabel(Text(item.name))
                        }
                    }
                }
            }, showsError: true)
            Loaded(key: ["blog-posts", String(limit), category], onError: onError, load: {
                guard let config else { throw StorefrontError.invalidHost }
                return [try await ScreenView.loadBlogPosts(limit: limit, category: category, config)]
            }, content: { rows in
                VStack(alignment: .leading, spacing: 16) {
                    ForEach(Array(ScreenView.blogPosts(rows.first).enumerated()), id: \.offset) { _, item in
                        Button { onAction(item.action) } label: {
                            VStack(alignment: .leading, spacing: 6) {
                                if let cover = item.cover { remoteImage(cover, ratio: 16.0 / 9, radius: theme.radius) }
                                Text(item.title).font(.headline)
                                if let snippet = item.snippet { Text(snippet) }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(Text(item.title))
                    }
                }
            }, showsError: true)
        }
    }
}

struct ContentLines: View {
    let lines: [ContentLine]

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                Text(line.text)
                    .font(line.style == .header ? .headline : .body)
                    .fontWeight(line.style == .body ? .regular : .bold)
                    .padding(.top, line.style == .header ? 8 : 0)
            }
        }
    }
}

struct Article: View {
    let title: String?, text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let title, !title.isEmpty { Text(title).font(.title2.bold()).accessibilityAddTraits(.isHeader) }
            if !text.isEmpty { Text(text) }
        }
    }
}

func isTruthy(_ value: JSONValue?) -> Bool {
    switch value {
    case .bool(let flag)?: return flag
    case .int(let number)?: return number != 0
    case .double(let number)?: return number != 0
    case .string(let text)?: return !text.isEmpty && text != "0" && text != "false"
    default: return false
    }
}

func contentNumber(_ value: JSONValue?) -> Double? {
    switch value {
    case .int(let number)?: return Double(number)
    case .double(let number)?: return number
    default: return nil
    }
}

func remoteImage(_ url: URL?, ratio: Double, radius: Double = 0) -> some View {
    Color.secondary.opacity(0.1).aspectRatio(CGFloat(ratio), contentMode: .fit)
        .overlay(AsyncImage(url: url) { $0.resizable().scaledToFill() } placeholder: { EmptyView() })
        .clipShape(RoundedRectangle(cornerRadius: radius))
}

extension Color {
    init?(hex: String?) {
        guard var hex = hex?.trimmingCharacters(in: .whitespaces), hex.hasPrefix("#") else { return nil }
        hex.removeFirst()
        if hex.count == 3 { hex = hex.map { "\($0)\($0)" }.joined() }
        guard hex.count == 6 || hex.count == 8, let value = UInt64(hex, radix: 16) else { return nil }
        let shift = hex.count == 8 ? 8 : 0
        self.init(.sRGB,
                  red: Double((value >> (shift + 16)) & 0xFF) / 255,
                  green: Double((value >> (shift + 8)) & 0xFF) / 255,
                  blue: Double((value >> shift) & 0xFF) / 255,
                  opacity: shift == 8 ? Double(value & 0xFF) / 255 : 1)
    }
}

struct Banner: View {
    let slides: [BannerSlide], ratio: Double, autoplaySeconds: Double?, lang: String, onAction: (Action) -> Void
    @State private var page = 0

    var body: some View {
        TabView(selection: $page) {
            ForEach(Array(slides.enumerated()), id: \.offset) { i, s in
                Button { s.action.map(onAction) } label: {
                    VStack(alignment: .leading) {
                        remoteImage(s.image, ratio: ratio).accessibilityLabel(s.alt?.resolve(lang) ?? "")
                        if let t = s.title { Text(t.resolve(lang)).font(.headline) }
                        if let t = s.subtitle { Text(t.resolve(lang)).font(.caption) }
                    }
                }.buttonStyle(.plain).tag(i)
            }
        }
        #if os(iOS)
        .tabViewStyle(.page)
        #endif
        .aspectRatio(CGFloat(ratio) * 0.8, contentMode: .fit)
        .task(id: autoplaySeconds) {
            guard let seconds = autoplaySeconds else { return }
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: UInt64(seconds * 1_000_000_000))
                page = (page + 1) % slides.count
            }
        }
    }
}

struct Loaded<Key: Equatable, Content: View>: View {
    let key: Key, onError: (Error) -> Void, load: () async throws -> [JSONValue]
    @ViewBuilder let content: ([JSONValue]) -> Content
    var showsError = false
    @State private var rows: [JSONValue]?
    @State private var failure: String?

    var body: some View {
        Group {
            if let failure, showsError { Text(failure) }
            else if let rows { content(rows) }
            else { ProgressView().frame(maxWidth: .infinity) }
        }
        .task(id: key) {
            failure = nil
            do { rows = try await load() } catch { rows = []; failure = String(describing: error); onError(error) }
        }
    }
}

func gridColumns(_ columns: Int?, _ theme: KitTheme) -> Int { columns ?? theme.cardColumns }

struct CartView: View {
    let config: ZidStorefrontAPIAPIConfiguration, theme: KitTheme
    let onAction: (Action) -> Void, onCartChange: (ScriptsEvent, JSONValue, Int) -> Void, onError: (Error) -> Void
    @State private var cart: JSONValue?
    @State private var loaded = false
    @State private var version = 0
    @State private var failure: String?

    var body: some View {
        let items = cart?["products"]?.arrayValue ?? []
        Group {
            if !loaded { ProgressView().frame(maxWidth: .infinity) }
            else if items.isEmpty { Text(cart == nil ? "The cart did not load." : "Your cart is empty").padding() }
            else {
                VStack(alignment: .leading, spacing: 8) {
                    ForEach(Array(items.enumerated()), id: \.offset) { _, item in
                        let quantity = item["quantity"]?.intValue ?? 0
                        HStack(alignment: .top) {
                            if let thumb = item["images"]?.arrayValue?.first?["thumbs"]?["small"]?.stringValue.flatMap(URL.init(string:)) { remoteImage(thumb, ratio: 1, radius: theme.radius).frame(width: 64) }
                            VStack(alignment: .leading) {
                                Text(item["name"]?.stringValue ?? "").lineLimit(2)
                                Text(item["total_string"]?.stringValue ?? "")
                                HStack {
                                    Button("−") { change(item, quantity - 1) }
                                    Text("\(quantity)")
                                    Button("+") { change(item, quantity + 1) }
                                    Button("Remove") { change(item, 0) }
                                }
                            }
                        }
                    }
                    if let failure { Text(failure).foregroundColor(.red) }
                    ForEach(Array((cart?["totals"]?.arrayValue ?? []).enumerated()), id: \.offset) { _, row in
                        HStack {
                            Text(row["title"]?.stringValue ?? "")
                            Spacer()
                            Text(row["value_string"]?.stringValue ?? "")
                        }.font(row["code"]?.stringValue == "total" ? .body.weight(.semibold) : .body)
                    }
                    Button("Checkout") { onAction(.openCheckout) }
                        .buttonStyle(.borderedProminent).frame(maxWidth: .infinity)
                        .tint(Color(hex: theme.colors["primary"]) ?? .accentColor)
                }
            }
        }
        .task(id: version) {
            do { cart = try await Self.load(config) } catch { onError(error) }
            loaded = true
        }
    }

    func change(_ item: JSONValue, _ quantity: Int) {
        guard let id = item["id"].flatMap({ $0.stringValue ?? $0.intValue.map(String.init) }) else { return }
        let before = item["quantity"]?.intValue ?? 0
        Task {
            do {
                try await Self.write(id, quantity, config)
                if let moved = cartEvent(before: before, after: quantity) { onCartChange(moved.event, item, moved.quantity) }
                failure = nil
                version += 1
            } catch { failure = String(describing: error); onError(error) }
        }
    }

    // Cart and CartItemResponse are non-Sendable classes: read and write off the main actor and pass back only JSONValue.
    nonisolated static func load(_ config: ZidStorefrontAPIAPIConfiguration) async throws -> JSONValue {
        try JSONDecoder().decode(JSONValue.self, from: JSONEncoder().encode(try await CheckoutAPI.getCart(apiConfiguration: config)))
    }

    nonisolated static func write(_ id: String, _ quantity: Int, _ config: ZidStorefrontAPIAPIConfiguration) async throws {
        if quantity > 0 { _ = try await CheckoutAPI.updateCartItem(itemId: id, quantity: quantity, apiConfiguration: config) }
        else { _ = try await CheckoutAPI.removeCartItem(itemId: id, apiConfiguration: config) }
    }
}
