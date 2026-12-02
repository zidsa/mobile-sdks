# `sa.zid:mobile-sdks`, the Android (Kotlin) SDK

Build apps for any [Zid](https://zid.sa) store: a typed client for the storefront API, and Jetpack Compose screens.

To start a new app on a store, run this, then type the store domain when it asks:

```sh
npx @zidsa/mobile-sdks create kotlin [folder]
```

It copies the Jetpack Compose example into a new folder, points it at the store and installs its packages.
It needs `gradle` (8.14), JDK 17 and the Android SDK (`ANDROID_HOME`).

## Install

The package is on Maven Central:

```kotlin
// build.gradle.kts
dependencies { implementation("sa.zid:mobile-sdks:<version>") }
```

The API client is in `sa.zid.storefront.api.*` (with `Storefront`), the Compose screens and WebViews in
`sa.zid.storefront`. It is one artifact; R8 removes the parts the app does not use.

## Links

- [All platforms and docs](https://github.com/zidsa/mobile-sdks#readme)
- [Changelog](https://github.com/zidsa/mobile-sdks/blob/master/CHANGELOG.md)
- [Report a bug](https://github.com/zidsa/mobile-sdks/issues/new/choose)

MIT License. Copyright Zid.
