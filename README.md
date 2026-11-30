# Zid Mobile SDKs

Build native mobile apps for any [Zid](https://zid.sa) store, in TypeScript, React Native, Flutter, Kotlin and Swift.

[![npm](https://img.shields.io/npm/v/@zidsa/mobile-sdks?label=npm)](https://www.npmjs.com/package/@zidsa/mobile-sdks)
[![pub.dev](https://img.shields.io/pub/v/zid_mobile_sdks?label=pub.dev)](https://pub.dev/packages/zid_mobile_sdks)
[![Maven Central](https://img.shields.io/maven-central/v/sa.zid/mobile-sdks?label=maven%20central)](https://central.sonatype.com/artifact/sa.zid/mobile-sdks)
[![SwiftPM](https://img.shields.io/badge/SwiftPM-compatible-orange)](https://github.com/zidsa/mobile-sdks/tags)
[![CI](https://github.com/zidsa/mobile-sdks/actions/workflows/ci.yml/badge.svg)](https://github.com/zidsa/mobile-sdks/actions/workflows/ci.yml)
[![License](https://img.shields.io/github/license/zidsa/mobile-sdks)](LICENSE)

Every SDK is one package with two parts:

- **Core**: a typed client for the Zid storefront API, generated from its OpenAPI spec and rebuilt every night when
  the spec changes.
- **UI**: native screens rendered from a JSON [screen document](docs/screens.md), and the store's login and checkout
  in a WebView.

Import only the part you need.

| Platform | Install | Core | UI |
| --- | --- | --- | --- |
| TypeScript, React Native, Expo | `npm install @zidsa/mobile-sdks` | `@zidsa/mobile-sdks` | `@zidsa/mobile-sdks/react-native` |
| Flutter | `flutter pub add zid_mobile_sdks` | `package:zid_mobile_sdks/api.dart` | `package:zid_mobile_sdks/ui.dart` |
| Android (Kotlin) | `implementation("sa.zid:mobile-sdks:<version>")` | `sa.zid.storefront.api.*` | `sa.zid.storefront.ZidScreen` |
| iOS (Swift) | `.package(url: "https://github.com/zidsa/mobile-sdks", from: "<version>")` | product `ZidMobileSDKs` | product `ZidMobileSDKsUI` |

## Start a new app

```sh
npx @zidsa/mobile-sdks create <expo|flutter|kotlin|swift> [folder]
```

The command asks for the store domain, copies a starter app into the folder and installs its packages.
The starter apps are in [`examples/`](examples).

## Quick start

Each snippet loads the first page of a store's brands.

**TypeScript**

```ts
import { BrandsApi, storefrontConfig } from '@zidsa/mobile-sdks';

const brands = new BrandsApi(storefrontConfig('demo.zid.store'));
const page = await brands.listBrands({ pageSize: '10' });
```

**Flutter**

```dart
import 'package:zid_mobile_sdks/api.dart';

final client = storefrontClient('demo.zid.store');
final page = (await client.getBrandsApi().listBrands(pageSize: '10')).data;
```

**Kotlin**

```kotlin
import sa.zid.storefront.StoreUrls
import sa.zid.storefront.api.apis.BrandsApi

val page = BrandsApi(StoreUrls.storeApiBase("demo.zid.store")).listBrands(pageSize = "10")
```

**Swift**

```swift
import ZidMobileSDKs

let config = try storefrontConfiguration("demo.zid.store")
let page = try await BrandsAPI.listBrands(pageSize: "10", apiConfiguration: config)
```

## Packages

| Folder | Package | README |
| --- | --- | --- |
| [`js/`](js) | [`@zidsa/mobile-sdks`](https://www.npmjs.com/package/@zidsa/mobile-sdks) | [js/README.md](js/README.md) |
| [`flutter/`](flutter) | [`zid_mobile_sdks`](https://pub.dev/packages/zid_mobile_sdks) | [flutter/README.md](flutter/README.md) |
| [`android/`](android) | [`sa.zid:mobile-sdks`](https://central.sonatype.com/artifact/sa.zid/mobile-sdks) | [android/README.md](android/README.md) |
| [`ios/`](ios) | `ZidMobileSDKs`, `ZidMobileSDKsUI` | [ios/README.md](ios/README.md) |

All packages share one version number. The changes are in [CHANGELOG.md](CHANGELOG.md).

## Docs

- [How an SDK works](docs/how-an-sdk-works.md): what the generator writes and how a call reaches the store.
- [Architecture](docs/architecture.md): store host, session, login, cart and checkout.
- [Screens](docs/screens.md): the screen document format and its blocks.
- [Examples](examples/README.md): run a starter app.
- [Release](docs/release.md): versions, tags and registries.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md). To report a security problem, read [SECURITY.md](SECURITY.md).
Everyone in this project follows the [code of conduct](CODE_OF_CONDUCT.md).

## License

[MIT](LICENSE) © Zid
