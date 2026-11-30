import XCTest
@testable import ZidMobileSDKs

final class StorefrontTests: XCTestCase {
    func testStoreApiBaseTakesAHostOrAURL() throws {
        XCTAssertEqual(try storeApiBase("demo.zid.store"), "https://demo.zid.store/api/v1")
        XCTAssertEqual(try storeApiBase(" https://demo.zid.store/products/x "), "https://demo.zid.store/api/v1")
        XCTAssertThrowsError(try storeApiBase("https://"))
    }

    func testConfigurationPointsAtTheStore() throws {
        XCTAssertEqual(try storefrontConfiguration("demo.zid.store").basePath, "https://demo.zid.store/api/v1")
    }
}
