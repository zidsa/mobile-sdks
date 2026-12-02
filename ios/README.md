# `ZidMobileSDKs`, the iOS (Swift) SDK

Build apps for any [Zid](https://zid.sa) store: a typed client for the storefront API, and SwiftUI screens.

To start a new app on a store, run this, then type the store domain when it asks:

```sh
npx @zidsa/mobile-sdks create swift [folder]
```

It copies the SwiftUI example into a new folder, points it at the store and installs its packages.
Run the app with `./run-ios-simulator.sh` in the new folder.

## Install

In Xcode, add the package `https://github.com/zidsa/mobile-sdks`, or in `Package.swift`:

```swift
.package(url: "https://github.com/zidsa/mobile-sdks", from: "<version>"),
// in the target, pick the products you need:
.product(name: "ZidMobileSDKs", package: "mobile-sdks"),   // the API client, no SwiftUI
.product(name: "ZidMobileSDKsUI", package: "mobile-sdks"), // ScreenView, StoreWebView, the scripts bridge
```

```swift
import ZidMobileSDKs
import ZidMobileSDKsUI
```

## Links

- [All platforms and docs](https://github.com/zidsa/mobile-sdks#readme)
- [Changelog](https://github.com/zidsa/mobile-sdks/blob/master/CHANGELOG.md)
- [Report a bug](https://github.com/zidsa/mobile-sdks/issues/new/choose)

MIT License. Copyright Zid.
