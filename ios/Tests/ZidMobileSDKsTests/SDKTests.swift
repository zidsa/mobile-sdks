import XCTest
import SwiftUI
@testable import ZidMobileSDKs
@testable import ZidMobileSDKsUI

final class StoreURLsTests: XCTestCase {
    let host = "shop.zid.store"

    func testLoginAndCheckoutOpenOnTheStore() throws {
        XCTAssertEqual(try loginURL("https://shop.zid.store/x").absoluteString, "https://shop.zid.store/auth/login?redirect_to=%2F")
        XCTAssertEqual(try checkoutURL(host).absoluteString, "https://shop.zid.store/checkout")
    }

    func testOrderCodeComesFromEitherThankYouPath() {
        XCTAssertEqual(orderCode(from: URL(string: "https://shop.zid.store/order-completed/ABC123/invoice")!, storeHost: host), "ABC123")
        XCTAssertEqual(orderCode(from: URL(string: "https://shop.zid.store/ar/orders/ABC123/completed?x=1")!, storeHost: host), "ABC123")
        XCTAssertEqual(orderCode(from: URL(string: "https://SHOP.zid.store/en-sa/orders/ABC123/completed/")!, storeHost: host), "ABC123")
    }

    func testOrderCodeIgnoresOtherPagesAndOtherHosts() {
        XCTAssertNil(orderCode(from: URL(string: "https://shop.zid.store/orders/ABC123/invoice")!, storeHost: host))
        XCTAssertNil(orderCode(from: URL(string: "https://shop.zid.store/checkout")!, storeHost: host))
        XCTAssertNil(orderCode(from: URL(string: "https://evil.example/orders/ABC123/completed")!, storeHost: host))
        XCTAssertNil(orderCode(from: URL(string: "http://shop.zid.store/orders/ABC123/completed")!, storeHost: host))
    }

    func testLoginIsDoneOnlyBackOnAStorePage() {
        XCTAssertFalse(isLoginDone(URL(string: "https://shop.zid.store/auth/login?redirect_to=%2F")!, storeHost: host))
        XCTAssertFalse(isLoginDone(URL(string: "https://shop.zid.store/ar/sso/callback")!, storeHost: host))
        XCTAssertFalse(isLoginDone(URL(string: "https://sso.zid.store/auth/login")!, storeHost: host))
        XCTAssertTrue(isLoginDone(URL(string: "https://shop.zid.store/")!, storeHost: host))
        XCTAssertTrue(isLoginDone(URL(string: "https://shop.zid.store/ar")!, storeHost: host))
        XCTAssertTrue(isLoginDone(URL(string: "https://shop.zid.store/authors")!, storeHost: host))
    }

    func testVitrinDatesWithoutAnOffsetDecodeAsUTC() throws {
        let decoder = try storefrontConfiguration(host).codableHelper.jsonDecoder
        let date = try decoder.decode([Date].self, from: Data(#"["2026-11-25T12:38:59", "2026-11-25T12:38:59.123456"]"#.utf8))
        XCTAssertEqual(date.map(\.timeIntervalSince1970), [1795610339, 1795610339])
    }

    func testAHostThatIsNotAURLThrowsInsteadOfCrashing() {
        for bad in ["shop zid store", "x:abc"] {
            XCTAssertThrowsError(try checkoutURL(bad)) { XCTAssertEqual($0 as? StorefrontError, .invalidHost) }
            XCTAssertThrowsError(try loginURL(bad))
            XCTAssertThrowsError(try storefrontConfiguration(bad))
        }
    }

    @MainActor func testCheckoutHandsTheOrderCodeOverOnce() {
        var codes: [String] = []
        let coordinator = WebViewCoordinator(storeHost: host, flow: .checkout { codes.append($0) })
        XCTAssertNil(coordinator.handOff(URL(string: "https://shop.zid.store/checkout")!))
        coordinator.handOff(URL(string: "https://shop.zid.store/orders/ABC123/completed")!)?()
        XCTAssertNil(coordinator.handOff(URL(string: "https://shop.zid.store/orders/ABC123/completed")!))
        XCTAssertEqual(codes, ["ABC123"])
    }

    @MainActor func testLoginHandsOverOnlyBackOnTheStore() {
        var done = 0
        let coordinator = WebViewCoordinator(storeHost: host, flow: .login { done += 1 })
        XCTAssertNil(coordinator.handOff(URL(string: "https://shop.zid.store/auth/login")!))
        XCTAssertNil(coordinator.handOff(URL(string: "https://evil.example/")!))
        coordinator.handOff(URL(string: "https://shop.zid.store/")!)?()
        XCTAssertNil(coordinator.handOff(URL(string: "https://shop.zid.store/")!))
        XCTAssertEqual(done, 1)
    }

    @MainActor func testSessionCookiesMatchTheStoreOnly() {
        func cookie(_ domain: String) -> HTTPCookie { HTTPCookie(properties: [.domain: domain, .path: "/", .name: "session", .value: "v"])! }
        XCTAssertTrue(StoreSession.matches(cookie("shop.zid.store"), host))
        XCTAssertTrue(StoreSession.matches(cookie(".zid.store"), host))
        XCTAssertFalse(StoreSession.matches(cookie("other.zid.store"), host))
        XCTAssertFalse(StoreSession.matches(cookie("notzid.store"), host))
        XCTAssertEqual(StoreSession.storeCookies([cookie("other.zid.store"), cookie(host)], host).map(\.domain), [host])
    }
}

final class ScreenTests: XCTestCase {
    let examples = URL(fileURLWithPath: #filePath).deletingLastPathComponent().appendingPathComponent("../../../spec/screens/examples").standardized

    func screen(_ json: String) throws -> Screen { try Screen(data: Data(json.utf8)) }

    func testEveryContractExampleParsesWithNoBlockSkipped() throws {
        let files = try FileManager.default.contentsOfDirectory(at: examples, includingPropertiesForKeys: nil).filter { $0.pathExtension == "json" }
        XCTAssertEqual(files.count, 4)
        for file in files {
            let s = try Screen(data: Data(contentsOf: file))
            XCTAssertEqual(s.skipped, [], file.lastPathComponent)
            XCTAssertEqual(s.blocks.count, (try JSONSerialization.jsonObject(with: Data(contentsOf: file)) as! [String: Any])["blocks"].map { ($0 as! [Any]).count }, file.lastPathComponent)
        }
        let home = try Screen(data: Data(contentsOf: examples.appendingPathComponent("home.json")))
        XCTAssertEqual(home.title?.resolve("ar"), "الرئيسية")
        XCTAssertEqual(home.title?.resolve("fr"), "Home")
        XCTAssertEqual(home.blocks[2], .productGrid(title: LocalizedText(values: ["en": "New arrivals", "ar": "وصل حديثا"]), source: ["sort_by": "created_at", "order": "desc", "availability": "in_stock"], limit: 8, layout: "carousel", columns: nil, action: .openScreen("new-arrivals.json")))
        guard case .productGrid(_, let onSale, 12, _, _, _) = home.blocks[4] else { return XCTFail("limit defaults to 12") }
        XCTAssertEqual(onSale, ["on_sale": "true"])
        guard case .cartButton(_, "floating") = home.blocks[6] else { return XCTFail("cart_button") }
    }

    func testTheExampleAppBundlesTheContractScreensUnchanged() throws {
        let bundled = examples.appendingPathComponent("../../../examples/swiftui/Sources/ZidStorefrontExample/screens").standardized
        for name in ["home", "product", "category", "new-arrivals"] {
            XCTAssertEqual(try Data(contentsOf: bundled.appendingPathComponent("\(name).json")), try Data(contentsOf: examples.appendingPathComponent("\(name).json")), name)
        }
    }

    func testEachBlockReadsItsContractFields() throws {
        let s = try screen(#"""
        {"version": 1, "title": "Plain", "blocks": [
          {"type": "text", "text": {"en": "Hi", "ar": "أهلا"}, "style": "title", "action": {"type": "open_category", "category": "30807"}},
          {"type": "image", "src": "https://x.test/a.png", "aspect_ratio": 2, "action": {"type": "open_product", "product": "shirt"}},
          {"type": "banner", "slides": [{"image": "https://x.test/b.png", "action": {"type": "open_screen", "url": "sale.json"}}], "autoplay_seconds": 4},
          {"type": "category_list", "parent": "30807", "columns": 4},
          {"type": "product_detail", "product": "shirt"}, {"type": "cart_button"},
          {"type": "links", "items": [{"label": "Cart", "action": {"type": "open_cart"}}, {"label": "Add", "action": {"type": "add_to_cart", "product": "p1", "quantity": 2}}]}
        ]}
        """#)
        XCTAssertEqual(s.title?.resolve("ar"), "Plain")
        XCTAssertEqual(s.blocks[0], .text(LocalizedText(values: ["en": "Hi", "ar": "أهلا"]), style: "title", align: "start", action: .openCategory("30807")))
        XCTAssertEqual(s.blocks[1], .image(src: URL(string: "https://x.test/a.png")!, alt: nil, aspectRatio: 2, action: .openProduct("shirt")))
        XCTAssertEqual(s.blocks[2], .banner(slides: [BannerSlide(image: URL(string: "https://x.test/b.png")!, alt: nil, title: nil, subtitle: nil, action: .openScreen("sale.json"))], aspectRatio: nil, autoplaySeconds: 4))
        XCTAssertEqual(s.blocks[3], .categoryList(title: nil, parent: "30807", ids: nil, layout: "grid", columns: 4))
        XCTAssertEqual(s.blocks[4], .productDetail(product: "shirt"))
        XCTAssertEqual(s.blocks[5], .cartButton(label: nil, placement: "inline"))
        XCTAssertEqual(s.blocks[6], .links(title: nil, items: [LinkItem(label: LocalizedText(values: ["en": "Cart"]), action: .openCart),
                                                                LinkItem(label: LocalizedText(values: ["en": "Add"]), action: .addToCart(product: "p1", quantity: 2))]))
        XCTAssertEqual(try Screen(data: Data(#"{"version": 1, "blocks": []}"#.utf8), baseURL: URL(string: "https://cdn.test/s/home.json")).url(for: "sale.json")?.absoluteString, "https://cdn.test/s/sale.json")
    }

    func testBrandListAndOpenBrandReadTheirContractFields() throws {
        let s = try screen(#"""
        {"version": 1, "blocks": [
          {"type": "brand_list", "title": "Brands", "layout": "list", "columns": 2},
          {"type": "text", "text": "Nike", "action": {"type": "open_brand", "brand": "nike"}}
        ]}
        """#)
        XCTAssertEqual(s.blocks[0], .brandList(title: LocalizedText(values: ["en": "Brands"]), layout: "list", columns: 2))
        XCTAssertEqual(s.blocks[1], .text(LocalizedText(values: ["en": "Nike"]), style: "body", align: "start", action: .openBrand("nike")))
        XCTAssertEqual(s.skipped, [])
    }

    func testBlogPageFaqsAndShippingBlocksReadTheirContractFields() throws {
        let s = try screen(#"""
        {"version": 1, "blocks": [
          {"type": "blog_list", "limit": 12}, {"type": "blog_post", "post": "hello-world"}, {"type": "page"}, {"type": "page", "page": "about-us"},
          {"type": "faqs"}, {"type": "shipping_payment"},
          {"type": "text", "text": "Open", "action": {"type": "open_blog", "post": "hello-world"}},
          {"type": "text", "text": "Page", "action": {"type": "open_page", "page": "about-us"}}
        ]}
        """#)
        XCTAssertEqual(s.blocks[0], .blogList(limit: 12))
        XCTAssertEqual(s.blocks[1], .blogPost(post: "hello-world"))
        XCTAssertEqual(s.blocks[2], .page(page: nil))
        XCTAssertEqual(s.blocks[3], .page(page: "about-us"))
        XCTAssertEqual(s.blocks[4], .faqs)
        XCTAssertEqual(s.blocks[5], .shippingPayment)
        XCTAssertEqual(s.blocks[6], .text(LocalizedText(values: ["en": "Open"]), style: "body", align: "start", action: .openBlog("hello-world")))
        XCTAssertEqual(s.blocks[7], .text(LocalizedText(values: ["en": "Page"]), style: "body", align: "start", action: .openPage("about-us")))
        XCTAssertEqual(s.skipped, [])
        XCTAssertEqual(try screen(#"{"version": 1, "blocks": [{"type": "blog_list"}]}"#).blocks, [.blogList(limit: 48)])
    }

    func testSkipsBadBlocksAndRejectsAScreenItCannotTrust() throws {
        let s = try screen(#"""
        {"version": 1, "blocks": [{"type": "carousel_v2"}, {"type": "image", "src": "http://x.test/a.png"}, {"text": "no type"},
          {"type": "product_grid", "source": {"category": "shoes"}}, {"type": "product_grid", "source": {"categories": "shoes"}}, {"type": "text", "text": "ok"}]}
        """#)
        XCTAssertEqual(s.blocks, [.text(LocalizedText(values: ["en": "ok"]), style: "body", align: "start", action: nil)])
        XCTAssertEqual(s.skipped.count, 5)
        XCTAssertThrowsError(try screen(#"{"version": 2, "blocks": []}"#))
        XCTAssertThrowsError(try screen(#"{"version": 1}"#))
        XCTAssertThrowsError(try screen(#"{"version": 0, "blocks": []}"#))
        XCTAssertEqual(try screen(#"{"version": 1, "blocks": [{"type": "banner", "slides": []}, {"type": "links", "items": []}]}"#).skipped.count, 2)
        XCTAssertThrowsError(try screen("[]"))
    }

    func testSkipsEveryBlockTheContractRejects() throws {
        let bad = [
            #"{"type": "text", "text": null}"#, #"{"type": "text", "text": {"en": null}}"#, #"{"type": "text", "text": ""}"#,
            #"{"type": "image", "src": "javascript:alert(1)"}"#, #"{"type": "image", "src": "http://insecure.example/a.png"}"#,
            #"{"type": "image", "src": "https://x/y.png", "action": {"type": "open_url", "url": "http://x"}}"#,
            #"{"type": "image", "src": "https://x/y.png", "action": {"type": "open_url", "url": "javascript:alert(1)"}}"#,
            #"{"type": "image", "src": "https://x/y.png", "action": {"type": "open_url", "url": "file:///etc/passwd"}}"#,
            #"{"type": "image", "src": "https://x/y.png", "action": {"type": "open_screen", "url": "javascript:alert(1)"}}"#,
            #"{"type": "image", "src": "https://x/y.png", "action": {"type": "open_screen", "url": "http://evil.test/s.json"}}"#,
            #"{"type": "image", "src": "https://x/y.png", "action": {"type": "open_product"}}"#,
            #"{"type": "links", "items": [{"label": "a", "icon": "file:///x", "action": {"type": "open_cart"}}]}"#,
            #"{"type": "product_grid", "source": {"sort_by": "pricee"}}"#, #"{"type": "product_grid", "limit": 49}"#,
            #"{"type": "category_list", "columns": 5}"#, #"{"type": "cart_button", "placement": "top"}"#,
            #"{"type": "text", "text": "x", "colour": "red"}"#, #"{"type": "text", "text": "x", "style": "huge"}"#,
            #"{"type": "banner", "slides": []}"#, #"{"type": "constructor"}"#,
            #"{"type": "product_grid", "source": {"brand": "nike"}}"#, #"{"type": "product_grid", "source": {"foo": "bar"}}"#,
            #"{"type": "product_grid", "source": {"categories": "winter"}}"#, #"{"type": "product_grid", "source": {"categories": "1,,2"}}"#,
            #"{"type": "product_grid", "source": {"categories": 30807}}"#, #"{"type": "product_grid", "source": {"category": "30807"}}"#,
            #"{"type": "brand_list", "layout": "table"}"#, #"{"type": "brand_list", "columns": 5}"#, #"{"type": "brand_list", "parent": "x"}"#, #"{"type": "brand_list", "title": null}"#,
            #"{"type": "text", "text": "x", "action": {"type": "open_brand"}}"#, #"{"type": "text", "text": "x", "action": {"type": "open_brand", "brand": ""}}"#,
            #"{"type": "blog_list", "limit": 49}"#, #"{"type": "blog_post", "post": ""}"#, #"{"type": "page", "color": "red"}"#,
            #"{"type": "faqs", "limit": 3}"#, #"{"type": "shipping_payment", "title": "x"}"#,
            #"{"type": "text", "text": "x", "action": {"type": "open_blog"}}"#,
            #"{"type": "text", "text": "x", "action": {"type": "open_page", "page": "a", "url": "https://x"}}"#,
        ]
        let good = [
            #"{"type": "text", "text": {"en": "Hi", "ar": "أهلا"}, "style": "title", "action": {"type": "open_screen", "url": "category.json"}}"#,
            #"{"type": "product_grid", "title": "New", "source": {"sort_by": "created_at", "order": "desc"}, "limit": 8, "action": {"type": "search"}}"#,
            #"{"type": "links", "items": [{"label": "Cart", "icon": "https://x/i.png", "action": {"type": "open_cart"}}]}"#,
            #"{"type": "banner", "slides": [{"image": "https://x/s.jpg", "action": {"type": "open_category", "category": "sale"}}]}"#,
            #"{"type": "product_detail"}"#, #"{"type": "product_grid", "source": {"brand": "6f1a2b3c-4d5e-6f70-8192-a3b4c5d6e7f8"}}"#,
            #"{"type": "product_grid", "source": {"categories": "30807,12"}}"#,
            #"{"type": "image", "src": "https://x/y.png", "action": {"type": "open_url", "url": "https://ok.test/x"}}"#,
            #"{"type": "brand_list"}"#, #"{"type": "brand_list", "title": "Brands", "layout": "grid", "columns": 4}"#,
            #"{"type": "text", "text": "x", "action": {"type": "open_brand", "brand": "adidas"}}"#,
            #"{"type": "blog_list", "limit": 12}"#, #"{"type": "blog_post", "post": "hello-world"}"#, #"{"type": "page"}"#,
            #"{"type": "faqs"}"#, #"{"type": "shipping_payment"}"#,
            #"{"type": "text", "text": "x", "action": {"type": "open_blog", "post": "hello-world"}}"#,
            #"{"type": "text", "text": "x", "action": {"type": "open_page", "page": "about-us"}}"#,
        ]
        let s = try screen(#"{"version": 1, "blocks": ["# + (bad + good).joined(separator: ",") + "]}")
        XCTAssertEqual(s.blocks.count, good.count)
        XCTAssertEqual(s.skipped.map { String($0.prefix { $0 != " " }) }, bad.indices.map { "blocks[\($0)]" })
        XCTAssertThrowsError(try screen(#"{"version": 1, "blocks": [], "evil": true}"#)) { XCTAssertEqual($0 as? ScreenError, .invalid("unknown top-level field evil")) }
        XCTAssertThrowsError(try screen(#"{"version": 1, "blocks": [], "title": {"english": "Hi"}}"#)) { XCTAssertEqual($0 as? ScreenError, .invalid("title must be text")) }
        XCTAssertThrowsError(try screen(#"{"version": 1, "blocks": [], "$schema": 5}"#)) { XCTAssertEqual($0 as? ScreenError, .invalid("$schema must be a string")) }
    }

    @MainActor
    func testACategoryScreenListsTheCategoryItIsOpenedFor() throws {
        let s = try Screen(data: Data(contentsOf: examples.appendingPathComponent("category.json")))
        guard case .productGrid(_, let source, 24, _, 2, _)? = s.blocks.first(where: { if case .productGrid = $0 { return true } else { return false } }) else { return XCTFail("grid") }
        let view = { ScreenView(screen: s, storeHost: "shop.zid.store", categoryIds: $0, onAction: { _ in }) }
        XCTAssertEqual(view("30807").categories(source), "30807")
        XCTAssertNil(view(nil).categories(source))
        XCTAssertEqual(view("30807").categories(["categories": "12"]), "12")
    }

    @MainActor
    func testAProductsScreenUsesTheBrandAndSearchItIsOpenedFor() throws {
        let s = try Screen(data: Data(contentsOf: examples.appendingPathComponent("home.json")))
        let view = { ScreenView(screen: s, storeHost: "shop.zid.store", brandSlug: $0, query: $1, onAction: { _ in }) }
        XCTAssertEqual(view("nike", "mug").query([:]), "mug")
        XCTAssertEqual(view(nil, "mug").query(["q": "coat"]), "coat")
        XCTAssertEqual(view("nike", nil).brandFilter([:]), "nike")
        XCTAssertEqual(view("nike", nil).brandFilter(["brand": "6f1a2b3c-4d5e-6f70-8192-a3b4c5d6e7f8"]), "6f1a2b3c-4d5e-6f70-8192-a3b4c5d6e7f8")
        XCTAssertNil(view(nil, nil).brandFilter([:]))
        XCTAssertNil(view(nil, nil).query([:]))
    }

    func testThemeColorsParseFromHex() {
        XCTAssertNotNil(Color(hex: "#F7F3EE"))
        XCTAssertNotNil(Color(hex: "#fff"))
        XCTAssertNil(Color(hex: "not a color"))
        XCTAssertNil(Color(hex: nil))
    }

    func testActionsNeedTheirContractField() {
        XCTAssertNil(Action.parse(.dictionary(["type": .string("open_product"), "id": .string("p1")])))
        XCTAssertNil(Action.parse(.dictionary(["type": .string("open_category"), "id": .string("7")])))
        XCTAssertEqual(Action.parse(.dictionary(["type": .string("open_brand"), "brand": .string("nike")])), .openBrand("nike"))
        XCTAssertNil(Action.parse(.dictionary(["type": .string("open_brand"), "slug": .string("nike")])))
        XCTAssertEqual(Action.parse(.dictionary(["type": .string("add_to_cart"), "product": .string("p1"), "quantity": .int(0)])), .addToCart(product: "p1", quantity: 1))
        XCTAssertEqual(Action.parse(.dictionary(["type": .string("open_url"), "url": .string("https://x.test"), "external": .bool(true)])), .openUrl("https://x.test", external: true))
        XCTAssertEqual(Action.parse(.dictionary(["type": .string("open_url"), "url": .string("https://x.test")])), .openUrl("https://x.test", external: false))
    }

    func testVitrinRowsBecomeImagesAndSubCategories() {
        let img = JSONValue.dictionary(["image": .dictionary(["medium": .string("https://x.test/m.png")])])
        XCTAssertEqual(productImage(.dictionary(["main_image": .null, "images": .array([img])])), URL(string: "https://x.test/m.png"))
        let main = JSONValue.dictionary(["image": .dictionary(["medium": .string("https://x.test/main.png")])])
        XCTAssertEqual(productImage(.dictionary(["main_image": main, "images": .array([img])])), URL(string: "https://x.test/main.png"))
        let cats: [JSONValue] = [.dictionary(["id": .int(7), "slug": .string("men"), "sub_categories": .array([.dictionary(["id": .int(8)])])])]
        XCTAssertEqual(subCategories(cats, parent: "7").count, 1)
        XCTAssertEqual(subCategories(cats, parent: "men").count, 1)
        XCTAssertEqual(subCategories(cats, parent: "9"), [])
        XCTAssertEqual(subCategories(cats, parent: nil), cats)
        let tree: [JSONValue] = [.dictionary(["id": .int(7), "slug": .string("men"), "sub_categories": .array([.dictionary(["id": .int(8), "slug": .string("shoes")])])])]
        XCTAssertEqual(categoryId(tree, "men"), "7")
        XCTAssertEqual(categoryId(tree, "shoes"), "8")
        XCTAssertNil(categoryId(tree, "missing"))
    }

    func testAddToCartSendsTheProductIdTheCartNeeds() {
        XCTAssertEqual(addToCart(.dictionary(["id": .string("3e1f"), "slug": .string("sa0360")])), .addToCart(product: "3e1f", quantity: 1))
        XCTAssertNil(addToCart(.dictionary(["slug": .string("sa0360")])))
    }

    func testCartReviewsQuestionsAndOpenCheckoutFollowTheContract() throws {
        let screen = try Screen(data: Data(#"""
        {"version":1,"blocks":[
          {"type":"cart"},
          {"type":"reviews","limit":3},
          {"type":"questions"},
          {"type":"reviews","limit":49},
          {"type":"questions","limit":0},
          {"type":"text","text":"x","action":{"type":"open_checkout"}}
        ]}
        """#.utf8))
        XCTAssertEqual(screen.blocks, [.cart, .feedback(kind: "reviews", limit: 3), .feedback(kind: "questions", limit: nil),
                                       .text(LocalizedText(values: ["en": "x"]), style: "body", align: "start", action: .openCheckout)])
        XCTAssertEqual(screen.skipped.count, 2)
    }

    func testCartChangesBecomeTheScriptsEventAndTheQuantityMoved() {
        XCTAssertEqual(cartEvent(before: 2, after: 3)?.event, .addToCart)
        XCTAssertEqual(cartEvent(before: 2, after: 3)?.quantity, 1)
        XCTAssertEqual(cartEvent(before: 3, after: 0)?.event, .removeFromCart)
        XCTAssertEqual(cartEvent(before: 3, after: 0)?.quantity, 3)
        XCTAssertNil(cartEvent(before: 2, after: 2))
    }

    func testReviewHeadingShowsStarsAndHidesAnonymousNames() {
        XCTAssertEqual(reviewHeading(.dictionary(["rating": .double(4), "customer": .dictionary(["name": .string("Sara")])])), "★★★★ Sara")
        XCTAssertEqual(reviewHeading(.dictionary(["rating": .int(5), "is_anonymous": .bool(true), "customer": .dictionary(["name": .string("Hidden")])])), "★★★★★")
    }
}

