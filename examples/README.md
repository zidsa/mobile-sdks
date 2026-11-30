# Examples

One example app per platform, each on a live Zid store. No app places an order by itself.

| Folder | Stack | Store | Shows |
| --- | --- | --- | --- |
| `expo/` | Expo + `@zidsa/mobile-sdks/react-native` | `demo.zid.store`, or `EXPO_PUBLIC_ZID_STORE` | screen JSON, add to cart, login, checkout |
| [`flutter/`](flutter/README.md) | Flutter + `zid_mobile_sdks` | `demo.zid.store` | screen JSON, add to cart, login, checkout |
| `swiftui/` | SwiftUI + `ZidMobileSDKs` | `shop.zid.store` (`demo.zid.store` lists no products) | screen JSON, add to cart, login, checkout |
| `compose/` | Jetpack Compose + `sa.zid:mobile-sdks` | `shop.zid.store` (`demo.zid.store` lists no products) | screen JSON, add to cart, login, checkout |

To copy an example into a new app on your store, run `npx @zidsa/mobile-sdks create <expo|flutter|kotlin|swift>`.
The source lives in `js/bin/create.mjs`, which edits the files below, so keep them in step with it.

To run an example on another store:

- For SwiftUI on an iOS simulator, run `examples/swiftui/run-ios-simulator.sh <store-host> [simulator-name]`, or set `ZID_STORE` in the Xcode scheme. Set `ZID_SCRIPTS=off` to run with the scripts bridge off (log `ZidExample: scripts=off`). Set `ZID_PRODUCT=<slug>` to open a product.
- For Expo, set `EXPO_PUBLIC_ZID_STORE=<store-host>`, and `EXPO_PUBLIC_ZID_SCRIPTS=off` to run with the scripts bridge off (log `ZidExample: scripts=off`).
- For Compose, run `adb shell am start -S -n sa.zid.storefront.example/.MainActivity -e store <store-host>`. Add `-e scripts off` to run the same build with the scripts bridge off (logcat `ZidExample: scripts=off`), and `-e product <slug>` to open a product.
