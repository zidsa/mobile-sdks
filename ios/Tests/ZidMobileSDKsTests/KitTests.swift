import XCTest
import WebKit
@testable import ZidMobileSDKs
@testable import ZidMobileSDKsUI

final class KitTests: XCTestCase {
    private let fixtures: JSONValue = {
        let url = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .appendingPathComponent("../../../spec/kit/fixtures.json")
            .standardizedFileURL
        return try! JSONDecoder().decode(JSONValue.self, from: Data(contentsOf: url))
    }()

    func testThemeReadsGrowthSettingsWithTheirDefaults() throws {
        let theme = fixtures["theme"]
        assertTheme(readTheme(theme?["template_settings"]), theme?["expected"])
        assertTheme(readTheme([:]), theme?["expected_defaults"])
        assertTheme(readTheme(nil), theme?["expected_defaults"])
        let one = readTheme(["settings": ["product_card_columns_mobile": 1]])
        XCTAssertEqual(gridColumns(nil, one), 1)
        XCTAssertEqual(gridColumns(3, one), 3)
    }

    func testSectionTypePrefersMetaThenTheTemplateFileName() throws {
        let sections = try XCTUnwrap(fixtures["sections"]?.arrayValue)
        for section in sections {
            XCTAssertEqual(sectionType(section["component"]), section["type"]?.stringValue, "\(section)")
        }
    }

    func testSectionRendererMissesInheritedNames() {
        let registry = ["products": { "products" }]
        XCTAssertEqual(sectionRenderer(registry, .dictionary(["template": .string("sections/products.jinja")]))?(), "products")
        XCTAssertNil(sectionRenderer(registry, .dictionary(["template": .string("sections/toString.jinja")])))
        XCTAssertNil(sectionRenderer(registry, nil))
    }

    func testBridgeHtmlIncludesOnlyTheSnippetsTheBridgeRuns() throws {
        let scripts = fixtures["scripts"]
        let html = try XCTUnwrap(scriptsBridgeHtml(scripts?["payload"], storeUuid: try XCTUnwrap(scripts?["store_uuid"]?.stringValue)))
        XCTAssertEqual(html, scripts?["html"]?.stringValue)
        for part in scripts?["html_contains"]?.arrayValue ?? [] {
            XCTAssertTrue(html.contains(try XCTUnwrap(part.stringValue)), "missing \(part)")
        }
        for part in scripts?["html_excludes"]?.arrayValue ?? [] {
            XCTAssertFalse(html.contains(try XCTUnwrap(part.stringValue)), "contains \(part)")
        }
    }

    func testBridgeHtmlIsNilWhenNothingWouldRun() throws {
        let scripts = fixtures["scripts"]
        let uuid = try XCTUnwrap(scripts?["store_uuid"]?.stringValue)
        for payload in scripts?["empty_payloads"]?.arrayValue ?? [] {
            XCTAssertNil(scriptsBridgeHtml(payload, storeUuid: uuid), "\(payload)")
        }
        XCTAssertNil(scriptsBridgeHtml(nil, storeUuid: uuid))
    }

    func testEventCallsMatchTheFixturePayloads() throws {
        let events = try XCTUnwrap(fixtures["events"])
        let view = try parse(scriptsEventCall(.productView, product: try XCTUnwrap(events["product"])))
        XCTAssertEqual(view.function, events["product_view"]?["function"]?.stringValue)
        XCTAssertEqual(view.arg, events["product_view"]?["arg"])

        let cart = try parse(scriptsEventCall(.addToCart, product: try XCTUnwrap(events["variant"]), quantity: 2))
        XCTAssertEqual(cart.function, events["add_to_cart_variant_qty_2"]?["function"]?.stringValue)
        XCTAssertEqual(cart.arg, events["add_to_cart_variant_qty_2"]?["arg"])

        let remove = try parse(scriptsEventCall(.removeFromCart, product: try XCTUnwrap(events["variant"]), quantity: 2))
        XCTAssertEqual(remove.function, "removeFromCartEvent")
        XCTAssertEqual(remove.arg, cart.arg)
    }

    func testEventCallEscapesAngleBracketsInProductNames() {
        let call = scriptsEventCall(.addToCart, product: .dictionary(["id": "1", "name": .string("</script><script>x")]))
        XCTAssertFalse(call.contains("</script>"))
        XCTAssertTrue(call.contains("\\u003c"))
    }

    func testKitPageReturnsEveryBuiltInPageWithTheBlocksTheFixturesPin() throws {
        let pages = try XCTUnwrap(fixtures["pages"]?.dictionaryValue)
        for (name, types) in pages {
            let screen = try kitPage(name)
            XCTAssertEqual(screen.blocks.map(blockType), types.arrayValue?.compactMap { $0.stringValue }, name)
            XCTAssertEqual(screen.skipped, [], name)
        }
        XCTAssertThrowsError(try kitPage("nope"))
    }

    func testURLActionsTurnStoreLinksIntoTheActionsTheFixturesPin() throws {
        for example in try XCTUnwrap(fixtures["url_action"]?.arrayValue) {
            XCTAssertEqual(urlAction(example["url"]), example["action"].flatMap { Action.parse($0) }, "\(example["url"] ?? .null)")
        }
    }

    func testHomeScreenMapsTemplateSettingsSectionsToTheBlocksTheFixturesPin() throws {
        for example in try XCTUnwrap(fixtures["home"]?.arrayValue) {
            let body: JSONValue = .dictionary(["version": .int(1), "blocks": example["blocks"] ?? .array([])])
            let expected = try Screen(data: JSONEncoder().encode(body))
            XCTAssertEqual(homeScreen(example["template_settings"]), expected, example["name"]?.stringValue ?? "")
        }
        XCTAssertEqual(homeScreen(nil).blocks, [])
        XCTAssertEqual(homeScreen(.null).blocks, [])
    }

    func testHtmlTextTurnsApiHtmlIntoPlainText() throws {
        for example in try XCTUnwrap(fixtures["html_text"]?.arrayValue) {
            let html = try XCTUnwrap(example["html"]?.stringValue)
            XCTAssertEqual(htmlText(html), example["text"]?.stringValue, html)
        }
    }

    @MainActor
    func testBridgeWithScriptsOffNeverFetches() async {
        let bridge = ScriptsBridge()
        var loads = 0
        await bridge.start(storeHost: "shop.zid.store", scripts: false) { _ in loads += 1; return (nil, "") }
        XCTAssertEqual(loads, 0)
        XCTAssertNil(bridge.html)
        bridge.send(.productView, product: .dictionary(["id": "1"]))
        XCTAssertEqual(bridge.pendingCount, 0)
    }

    @MainActor
    func testEventsSentBeforeTheScriptsArriveAreKept() async throws {
        let scripts = fixtures["scripts"]
        let bridge = ScriptsBridge()
        bridge.send(.productView, product: .dictionary(["id": "1"]))
        await bridge.start(storeHost: "shop.zid.store", scripts: true) { _ in (scripts?["payload"], scripts?["store_uuid"]?.stringValue ?? "") }
        XCTAssertEqual(bridge.html, scripts?["html"]?.stringValue)
        XCTAssertEqual(bridge.pendingCount, 1)
        XCTAssertTrue(bridge.mounted)
    }

    @MainActor
    func testTheWebViewMountsOnAnEventAndIsReleasedWhenIdle() async throws {
        let scripts = fixtures["scripts"]
        let bridge = ScriptsBridge()
        bridge.idleNanoseconds = 50_000_000
        await bridge.start(storeHost: "shop.zid.store", scripts: true) { _ in (scripts?["payload"], scripts?["store_uuid"]?.stringValue ?? "") }
        XCTAssertFalse(bridge.mounted)
        bridge.send(.addToCart, product: .dictionary(["id": "1"]))
        XCTAssertTrue(bridge.mounted)
        try await Task.sleep(nanoseconds: 500_000_000)
        XCTAssertFalse(bridge.mounted)
        XCTAssertEqual(bridge.pendingCount, 1)
    }

    @MainActor
    func testEventsDropWhenTheStoreHasNoScripts() async {
        let bridge = ScriptsBridge()
        bridge.send(.productView, product: .dictionary(["id": "1"]))
        await bridge.start(storeHost: "shop.zid.store", scripts: true) { _ in (.dictionary([:]), "") }
        XCTAssertNil(bridge.html)
        XCTAssertEqual(bridge.pendingCount, 0)
    }

    @MainActor
    func testAReleasedWebViewFinishingLateKeepsTheQueue() async throws {
        let scripts = fixtures["scripts"]
        let bridge = ScriptsBridge()
        bridge.idleNanoseconds = 50_000_000
        await bridge.start(storeHost: "shop.zid.store", scripts: true) { _ in (scripts?["payload"], scripts?["store_uuid"]?.stringValue ?? "") }
        bridge.send(.productView, product: .dictionary(["id": "1"]))
        try await Task.sleep(nanoseconds: 500_000_000)
        XCTAssertFalse(bridge.mounted)
        bridge.send(.addToCart, product: .dictionary(["id": "1"]), quantity: 2)
        XCTAssertEqual(bridge.pendingCount, 2)
        let current = bridge.makeWebView(html: "current", baseURL: try storeOrigin("shop.zid.store"))
        bridge.webView(WKWebView(), didFinish: nil)
        XCTAssertEqual(bridge.pendingCount, 2, "a stale WKWebView flushed and cleared the queue for the current one")
        XCTAssertNotNil(current)
    }

    private func assertTheme(_ theme: KitTheme, _ expected: JSONValue?, file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertEqual(theme.colors, expected?["colors"]?.dictionaryValue?.compactMapValues { $0.stringValue }, file: file, line: line)
        XCTAssertEqual(theme.fontFamily, expected?["fontFamily"]?.stringValue, file: file, line: line)
        XCTAssertEqual(theme.radius, number(expected?["radius"]), file: file, line: line)
        XCTAssertEqual(theme.cardColumns, expected?["cardColumns"]?.intValue, file: file, line: line)
        XCTAssertEqual(theme.cardImageAspectRatio, expected?["cardImageAspectRatio"]?.stringValue, file: file, line: line)
        XCTAssertEqual(theme.gifting.cartPage, expected?["gifting"]?["cartPage"]?.boolValue, file: file, line: line)
        XCTAssertEqual(theme.gifting.productPage, expected?["gifting"]?["productPage"]?.boolValue, file: file, line: line)
        XCTAssertEqual(theme.gifting.addToCartPopup, expected?["gifting"]?["addToCartPopup"]?.boolValue, file: file, line: line)
    }

    private func blockType(_ block: Block) -> String {
        switch block {
        case .text: return "text"
        case .image: return "image"
        case .banner: return "banner"
        case .productGrid: return "product_grid"
        case .categoryList: return "category_list"
        case .brandList: return "brand_list"
        case .productDetail: return "product_detail"
        case .cartButton: return "cart_button"
        case .cart: return "cart"
        case .feedback(let kind, _): return kind
        case .blogList: return "blog_list"
        case .blogPost: return "blog_post"
        case .page: return "page"
        case .faqs: return "faqs"
        case .shippingPayment: return "shipping_payment"
        case .links: return "links"
        case .testimonials: return "testimonials"
        }
    }

    private func number(_ value: JSONValue?) -> Double? {
        switch value {
        case .int(let number)?: return Double(number)
        case .double(let number)?: return number
        default: return nil
        }
    }

    private func parse(_ call: String) throws -> (function: String, arg: JSONValue) {
        let regex = try NSRegularExpression(pattern: #"^window\.(\w+) && window\.\1\((.*)\);$"#, options: [.dotMatchesLineSeparators])
        let match = try XCTUnwrap(regex.firstMatch(in: call, range: NSRange(call.startIndex..., in: call)), call)
        let function = try XCTUnwrap(Range(match.range(at: 1), in: call))
        let argument = try XCTUnwrap(Range(match.range(at: 2), in: call))
        return (String(call[function]), try JSONDecoder().decode(JSONValue.self, from: Data(call[argument].utf8)))
    }
}
