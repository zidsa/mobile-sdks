// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "ZidMobileSDKs",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [
        .library(name: "ZidMobileSDKs", targets: ["ZidMobileSDKs"]),
        .library(name: "ZidMobileSDKsUI", targets: ["ZidMobileSDKsUI"]),
    ],
    targets: [
        .target(name: "ZidMobileSDKs", path: "ios/Sources/ZidMobileSDKs"),
        .target(name: "ZidMobileSDKsUI", dependencies: ["ZidMobileSDKs"], path: "ios/Sources/ZidMobileSDKsUI"),
        .testTarget(name: "ZidMobileSDKsTests", dependencies: ["ZidMobileSDKs", "ZidMobileSDKsUI"], path: "ios/Tests/ZidMobileSDKsTests"),
    ]
)
