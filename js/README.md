# `@zidsa/mobile-sdks`, the JavaScript, React Native and Expo SDK

Build apps for any [Zid](https://zid.sa) store: a typed client for the storefront API, and React Native screens.

```sh
npm install @zidsa/mobile-sdks
```

Import only the part you need:

```ts
import { BrandsApi, storefrontConfig } from '@zidsa/mobile-sdks';           // the typed client, any JS runtime
import { ZidScreen, ZidCheckoutWebView } from '@zidsa/mobile-sdks/react-native'; // React Native and Expo UI
```

The UI needs `react`, `react-native` and `react-native-webview` in the app. They are optional peers, so a Node or
web app installs the client without them.

To start a new Expo app on a store, run `npx @zidsa/mobile-sdks create expo [folder]` and type the store domain.

## Links

- [All platforms and docs](https://github.com/zidsa/mobile-sdks#readme)
- [Changelog](https://github.com/zidsa/mobile-sdks/blob/master/CHANGELOG.md)
- [Report a bug](https://github.com/zidsa/mobile-sdks/issues/new/choose)

MIT License. Copyright Zid.
