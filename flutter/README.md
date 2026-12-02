# `zid_mobile_sdks`, the Flutter SDK

Build apps for any [Zid](https://zid.sa) store: a typed client for the storefront API, and Flutter screens.

To start a new app on a store, run this, then type the store domain when it asks:

```sh
npx @zidsa/mobile-sdks create flutter [folder]
```

It copies the Flutter example into a new folder, points it at the store and installs its packages.
It also runs `flutter create --empty --platforms=android,ios .`, because the example does not commit the platform folders.

## Install

```sh
flutter pub add zid_mobile_sdks
```

Import only the part you need:

```dart
import 'package:zid_mobile_sdks/api.dart'; // storefrontClient, ZidSession, cart helpers, no widgets
import 'package:zid_mobile_sdks/ui.dart';  // ZidScreen, kit pages, login and checkout WebViews
// or both: import 'package:zid_mobile_sdks/zid_mobile_sdks.dart';
```

## Links

- [All platforms and docs](https://github.com/zidsa/mobile-sdks#readme)
- [Changelog](https://github.com/zidsa/mobile-sdks/blob/master/CHANGELOG.md)
- [Report a bug](https://github.com/zidsa/mobile-sdks/issues/new/choose)

MIT License. Copyright Zid.
