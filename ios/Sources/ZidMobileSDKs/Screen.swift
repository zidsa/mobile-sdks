import Foundation

/// A string, or one string per language code (`{"en": "...", "ar": "..."}`).
public struct LocalizedText: Sendable, Equatable {
    public let values: [String: String]

    public func resolve(_ lang: String) -> String { values[lang] ?? values["en"] ?? values.sorted { $0.key < $1.key }.first?.value ?? "" }

    package static func parse(_ v: JSONValue?) -> LocalizedText? {
        switch v {
        case .string(let s)? where !s.isEmpty: return LocalizedText(values: ["en": s])
        case .dictionary(let d)?:
            let m = d.compactMapValues { $0.stringValue.flatMap { $0.isEmpty ? nil : $0 } }
            return m.isEmpty ? nil : LocalizedText(values: m)
        default: return nil
        }
    }
}

/// What a tap asks the app to do. The app decides where it goes.
public enum Action: Sendable, Equatable {
    case openProduct(String)
    case openCategory(String)
    case openBrand(String)
    /// An https URL, or a path relative to the screen's URL: resolve it with `Screen.url(for:)`.
    case openScreen(String)
    case openUrl(String, external: Bool)
    case openCart
    case openCheckout
    case openBlog(String)
    case openPage(String)
    case addToCart(product: String, quantity: Int)
    case search(String?)

    package static func parse(_ v: JSONValue?) -> Action? {
        guard let v else { return nil }
        let s = { (k: String) in v[k]?.stringValue.flatMap { $0.isEmpty ? nil : $0 } }
        switch v["type"]?.stringValue {
        case "open_product": return s("product").map(Action.openProduct)
        case "open_category": return s("category").map(Action.openCategory)
        case "open_brand": return s("brand").map(Action.openBrand)
        case "open_screen": return s("url").map(Action.openScreen)
        case "open_url": return s("url").map { .openUrl($0, external: v["external"]?.boolValue ?? false) }
        case "open_cart": return .openCart
        case "open_checkout": return .openCheckout
        case "open_blog": return s("post").map(Action.openBlog)
        case "open_page": return s("page").map(Action.openPage)
        case "add_to_cart": return s("product").map { .addToCart(product: $0, quantity: max(v["quantity"]?.intValue ?? 1, 1)) }
        case "search": return .search(s("query"))
        default: return nil
        }
    }
}

public struct BannerSlide: Sendable, Equatable {
    public let image: URL, alt: LocalizedText?, title: LocalizedText?, subtitle: LocalizedText?, action: Action?
}

public struct LinkItem: Sendable, Equatable {
    public let label: LocalizedText, action: Action
}

public struct Testimonial: Sendable, Equatable {
    public let text: LocalizedText
    public let name: LocalizedText?
    public let rating: Int?
}

public enum Block: Sendable, Equatable {
    case text(LocalizedText, style: String, align: String, action: Action?)
    case image(src: URL, alt: LocalizedText?, aspectRatio: Double?, action: Action?)
    case banner(slides: [BannerSlide], aspectRatio: Double?, autoplaySeconds: Double?)
    /// `source` holds GET /products query parameters by their API names; `limit` is sent as `page_size`.
    case productGrid(title: LocalizedText?, source: [String: String], limit: Int, layout: String, columns: Int?, action: Action?)
    case categoryList(title: LocalizedText?, parent: String?, ids: String?, layout: String, columns: Int)
    case brandList(title: LocalizedText?, layout: String, columns: Int)
    case productDetail(product: String?)
    case cartButton(label: LocalizedText?, placement: String)
    case cart
    /// `kind` is "reviews" or "questions". `limit` nil lists up to 48; set, it is a preview with a See all link.
    case feedback(kind: String, limit: Int?)
    case blogList(limit: Int)
    case blogPost(post: String?)
    case page(page: String?)
    case faqs
    case shippingPayment
    case links(title: LocalizedText?, items: [LinkItem])
    case testimonials(title: LocalizedText?, items: [Testimonial])
}

public enum ScreenError: Error, Equatable { case invalid(String) }

public struct Screen: Sendable, Equatable {
    public let title: LocalizedText?
    public let blocks: [Block]
    /// Each block the parser dropped and why, so a bad screen is visible to the host.
    public let skipped: [String]
    public let baseURL: URL?

    /// Throws `ScreenError.invalid` when the top level is not a v1 screen; a bad block is skipped instead.
    public init(data: Data, baseURL: URL? = nil) throws {
        guard let o = try? JSONDecoder().decode(JSONValue.self, from: data), let top = o.dictionaryValue else { throw ScreenError.invalid("not a JSON object") }
        guard case .int(1)? = o["version"] else { throw ScreenError.invalid("version must be 1") }
        guard let arr = o["blocks"]?.arrayValue else { throw ScreenError.invalid("blocks is missing") }
        if let unknown = top.keys.sorted().first(where: { !["$schema", "version", "title", "blocks"].contains($0) }) { throw ScreenError.invalid("unknown top-level field \(unknown)") }
        if let schema = o["$schema"], !Contract.str(schema) { throw ScreenError.invalid("$schema must be a string") }
        if let title = o["title"], !Contract.text(title) { throw ScreenError.invalid("title must be text") }
        var blocks: [Block] = [], skipped: [String] = []
        for (i, b) in arr.enumerated() {
            if Contract.block(b), let block = Self.parseBlock(b) { blocks.append(block) } else { skipped.append("blocks[\(i)] \(b["type"]?.stringValue ?? ""): unknown type or invalid field") }
        }
        self.title = LocalizedText.parse(o["title"])
        self.blocks = blocks
        self.skipped = skipped
        self.baseURL = baseURL
    }

    public static func load(from url: URL, session: URLSession = .shared) async throws -> Screen {
        try Screen(data: try await session.data(from: url).0, baseURL: url)
    }

    /// Resolves an `open_screen` url against this screen's URL.
    public func url(for path: String) -> URL? { URL(string: path, relativeTo: baseURL)?.absoluteURL }

    static func parseBlock(_ o: JSONValue) -> Block? {
        let text = { (k: String) in LocalizedText.parse(o[k]) }
        let str = { (k: String) in o[k]?.stringValue.flatMap { $0.isEmpty ? nil : $0 } }
        let action = Action.parse(o["action"])
        switch o["type"]?.stringValue {
        case "text":
            guard let t = text("text") else { return nil }
            return .text(t, style: str("style") ?? "body", align: str("align") ?? "start", action: action)
        case "image":
            guard let src = httpsURL(o["src"]) else { return nil }
            return .image(src: src, alt: text("alt"), aspectRatio: positive(o["aspect_ratio"]), action: action)
        case "banner":
            let slides = (o["slides"]?.arrayValue ?? []).compactMap { s -> BannerSlide? in
                guard let img = httpsURL(s["image"]) else { return nil }
                return BannerSlide(image: img, alt: LocalizedText.parse(s["alt"]), title: LocalizedText.parse(s["title"]), subtitle: LocalizedText.parse(s["subtitle"]), action: Action.parse(s["action"]))
            }
            return slides.isEmpty ? nil : .banner(slides: slides, aspectRatio: positive(o["aspect_ratio"]), autoplaySeconds: positive(o["autoplay_seconds"]))
        case "product_grid":
            var source: [String: String] = [:]
            for (k, v) in o["source"]?.dictionaryValue ?? [:] { source[k] = v.stringValue ?? v.boolValue.map { String($0) } }
            return .productGrid(title: text("title"), source: source, limit: clamp(o["limit"], 12, 1...48), layout: str("layout") ?? "grid", columns: o["columns"].map { clamp($0, 2, 1...4) }, action: action)
        case "category_list":
            return .categoryList(title: text("title"), parent: str("parent"), ids: str("ids"), layout: str("layout") ?? "grid", columns: clamp(o["columns"], 3, 1...4))
        case "brand_list":
            return .brandList(title: text("title"), layout: str("layout") ?? "grid", columns: clamp(o["columns"], 3, 1...4))
        case "product_detail": return .productDetail(product: str("product"))
        case "cart_button": return .cartButton(label: text("label"), placement: str("placement") ?? "inline")
        case "cart": return .cart
        case "reviews", "questions": return .feedback(kind: str("type")!, limit: o["limit"]?.intValue)
        case "blog_list": return .blogList(limit: clamp(o["limit"], 48, 1...48))
        case "blog_post": return .blogPost(post: str("post"))
        case "page": return .page(page: str("page"))
        case "faqs": return .faqs
        case "shipping_payment": return .shippingPayment
        case "links":
            let items = (o["items"]?.arrayValue ?? []).compactMap { s -> LinkItem? in
                guard let label = LocalizedText.parse(s["label"]), let a = Action.parse(s["action"]) else { return nil }
                return LinkItem(label: label, action: a)
            }
            return items.isEmpty ? nil : .links(title: text("title"), items: items)
        case "testimonials":
            let items = (o["items"]?.arrayValue ?? []).compactMap { t -> Testimonial? in
                guard let quote = LocalizedText.parse(t["text"]) else { return nil }
                return Testimonial(text: quote, name: LocalizedText.parse(t["name"]), rating: t["rating"]?.intValue)
            }
            return items.isEmpty ? nil : .testimonials(title: text("title"), items: items)
        default: return nil
        }
    }

    init(blocks: [Block]) {
        self.title = nil
        self.blocks = blocks
        self.skipped = []
        self.baseURL = nil
    }
}

enum Contract {
    typealias Check = @Sendable (JSONValue) -> Bool
    typealias Shape = [String: Check]

    static func whole(_ pattern: String) -> Check { { v in v.stringValue.map { $0.range(of: "\\A(?:\(pattern))\\z", options: .regularExpression) != nil } ?? false } }
    static let str: Check = { $0.stringValue != nil }
    static let ref: Check = { !($0.stringValue ?? "").isEmpty }
    static let bool: Check = { $0.boolValue != nil }
    static let https = whole(#"https://\S+"#)
    static let categoryIds = whole("[0-9]+(,[0-9]+)*")
    static let uuid = whole("[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}")
    static let positive: Check = { v in switch v { case .int(let i): return i > 0; case .double(let d): return d > 0; default: return false } }
    static func int(_ r: ClosedRange<Int>) -> Check { { v in if case .int(let i) = v { return r.contains(i) } else { return false } } }
    static func oneOf(_ values: String...) -> Check { { v in v.stringValue.map(values.contains) ?? false } }
    static let text: Check = { v in
        if let s = v.stringValue { return !s.isEmpty }
        guard let d = v.dictionaryValue, !d.isEmpty else { return false }
        return d.allSatisfy { whole("[a-z]{2}")(.string($0.key)) && !($0.value.stringValue ?? "").isEmpty }
    }
    static func fits(_ shape: Shape, _ required: [String] = []) -> Check { { v in
        guard let d = v.dictionaryValue else { return false }
        return required.allSatisfy { d[$0] != nil } && d.allSatisfy { k, value in shape[k]?(value) ?? false }
    } }
    static func list(_ item: @escaping Check) -> Check { { v in guard let a = v.arrayValue, !a.isEmpty else { return false }; return a.allSatisfy(item) } }
    static func tagged(_ table: [String: (Shape, [String])]) -> Check { { v in
        guard let type = v["type"]?.stringValue, let (shape, required) = table[type] else { return false }
        return fits(shape.merging(["type": str]) { a, _ in a }, required)(v)
    } }

    static let action = tagged([
        "open_product": (["product": ref], ["product"]),
        "open_category": (["category": ref], ["category"]),
        "open_brand": (["brand": ref], ["brand"]),
        "open_screen": (["url": { https($0) || whole(#"[^\s:]+"#)($0) }], ["url"]),
        "open_url": (["url": https, "external": bool], ["url"]),
        "open_cart": ([:], []),
        "open_checkout": ([:], []),
        "open_blog": (["post": ref], ["post"]),
        "open_page": (["page": ref], ["page"]),
        "add_to_cart": (["product": ref, "quantity": int(1...Int.max)], ["product"]),
        "search": (["query": str], []),
    ])

    static let block = tagged([
        "text": (["text": text, "style": oneOf("title", "subtitle", "body", "caption"), "align": oneOf("start", "center", "end"), "action": action], ["text"]),
        "image": (["src": https, "alt": text, "aspect_ratio": positive, "action": action], ["src"]),
        "banner": (["slides": list(fits(["image": https, "alt": text, "title": text, "subtitle": text, "action": action], ["image"])),
                    "aspect_ratio": positive, "autoplay_seconds": positive], ["slides"]),
        "product_grid": ([
            "title": text,
            "source": fits(["categories": categoryIds, "q": str, "brand": uuid,
                            "sort_by": oneOf("popularity_order", "price", "display_order", "created_at"),
                            "order": oneOf("asc", "desc"), "on_sale": bool, "availability": oneOf("in_stock", "out_of_stock")]),
            "limit": int(1...48), "layout": oneOf("grid", "carousel"), "columns": int(1...4), "action": action,
        ], []),
        "category_list": (["title": text, "parent": ref, "ids": categoryIds, "layout": oneOf("grid", "carousel", "list"), "columns": int(1...4)], []),
        "brand_list": (["title": text, "layout": oneOf("grid", "carousel", "list"), "columns": int(1...4)], []),
        "product_detail": (["product": ref], []),
        "cart_button": (["label": text, "placement": oneOf("inline", "floating")], []),
        "cart": ([:], []),
        "reviews": (["limit": int(1...48)], []),
        "questions": (["limit": int(1...48)], []),
        "blog_list": (["limit": int(1...48)], []),
        "blog_post": (["post": ref], []),
        "page": (["page": ref], []),
        "faqs": ([:], []),
        "shipping_payment": ([:], []),
        "links": (["title": text, "items": list(fits(["label": text, "icon": https, "action": action], ["label", "action"]))], ["items"]),
        "testimonials": (["title": text, "items": list(fits(["text": text, "name": text, "rating": int(1...5)], ["text"]))], ["items"]),
    ])
}

func positive(_ v: JSONValue?) -> Double? { (v?.doubleValue ?? v?.intValue.map(Double.init)).flatMap { $0 > 0 ? $0 : nil } }
func clamp(_ v: JSONValue?, _ fallback: Int, _ range: ClosedRange<Int>) -> Int { min(max(v?.intValue ?? fallback, range.lowerBound), range.upperBound) }
func httpsURL(_ v: JSONValue?) -> URL? { v?.stringValue.flatMap { $0.hasPrefix("https://") ? URL(string: $0) : nil } }

/// Vitrin nests image URLs one level down: `main_image.image.medium` and `images[i].image.medium`.
package func mediumURL(_ image: JSONValue?) -> URL? { image?["image"]?["medium"]?.stringValue.flatMap(URL.init(string:)) }
package func productImage(_ p: JSONValue) -> URL? { mediumURL(p["main_image"]) ?? p["images"]?.arrayValue?.lazy.compactMap(mediumURL).first }
package func cartEvent(before: Int, after: Int) -> (event: ScriptsEvent, quantity: Int)? {
    after > before ? (.addToCart, after - before) : after < before ? (.removeFromCart, before - after) : nil
}

package func reviewHeading(_ r: JSONValue) -> String {
    let name = r["is_anonymous"]?.boolValue == true ? "" : r["customer"]?["name"]?.stringValue ?? ""
    let stars = Int((positive(r["rating"]) ?? 0).rounded())
    return "\(String(repeating: "★", count: stars)) \(name)".trimmingCharacters(in: .whitespaces)
}

package func addToCart(_ p: JSONValue) -> Action? { p["id"]?.stringValue.map { .addToCart(product: $0, quantity: 1) } }

/// The products API filters `categories` by id only, while open_category may name a category by slug.
package func categoryId(_ categories: [JSONValue], _ ref: String) -> String? {
    for c in categories {
        if c["id"]?.intValue.map({ String($0) }) == ref || c["slug"]?.stringValue == ref { return c["id"]?.intValue.map { String($0) } }
        if let found = categoryId(c["sub_categories"]?.arrayValue ?? [], ref) { return found }
    }
    return nil
}

package func subCategories(_ categories: [JSONValue], parent: String?) -> [JSONValue] {
    guard let parent else { return categories }
    let match = categories.first { $0["id"]?.intValue.map { String($0) } == parent || $0["id"]?.stringValue == parent || $0["slug"]?.stringValue == parent }
    return match?["sub_categories"]?.arrayValue ?? []
}

package func categoryList(_ categories: [JSONValue], parent: String?, ids: String?) -> [JSONValue] {
    guard let ids, !ids.isEmpty else { return subCategories(categories, parent: parent) }
    let flat = flattenCategories(categories)
    return ids.split(separator: ",").compactMap { id in
        flat.first { $0["id"]?.intValue.map(String.init) == String(id) || $0["id"]?.stringValue == String(id) }
    }
}

package func flattenCategories(_ categories: [JSONValue]) -> [JSONValue] {
    categories.flatMap { [$0] + flattenCategories($0["sub_categories"]?.arrayValue ?? []) }
}
