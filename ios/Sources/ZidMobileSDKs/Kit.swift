import Foundation

/// Growth theme settings (`GET /template-settings`), defaulted the way Vitrin's `layout.schema.json` does.
public struct KitTheme: Equatable, Sendable {
    public struct Gifting: Equatable, Sendable {
        public var cartPage: Bool
        public var productPage: Bool
        public var addToCartPopup: Bool
    }

    public var colors: [String: String]
    public var fontFamily: String
    public var radius: Double
    public var cardColumns: Int
    public var cardImageAspectRatio: String
    public var gifting: Gifting
}

private let themeColorDefaults = [
    "primary": "#0B0A09", "primaryForeground": "#FFFFFF", "secondary": "#F6F5F4", "accent": "#A89C90",
    "background": "#FFFFFF", "foreground": "#0B0A09", "muted": "#545352", "border": "#B5B5B5",
    "input": "#545352", "ring": "#0B0A09",
]

public func readTheme(_ templateSettings: JSONValue?) -> KitTheme {
    let settings = templateSettings?["settings"]?.dictionaryValue ?? [:]
    var colors = themeColorDefaults
    for key in colors.keys {
        if case .string(let hex)? = settings["theme_" + snake(key)], isHexColor(hex) {
            colors[key] = hex
        }
    }
    let font = settings["font_family"]?.stringValue
    let radius = jsNumber(settings["theme_radius"]).flatMap { $0.isFinite && $0 >= 0 ? $0 : nil } ?? 4
    let columns = jsNumber(settings["product_card_columns_mobile"])
    let ratio = settings["product_card_image_aspect_ratio"]?.stringValue
    return KitTheme(
        colors: colors,
        fontFamily: font.flatMap { $0.isEmpty ? nil : $0.replacingOccurrences(of: "+", with: " ") } ?? "IBM Plex Sans Arabic",
        radius: radius,
        cardColumns: columns == 1 ? 1 : 2,
        cardImageAspectRatio: ratio.flatMap { ["portrait", "square", "adapt"].contains($0) ? $0 : nil } ?? "adapt",
        gifting: KitTheme.Gifting(
            cartPage: flag(settings["gifting_cart_page"], true),
            productPage: flag(settings["gifting_product_page"], true),
            addToCartPopup: flag(settings["gifting_add_to_cart_popup"], true)
        )
    )
}

/// A template-settings component's section type: `meta.type`, else the Growth section file name.
public func sectionType(_ component: JSONValue?) -> String? {
    guard let component = component?.dictionaryValue else { return nil }
    if let type = component["meta"]?["type"]?.stringValue, !type.isEmpty { return type }
    guard let template = component["template"]?.stringValue else { return nil }
    let file = template.components(separatedBy: "/").last ?? ""
    let name = file.hasSuffix(".jinja") ? String(file.dropLast(".jinja".count)) : file
    return name.isEmpty ? nil : name
}

public func sectionRenderer<R>(_ registry: [String: R], _ component: JSONValue?) -> R? {
    guard let type = sectionType(component) else { return nil }
    return registry[type]
}

/// The events native pages forward. Checkout and purchase are left out: the checkout page runs its own.
public enum ScriptsEvent: String, CaseIterable, Sendable {
    case productView = "product_view"
    case addToCart = "add_to_cart"
    case removeFromCart = "remove_from_cart"

    var key: String {
        switch self {
        case .productView: return "product_details_event"
        case .addToCart: return "add_to_cart_event"
        case .removeFromCart: return "remove_from_cart_event"
        }
    }

    var function: String {
        switch self {
        case .productView: return "productDetailsEvent"
        case .addToCart: return "addToCartEvent"
        case .removeFromCart: return "removeFromCartEvent"
        }
    }

    var parameter: String { self == .productView ? "productViewd" : "productCart" }
}

/// The bridge page built from a `GET /scripts` response, the way Vitrin's `head_scripts.jinja` renders it.
/// Nil when the store has nothing the bridge would run, so no WebView is ever created.
public func scriptsBridgeHtml(_ payload: JSONValue?, storeUuid: String) -> String? {
    let payload = payload?.dictionaryValue ?? [:]
    let bundle = payload["app_scripts_bundle"]?["scripts"]?.dictionaryValue ?? [:]
    let params = payload["app_scripts_bundle"]?["params"]?.dictionaryValue ?? [:]
    let external = (payload["external_scripts"]?.arrayValue ?? []).compactMap { script -> String? in
        guard let script = script.dictionaryValue, let url = script["url"]?.stringValue, !url.isEmpty else { return nil }
        let version = scriptVersion(script["version"])
        return "<script async src=\"\(attr("\(url)?v=\(version)&store=\(storeUuid)&vitrin=true"))\"></script>"
    }
    let head = strings(bundle["global_head_script"]) + strings(bundle["head"])
    let handlers = ScriptsEvent.allCases.compactMap { event -> String? in
        let snippets = strings(bundle[event.key])
        guard !snippets.isEmpty else { return nil }
        return "window.\(event.function) = function \(event.function)(\(event.parameter)) {\n\(snippets.joined(separator: "\n"))\n};"
    }
    guard !external.isEmpty || !head.isEmpty || !handlers.isEmpty else { return nil }
    let events = handlers.isEmpty ? "" : "<script>\n\(handlers.joined(separator: "\n"))\n</script>"
    // The globals Vitrin's head_scripts.jinja sets before the snippets run. shortcut: no customer and no ScCid reach the bridge, so snippets see a guest with no click id; pass them in when the app has a login.
    let pixels = pixelGlobals.compactMap { param, global -> String? in
        guard let id = params[param]?.stringValue, !id.isEmpty else { return nil }
        return "window.\(global) = \(quote(id));"
    }
    let preamble = "<script>window.vitrin = true;window.customerLazyLoadingStores = true;window.ScCid = null;window.store_uuid = \(quote(storeUuid));window.customerAsync = Promise.resolve(null);\(pixels.joined())</script>"
    return "<!doctype html><html><head><meta charset=\"utf-8\">\(preamble)\(external.joined())\(head.joined(separator: "\n"))\(events)</head><body></body></html>"
}

/// The JavaScript that sends one native event to the matching store snippet, with Vitrin's payload shape.
public func scriptsEventCall(_ event: ScriptsEvent, product: JSONValue, quantity: Int = 1) -> String {
    let view = event == .productView
    let id = view
        ? truthy(product["parent_id"]) ?? truthy(product["id"])
        : truthy(product["parent_id"]) ?? truthy(product["product_id"]) ?? truthy(product["id"])
    let name = product["name"]?.stringValue.map { JSONValue.string(String($0.prefix(50))) }
    let price = view ? nonNull(product["sale_price"]) ?? nonNull(product["price"]) : nonNull(product["price"])
    var fields: [(String, JSONValue)] = [
        ("id", dashed(id).map(JSONValue.string) ?? .null),
        ("name", name ?? .null),
        ("price", price ?? .null),
        ("sku", nonNull(product["sku"]) ?? .null),
        ("category", firstCategory(product)),
        ("position", nonNull(product["display_order"]) ?? .null),
    ]
    if !view { fields.append(("quantity", .int(quantity))) }
    let body = fields.map { "\"\($0.0)\":\(json($0.1))" }.joined(separator: ",")
    // `<` escaped so a product name can never close the script it is injected into.
    return "window.\(event.function) && window.\(event.function)({\(body)});".replacingOccurrences(of: "<", with: "\\u003c")
}

/// A built-in page (`spec/kit/pages`) as a parsed screen.
public func kitPage(_ name: String) throws -> Screen {
    guard let json = kitPagesJSON[name] else { throw ScreenError.invalid("screen: unknown kit page \(name)") }
    return try Screen(data: Data(json.utf8))
}

/// API HTML as plain text: block tags become line breaks, other tags are dropped, the common entities decoded.
public func htmlText(_ html: String) -> String {
    let blockTags = #"</?(?:p|div|li|ul|ol|h[1-6]|tr|table|blockquote)\b[^>]*>|<br\b[^>]*>"#
    var text = html.replacingOccurrences(of: #"\s+"#, with: " ", options: .regularExpression)
    text = text.replacingOccurrences(of: blockTags, with: "\n", options: [.regularExpression, .caseInsensitive])
    text = text.replacingOccurrences(of: #"<[^>]*>"#, with: "", options: .regularExpression)
    for (entity, replacement) in [("&nbsp;", " "), ("&lt;", "<"), ("&gt;", ">"), ("&quot;", "\""), ("&#39;", "'"), ("&amp;", "&")] {
        text = text.replacingOccurrences(of: entity, with: replacement)
    }
    return text.split(separator: "\n")
        .map { $0.replacingOccurrences(of: #"\s+"#, with: " ", options: .regularExpression).trimmingCharacters(in: .whitespaces) }
        .filter { !$0.isEmpty }
        .joined(separator: "\n")
}

/// A storefront link from template settings as a screen action: store paths open native pages, https opens a WebView.
public func urlAction(_ url: JSONValue?) -> Action? {
    guard let raw = url?.stringValue else { return nil }
    let link = raw.trimmingCharacters(in: .whitespacesAndNewlines)
    if isHttps(link) { return .openUrl(link, external: false) }
    guard link.hasPrefix("/") else { return nil }
    let path = link.prefix { $0 != "?" && $0 != "#" }
    let parts = path.split(separator: "/", omittingEmptySubsequences: true).map(String.init)
    if parts == ["cart"] { return .openCart }
    if parts == ["products"] { return .openScreen("products") }
    guard parts.count > 1 else { return nil }
    switch parts[0] {
    case "products": return .openProduct(parts[1])
    case "categories": return .openCategory(parts[1])
    case "brands": return .openBrand(parts[1])
    case "blogs": return .openBlog(parts[1])
    case "pages": return .openPage(parts[1])
    default: return nil
    }
}

/// The home page from `GET /template-settings?template=home`: each shown section becomes blocks, unknown or empty ones are skipped.
public func homeScreen(_ templateSettings: JSONValue?) -> Screen {
    var blocks: [Block] = []
    for component in templateSettings?["components"]?.arrayValue ?? [] {
        guard let c = component.dictionaryValue, flag(c["display"], true), let type = sectionType(component) else { continue }
        blocks += homeSection(type, c["settings"]?.dictionaryValue ?? [:])
    }
    return Screen(blocks: blocks)
}

private func homeSection(_ type: String, _ s: [String: JSONValue]) -> [Block] {
    switch type {
    case "hero", "countdown", "call-to-action":
        return slideBlocks([s])
    case "carousel":
        return slideBlocks(objectList(s["slides"]), autoplay: autoplaySeconds(s))
    case "slider":
        return s["slides"]?.arrayValue != nil ? slideBlocks(objectList(s["slides"]), autoplay: autoplaySeconds(s)) : slideBlocks([s])
    case "gallery":
        let items = objectList(s["gallery"]).compactMap { item -> BannerSlide? in
            guard let image = imageURL([item["src_mobile"], item["src"]]) else { return nil }
            return BannerSlide(image: image, alt: localized(kitStr(item["alt"])), title: localized(kitStr(item["image_title"])), subtitle: nil, action: urlAction(item["primary_button_url"]))
        }
        return items.isEmpty ? [] : titleBlocks(s["title"]) + [.banner(slides: items, aspectRatio: nil, autoplaySeconds: nil)]
    case "partners":
        let items = objectList(s["store_partners"]).compactMap { item -> BannerSlide? in
            guard let image = imageURL([item["image_mobile"], item["image"]]) else { return nil }
            return BannerSlide(image: image, alt: localized(kitStr(item["name"])), title: nil, subtitle: nil, action: urlAction(item["url"]))
        }
        return items.isEmpty ? [] : titleBlocks(s["title"]) + [.banner(slides: items, aspectRatio: nil, autoplaySeconds: nil)]
    case "benefits", "feature":
        return objectList(s["store_features"]).flatMap { item -> [Block] in
            var blocks: [Block] = []
            if let image = imageURL([item["image_mobile"], item["image"]]) {
                blocks.append(.image(src: image, alt: localized(kitStr(item["title"])), aspectRatio: nil, action: nil))
            }
            if let title = localized(kitStr(item["title"])) { blocks.append(.text(title, style: "subtitle", align: "start", action: nil)) }
            if let description = localized(kitStr(item["description"])) { blocks.append(.text(description, style: "body", align: "start", action: nil)) }
            return blocks
        }
    case "products":
        return productGrid(s)
    case "categories":
        let ids = objectList(s["categories"]).compactMap(categoryRef)
        return ids.isEmpty ? [] : [.categoryList(title: localized(kitStr(s["title"])), parent: nil, ids: ids.joined(separator: ","), layout: "grid", columns: 3)]
    case "testimonials":
        let items = objectList(s["testimonials"]).compactMap { item -> Testimonial? in
            guard let quote = localized(kitStr(item["text"])) else { return nil }
            let rating = item["rating"]?.intValue.flatMap { (1...5).contains($0) ? $0 : nil }
            return Testimonial(text: quote, name: localized(kitStr(item["name"])), rating: rating)
        }
        return items.isEmpty ? [] : [.testimonials(title: localized(kitStr(s["title"])), items: items)]
    case "video":
        guard let video = httpsText([s["video"]]) else { return [] }
        let action = Action.openUrl(video, external: false)
        if let poster = imageURL([s["poster_image"]]) {
            return titleBlocks(s["title"]) + [.image(src: poster, alt: localized(kitStr(s["title"])), aspectRatio: nil, action: action)]
        }
        guard let title = localized(kitStr(s["title"])) else { return [] }
        return [.text(title, style: "title", align: "start", action: action)]
    default:
        return []
    }
}

private func slideBlocks(_ items: [[String: JSONValue]], autoplay: Double? = nil) -> [Block] {
    var banner: [BannerSlide] = []
    var plain: [Block] = []
    for item in items {
        if let image = imageURL([item["background_image_mobile"], item["background_image"]]) {
            banner.append(BannerSlide(image: image, alt: nil, title: localized(kitStr(item["heading"] ?? item["title"])),
                                     subtitle: localized(kitStr(item["description"])), action: urlAction(item["button_url"])))
        } else {
            plain += titleBlocks(item["heading"] ?? item["title"])
            if let description = localized(kitStr(item["description"])) { plain.append(.text(description, style: "body", align: "start", action: nil)) }
            if let action = urlAction(item["button_url"]), let label = localized(kitStr(item["button_text"])) {
                plain.append(.links(title: nil, items: [LinkItem(label: label, action: action)]))
            }
        }
    }
    if !banner.isEmpty { plain.insert(.banner(slides: banner, aspectRatio: nil, autoplaySeconds: autoplay), at: 0) }
    return plain
}

private func productGrid(_ s: [String: JSONValue]) -> [Block] {
    let products = s["products"]?.dictionaryValue ?? [:]
    let url = kitStr(products["url"]) ?? ""
    let parts = url.split(separator: "?", maxSplits: 1, omittingEmptySubsequences: false)
    let path = String(parts.first ?? "")
    let query = parts.count > 1 ? String(parts[1]) : ""
    let category = productCategory(path)
    if category == nil && path != "/products" { return [] }
    let sort = URLComponents(string: "?" + query)?.queryItems?.first { $0.name == "sort_by" }?.value ?? ""
    let descending = sort.hasPrefix("-")
    let sortBy = descending ? String(sort.dropFirst()) : sort
    let size = jsNumber(products["page_size"])
    let limit = size.flatMap { $0 > 0 && $0.rounded() == $0 ? Int(min($0, 48)) : nil } ?? 12
    var source: [String: String] = [:]
    if let category { source["categories"] = category }
    if sorts.contains(sortBy) {
        source["sort_by"] = sortBy
        source["order"] = descending ? "desc" : "asc"
    }
    let more = flag(s["display_more"], false) ? urlAction(.string(url)) : nil
    let layout = s["layout"]?.stringValue == "carousel" ? "carousel" : "grid"
    return [.productGrid(title: localized(kitStr(s["title"])), source: source, limit: limit, layout: layout,
                         columns: s["layout"]?.stringValue == "list" ? 1 : nil, action: more)]
}

private func productCategory(_ path: String) -> String? {
    let prefix = "/categories/"
    guard path.hasPrefix(prefix) else { return nil }
    let rest = path.dropFirst(prefix.count)
    let digits = rest.prefix { $0.isASCII && $0.isNumber }
    let tail = rest.dropFirst(digits.count)
    guard !digits.isEmpty, tail.isEmpty || tail.hasPrefix("/") else { return nil }
    return String(digits)
}

private func categoryRef(_ item: [String: JSONValue]) -> String? {
    let ref = item["category"]?.dictionaryValue == nil ? item["category"] : item["category"]?["id"]
    switch ref {
    case .int(let id)?: return String(id)
    case .string(let id)?: return id.range(of: #"\A[0-9]+\z"#, options: .regularExpression) != nil ? id : nil
    default: return nil
    }
}

private func titleBlocks(_ text: JSONValue?) -> [Block] {
    guard let title = localized(kitStr(text)) else { return [] }
    return [.text(title, style: "title", align: "start", action: nil)]
}

private func autoplaySeconds(_ s: [String: JSONValue]) -> Double? {
    guard flag(s["autoplay_enabled"], false), let delay = jsNumber(s["autoplay_delay"]), delay > 0 else { return nil }
    return delay / 1000
}

private func objectList(_ value: JSONValue?) -> [[String: JSONValue]] { (value?.arrayValue ?? []).compactMap(\.dictionaryValue) }

private func kitStr(_ value: JSONValue?) -> String? {
    guard let text = value?.stringValue else { return nil }
    let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
    return trimmed.isEmpty ? nil : trimmed
}

private func isHttps(_ text: String) -> Bool {
    text.range(of: #"\Ahttps://\S+\z"#, options: .regularExpression) != nil
}

private func httpsText(_ values: [JSONValue?]) -> String? {
    for value in values { if let text = kitStr(value), isHttps(text) { return text } }
    return nil
}

private func imageURL(_ values: [JSONValue?]) -> URL? { httpsText(values).flatMap { URL(string: $0) } }

private func localized(_ text: String?) -> LocalizedText? { text.map { LocalizedText(values: ["en": $0]) } }

private let sorts = ["popularity_order", "price", "display_order", "created_at"]

func firstCategory(_ product: JSONValue) -> JSONValue {
    let first = product["categories"]?.arrayValue?.first
    let category = first?.dictionaryValue != nil ? first : (product["category"]?.dictionaryValue != nil ? product["category"] : nil)
    guard let category else { return .null }
    return truthy(category["name"]) ?? truthy(category["title"]) ?? .null
}

func dashed(_ id: JSONValue?) -> String? {
    guard let id, id != .null else { return nil }
    let string: String
    switch id {
    case .string(let value): string = value
    case .int(let value): string = String(value)
    case .double(let value): string = numberText(value)
    case .bool(let value): string = value ? "true" : "false"
    default: return nil
    }
    guard !string.isEmpty else { return nil }
    guard string.count == 32 else { return string }
    return "\(string.prefix(8))-\(string.dropFirst(8).prefix(4))-\(string.dropFirst(12).prefix(4))-\(string.dropFirst(16).prefix(4))-\(string.dropFirst(20))"
}

private func snake(_ camel: String) -> String {
    camel.reduce(into: "") { $0 += $1.isUppercase ? "_" + $1.lowercased() : String($1) }
}

private func isHexColor(_ value: String) -> Bool {
    guard value.hasPrefix("#"), (3...8).contains(value.count) else { return false }
    return value.dropFirst().allSatisfy(\.isHexDigit)
}

private func jsNumber(_ value: JSONValue?) -> Double? {
    switch value {
    case .int(let number)?: return Double(number)
    case .double(let number)?: return number
    case .bool(let value)?: return value ? 1 : 0
    case .string(let text)?:
        let trimmed = text.trimmingCharacters(in: .whitespaces)
        return trimmed.isEmpty ? 0 : Double(trimmed)
    default: return nil
    }
}

/// Growth sends flags as strings, numbers or booleans.
private func flag(_ value: JSONValue?, _ fallback: Bool) -> Bool {
    switch value {
    case .bool(let value)?: return value
    case .int(1)?, .string("1")?, .string("true")?: return true
    case .int(0)?, .string("0")?, .string("false")?: return false
    case .double(let value)? where value == 1: return true
    case .double(let value)? where value == 0: return false
    default: return fallback
    }
}

private func truthy(_ value: JSONValue?) -> JSONValue? {
    switch value {
    case nil, .null?: return nil
    case .string(let value)?: return value.isEmpty ? nil : .string(value)
    case .bool(let value)?: return value ? .bool(value) : nil
    case .int(let value)?: return value == 0 ? nil : .int(value)
    case .double(let value)?: return value == 0 ? nil : .double(value)
    default: return value
    }
}

private func nonNull(_ value: JSONValue?) -> JSONValue? { value == .null ? nil : value }

private func strings(_ value: JSONValue?) -> [String] {
    (value?.arrayValue ?? []).compactMap { $0.stringValue.flatMap { $0.isEmpty ? nil : $0 } }
}

private func attr(_ value: String) -> String {
    value.replacingOccurrences(of: "&", with: "&amp;")
        .replacingOccurrences(of: "\"", with: "&quot;")
        .replacingOccurrences(of: "<", with: "&lt;")
}

private func json(_ value: JSONValue) -> String {
    switch value {
    case .string(let value): return quote(value)
    case .int(let value): return String(value)
    case .double(let value): return numberText(value)
    case .bool(let value): return value ? "true" : "false"
    case .array(let values): return "[" + values.map(json).joined(separator: ",") + "]"
    case .dictionary(let object): return "{" + object.map { "\(quote($0.key)):\(json($0.value))" }.joined(separator: ",") + "}"
    case .null: return "null"
    }
}

private let pixelGlobals = [("snapchat_pixel", "SNAP_PIXEL_ID"), ("facebook_pixel", "FB_PIXEL_ID"), ("tiktok_pixel", "TIKTOK_PIXEL_ID"), ("openai_pixel", "OPENAI_PIXEL_ID")]

/// Vitrin prints the version with Python's str(): the API sends the decimal column as 2.0, and the web URL says `?v=2.0`.
private func scriptVersion(_ value: JSONValue?) -> String {
    switch value {
    case .string(let value): return value
    case .int(let value): return "\(value).0"
    case .double(let value) where value.isFinite: return value == value.rounded() && abs(value) < 9e15 ? "\(Int64(value)).0" : String(value)
    default: return ""
    }
}

private func numberText(_ value: Double) -> String {
    guard value.isFinite else { return "null" }
    return value == value.rounded() && abs(value) < 9e15 ? String(Int64(value)) : String(value)
}

/// `JSON.stringify` for a string.
private func quote(_ value: String) -> String {
    var out = "\""
    for scalar in value.unicodeScalars {
        switch scalar {
        case "\"": out += "\\\""
        case "\\": out += "\\\\"
        case "\n": out += "\\n"
        case "\r": out += "\\r"
        case "\t": out += "\\t"
        case "\u{08}": out += "\\b"
        case "\u{0C}": out += "\\f"
        default:
            if scalar.value < 0x20 { out += String(format: "\\u%04x", scalar.value) } else { out.unicodeScalars.append(scalar) }
        }
    }
    return out + "\""
}
