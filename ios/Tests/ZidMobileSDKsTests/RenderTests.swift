import XCTest
@testable import ZidMobileSDKs
@testable import ZidMobileSDKsUI

final class RenderTests: XCTestCase {
    let host = "shop.zid.store"

    private func config(_ stub: StubContent) throws -> ZidStorefrontAPIAPIConfiguration {
        let config = try storefrontConfiguration(host)
        config.requestBuilderFactory = stub
        return config
    }

    func testTheBlogsPageListsThePostsWithTheirCategoryFiltersAndATapOpensThePost() async throws {
        let stub = StubContent()
        let config = try config(stub)
        let categories = ScreenView.blogCategories(try await ScreenView.loadBlogCategories(config))
        let posts = ScreenView.blogPosts(try await ScreenView.loadBlogPosts(limit: 48, category: nil, config))
        let texts = categories.map(\.name) + posts.flatMap { [$0.title, $0.snippet].compactMap { $0 } }
        XCTAssertEqual(texts, ["All Posts", "News", "Zid in Saudi", "A short look."])
        XCTAssertEqual(posts.first?.cover?.absoluteString, "https://img.zid.store/large/c1")
        XCTAssertEqual(posts.map(\.action), [.openBlog("zid-in-saudi")])

        _ = try await ScreenView.loadBlogPosts(limit: 48, category: categories[1].slug, config)
        XCTAssertEqual(stub.urls, ["/api/v1/blogs-categories", "/api/v1/blogs-posts?page_size=48", "/api/v1/blogs-posts?category=news&page_size=48"])
    }

    func testTheBlogPageShowsThePostTheAppOpenedItsContentAsText() async throws {
        let stub = StubContent()
        let data = try await ScreenView.loadBlogPost("zid-in-saudi", try config(stub))
        XCTAssertEqual(data["title"]?.stringValue, "Zid in Saudi")
        XCTAssertEqual(data["content"]?.stringValue.map(htmlText), "First & best\nSecond")
        XCTAssertEqual(ScreenView.blogCover(data)?.absoluteString, "https://img.zid.store/large/c1")
        XCTAssertEqual(stub.urls, ["/api/v1/blogs/zid-in-saudi"])
    }

    func testThePagePageShowsThePageTheAppOpenedAndTheFaqsPageEveryQuestionWithItsAnswerAsText() async throws {
        let stub = StubContent()
        let config = try config(stub)
        let page = try await ScreenView.loadPage("about-us", config)
        XCTAssertEqual(page["title"]?.stringValue, "About us")
        XCTAssertEqual(page["content"]?.stringValue.map(htmlText), "Who\nWe sell coffee.")
        let faqs = ScreenView.faqLines(try await ScreenView.loadPage("faqs", config)).map(\.text)
        XCTAssertEqual(faqs, ["Refunds?", "Within 14 days\n. 5 work days", "Shipping?", "3 days"])
        XCTAssertEqual(stub.urls, ["/api/v1/pages/about-us", "/api/v1/pages/faqs"])
    }

    func testTheHomeCategoryListByIdsShowsThemInTheGivenOrderAtAnyDepthAndTestimonialsAsQuotes() async throws {
        let stub = StubContent()
        let tree = try await CategoriesAPI.listCategories(apiConfiguration: try config(stub)).arrayValue ?? []
        let names = { (ids: String?) in categoryList(tree, parent: nil, ids: ids).compactMap { $0["name"]?.stringValue } }
        XCTAssertEqual(names("2,111,11"), ["Watches", "Clear", "Cases"])
        XCTAssertEqual(names("11,999"), ["Cases"])
        XCTAssertEqual(names(nil), ["Phones", "Watches", "Hidden"])

        let screen = try Screen(data: Data(#"{"version":1,"blocks":[{"type":"category_list","title":"Shop","ids":"2,11"},{"type":"testimonials","title":"Reviews","items":[{"text":"Great","name":"Raghad","rating":5},{"text":"Fast"}]}]}"#.utf8))
        guard case .categoryList(let title, _, let ids, _, _) = screen.blocks[0], case .testimonials(let heading, let items) = screen.blocks[1] else {
            return XCTFail("home blocks: \(screen.blocks)")
        }
        XCTAssertEqual(title?.resolve("en"), "Shop")
        XCTAssertEqual(ids, "2,11")
        XCTAssertEqual(heading?.resolve("en"), "Reviews")
        let rows = items.map { TestimonialRow($0, "en") }
        XCTAssertEqual(rows.map(\.text), ["Great", "Fast"])
        XCTAssertEqual(rows.map(\.name), ["Raghad", nil] as [String?])
        XCTAssertEqual(rows.map(\.rating), [5, nil] as [Int?])
        XCTAssertEqual(rows.first?.stars, "★★★★★")
        XCTAssertEqual(stub.urls, ["/api/v1/categories"])
    }

    func testTheShippingAndPaymentPageListsShippingCostsEnabledPaymentMethodsAndVisibleBanks() async throws {
        let stub = StubContent()
        let lines = ScreenView.shippingPaymentLines(try await ScreenView.loadShippingPayment(try config(stub)), "ar").map(\.text)
        XCTAssertEqual(lines, [
            "Shipping", "SMSA", "Starting from 21 SAR", "To 105 SAR", "Cash on delivery 0 SAR", "Store Courier", "10 SAR",
            "Payment", "Cash on Delivery", "اس تي سي باي", "5.00 SAR",
            "Bank accounts", "Test Bank", "Coffee Co", "111", "SA00 0000",
        ])
    }
}

final class StubContent: RequestBuilderFactory, @unchecked Sendable {
    private let lock = NSLock()
    private var recorded: [String] = []
    private let responses: [String: JSONValue]

    init() {
        responses = try! JSONDecoder().decode([String: JSONValue].self, from: Data(Self.json.utf8))
    }

    var urls: [String] {
        lock.lock(); defer { lock.unlock() }
        return recorded
    }

    func record(_ urlString: String) {
        let url = URL(string: urlString)
        let path = (url?.path ?? "") + (url?.query.map { "?" + $0 } ?? "")
        lock.lock(); recorded.append(path); lock.unlock()
    }

    func response(_ urlString: String) -> JSONValue? {
        responses[URL(string: urlString)?.path ?? ""]
    }

    func getNonDecodableBuilder<T>() -> RequestBuilder<T>.Type { RequestBuilder<T>.self }
    func getBuilder<T: Decodable>() -> RequestBuilder<T>.Type { StubBuilder<T>.self }

    // Same stub content as react-native/test/render.test.mjs, plus the pages_count the generated model requires.
    static let json = #"""
    {
      "/api/v1/blogs-categories": {"count": 2, "pages_count": 1, "results": [
        {"id": "k1", "name": "All Posts", "slug": "posts", "is_default": true},
        {"id": "k2", "name": "News", "slug": "news", "is_default": false}]},
      "/api/v1/categories": [
        {"id": 1, "name": "Phones", "slug": "phones", "sub_categories": [{"id": 11, "name": "Cases", "slug": "cases", "sub_categories": [{"id": 111, "name": "Clear", "slug": "clear", "sub_categories": []}]}]},
        {"id": 2, "name": "Watches", "slug": "watches", "sub_categories": []},
        {"id": 3, "name": "Hidden", "slug": "hidden", "sub_categories": []}],
      "/api/v1/blogs-posts": {"count": 1, "page": 1, "page_size": 48, "pages_count": 1, "results": [
        {"id": "p1", "title": "Zid in Saudi", "slug": "zid-in-saudi", "snippet": "A short look.", "content": null,
         "cover": {"id": "c1", "post_id": "p1", "type": "cover", "kind": "image",
                   "image": {"full_size": "https://media.zid.store/blogs/c1", "large": "https://img.zid.store/large/c1"}}}]},
      "/api/v1/blogs/zid-in-saudi": {"id": "p1", "title": "Zid in Saudi", "slug": "zid-in-saudi",
        "content": "<p>First &amp; best</p><p>Second</p>",
        "cover": {"id": "c1", "post_id": "p1", "type": "cover", "kind": "image",
                  "image": {"full_size": "https://media.zid.store/blogs/c1", "large": "https://img.zid.store/large/c1"}}},
      "/api/v1/pages/faqs": {"id": null, "title": "", "slug": null, "content": [
        {"id": 1, "question": "Refunds?", "answer": "<div>Within 14 days</div><div>.&nbsp;<strong>5 work days</strong></div>"},
        {"id": 2, "question": "Shipping?", "answer": "<p>3 days</p>"}]},
      "/api/v1/pages/about-us": {"id": 7, "title": "About us", "slug": "about-us", "content": "<h2>Who</h2><p>We sell coffee.</p>"},
      "/api/v1/shipping-and-payment": {
        "shipping_methods": [
          {"id": 1, "name": "SMSA", "cost": [{"title": "Starting from", "cost_string": "21 SAR"}, {"title": "To", "cost_string": "105 SAR"}],
           "cod_fee": [{"title": "", "cod_fee_string": "0 SAR", "is_cod_enabled": true}]},
          {"id": 2, "name": "Store Courier", "cost": [{"title": "", "cost_string": "10 SAR"}],
           "cod_fee": [{"title": "", "cod_fee_string": "0 SAR", "is_cod_enabled": false}]}],
        "payment_methods": [
          {"id": 1, "enabled": true, "code": "zid_cod", "name": "Cash on Delivery", "fees": 0, "fees_string": "0.00 SAR"},
          {"id": 2, "enabled": true, "code": "prepaid_stcpay", "name": {"ar": "اس تي سي باي", "en": "StcPay"}, "fees": 5, "fees_string": "5.00 SAR"},
          {"id": 3, "enabled": false, "code": "tabby", "name": "Tabby"}],
        "banks": [
          {"id": 1, "account_number": "111", "iban": "SA00 0000", "beneficiary_name": "Coffee Co", "is_visible": 1, "bank": {"id": 9, "name": "Test Bank"}},
          {"id": 2, "account_number": "222", "iban": "SA00 1111", "beneficiary_name": "Hidden", "is_visible": 0, "bank": {"id": 9, "name": "Hidden Bank"}}]}
    }
    """#
}

final class StubBuilder<T: Decodable>: RequestBuilder<T> {
    @available(macOS 10.15, iOS 13.0, tvOS 13.0, watchOS 6.0, *)
    override func execute() async throws(ErrorResponse) -> Response<T> {
        let stub = apiConfiguration.requestBuilderFactory as! StubContent
        stub.record(URLString)
        guard let json = stub.response(URLString) else {
            throw ErrorResponse.error(404, nil, nil, URLError(.fileDoesNotExist))
        }
        do {
            let data = try JSONEncoder().encode(json)
            let body = try apiConfiguration.codableHelper.jsonDecoder.decode(T.self, from: data)
            return Response(statusCode: 200, header: [:], body: body, bodyData: data)
        } catch {
            throw ErrorResponse.error(500, nil, nil, error)
        }
    }
}
