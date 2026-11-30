# Architecture

```text
Vitrin (FastAPI)  https://<store>/api/v1/openapi.json
        |
        v
spec/openapi.json        Vitrin's spec, byte for byte
        |  scripts/normalize_spec.py
        v
spec/vitrin.json         the spec the generators can read
        |  scripts/generate.sh  (openapi-generator in Docker)
        v
js/src/generated   flutter/lib/src/generated   android/src/generated   ios/Sources/ZidMobileSDKs/Generated
        +
hand-written layer per package: store host, login WebView, cart, checkout WebView, screen renderer
        |
        v
examples/  (Expo, Flutter, SwiftUI, Compose)
```

## One store, one host

Vitrin serves every Zid store from one app and picks the store from the request's `Host` header.
So an app calls its store's own domain, `https://<store domain>/api/v1`. There is no store id header.

## Session

The spec declares no security scheme. The shopper's session is Vitrin's signed `session` cookie (30 days).
Login opens the store's Zid login page in a WebView. After login, the SDK keeps the cookie and sends it with every API call.

## Cart and checkout

The cart is native. The SDK lists, adds, updates and removes items through the Checkout endpoints.
Checkout opens in a WebView that shares the same session cookie, so the shopper sees their cart.
The SDK watches the WebView's URL, detects the thank-you page and returns the order code to the app.

## Store scripts

The store's tracking scripts (product view, add to cart, remove from cart) run in a hidden WebView.
The SDK mounts it on the first event and releases it after 30 s with no event, because a live WebView costs a browser process.
Purchase tracking stays on the checkout page, so the hidden WebView never sends it.
Memory budget, scripts on vs off, in private dirty memory: 30 MB at rest (no event in the last 30 s).
During an event window the WebView may use up to 100 MB for about 30 s, then it is released.
After the first release Android keeps the WebView library mapped (about 30-55 MB PSS, file-backed); any WebView the app opens pays it once.

## Screens

A screen is JSON the developer serves. The SDK renders it with native components bound to API data. The contract is [screens.md](screens.md).

## What the normalizer fixes

FastAPI and Pydantic write OpenAPI 3.1 shapes that the generators cannot type. `scripts/normalize_spec.py` rewrites six of them:

| Spec shape | Becomes | Why |
| --- | --- | --- |
| `anyOf: [{}, null]` (Pydantic `Any \| None`) | a free-form value | generators emit an empty type |
| `anyOf` of scalars (`int \| str`) | a free-form value | Swift and Dart cannot decode the union |
| `anyOf: [$ref, null]` | the `$ref`, not required | keeps the model type instead of an untyped wrapper |
| a scalar union inside a form body | `string` | form fields are strings on the wire |
| `additionalProperties: true` next to `properties` | `additionalProperties` dropped | built_value and Swift break on the mix |
| a parameter with no type | `string` | Swift cannot encode an untyped query value |

The fifth row is a known limit. The clients drop fields the spec does not declare.

UCP operation ids always carry the `ucp_` prefix (`ucp_list_categories`), so a UCP route coming or going never renames a storefront method; other ids that repeat across tags get the tag as a prefix (`orders_list_customer_product_reviews`).
