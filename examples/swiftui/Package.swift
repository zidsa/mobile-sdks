// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "ZidStorefrontExample",
    platforms: [.macOS(.v14), .iOS(.v16)],
    products: [.executable(name: "ZidStorefrontExample", targets: ["ZidStorefrontExample"])],
    dependencies: [.package(name: "ZidMobileSDKs", path: "../..")],
    targets: [.executableTarget(name: "ZidStorefrontExample", dependencies: [.product(name: "ZidMobileSDKs", package: "ZidMobileSDKs"), .product(name: "ZidMobileSDKsUI", package: "ZidMobileSDKs")], path: "Sources/ZidStorefrontExample", resources: [.copy("screens")])]
)
