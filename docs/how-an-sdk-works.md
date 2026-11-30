# How an SDK works

An SDK is a library an app developer adds to their project. It hides the HTTP details of an API behind typed functions.

## The two layers

1. **The generated client.** The generator writes one function per API operation and one type per schema from the OpenAPI spec.
   `BrandsApi.listBrands()` builds the request, sends it, and decodes the JSON into a `PaginatedBrands`.
   It changes when Vitrin's spec or the generator changes, and nobody edits it by hand.
2. **The hand-written layer.** It covers what the spec cannot describe, which is the store to call, login, checkout and screens.
   It is small and has tests. [architecture.md](architecture.md) explains each part.

## A call, end to end

```text
app: brands.listBrands({ pageSize: '10' })
  generated BrandsApi
    builds GET https://demo.zid.store/api/v1/brands?page_size=10
    sends it with the session cookie
    decodes 200 JSON -> PaginatedBrands
  app renders the brands
```

## Why generate

Vitrin has about 160 public operations and 300 schemas. Five clients written by hand would be five copies that drift.
Generation keeps all five equal to the spec, and the [nightly job](release.md#spec-updates) keeps the spec current.

## Platform notes

| Platform | HTTP | JSON | Async |
| --- | --- | --- | --- |
| JS / React Native | `fetch` | generated `FromJSON` functions | `Promise` |
| Flutter | dio | built_value (the repo commits the `.g.dart` files) | `Future` |
| Android | OkHttp | Moshi | blocking calls; wrap in a coroutine |
| iOS | URLSession | Codable | `async`/`await` |
