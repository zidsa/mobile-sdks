# The builder-screen JSON contract

A screen is one JSON document that tells the SDK what to show and in what order. You write it by hand, or an app
builder (yours or a third party's) writes it. You serve it from any URL, file or server you pick.

The contract is [`spec/screens/screen.v1.schema.json`](../spec/screens/screen.v1.schema.json) (JSON Schema 2020-12).
Every SDK renderer (JS / React Native, Flutter, Android, iOS) reads the same schema. Samples that link to each other
live in [`spec/screens/examples/`](../spec/screens/examples/).

## A screen

```json
{
  "version": 1,
  "title": { "en": "Home", "ar": "الرئيسية" },
  "blocks": [
    { "type": "banner", "slides": [{ "image": "https://cdn.example.com/sale.jpg", "action": { "type": "open_category", "category": "sale" } }] },
    { "type": "product_grid", "title": "New arrivals", "source": { "sort_by": "created_at", "order": "desc" }, "limit": 8 },
    { "type": "cart_button", "placement": "floating" }
  ]
}
```

- `version` is required and is `1`. On another version the JS and Flutter parsers throw and Android's `parseScreen`
  returns null, so your app handles it. React Native's `ZidScreen` and iOS's `ScreenView(url:)` show an error view.
- `blocks` render top to bottom. A field the schema does not list makes the screen invalid, so a typo fails
  validation instead of disappearing.
- A text value is a string, or one string per two-letter language code (`{ "en": "...", "ar": "..." }`). The SDK
  picks the app's language, then `en`, then the first value.

## Blocks

| `type` | Shows | Data |
| --- | --- | --- |
| `text` | A line or paragraph; `style` title, subtitle, body or caption | The screen |
| `image` | One https image | The screen |
| `banner` | A slider of https images with optional title and action | The screen |
| `product_grid` | Products as a grid or a carousel | `GET /products` with `source` as its query |
| `category_list` | Top-level categories, the children of `parent`, or only the `ids` (comma separated, from any level, in that order; wins over `parent`) | `GET /categories` |
| `brand_list` | Brands as a grid, a carousel or a list; a tap opens the brand | `GET /brands` |
| `product_detail` | One product with its images, name, price, options and add to cart | `GET /products/{slug}` |
| `cart_button` | A button to the native cart with its item count | `GET /cart` |
| `cart` | The cart's items with quantity + and -, remove, its totals and a Checkout button that sends `open_checkout` | `GET /cart`, `PATCH`/`DELETE /cart/items/{id}` |
| `reviews` | The product's reviews; `limit` makes it a preview with a See all that sends `open_screen {url: "reviews"}` | `GET /products/{id}/reviews` |
| `questions` | The product's questions and answers; `limit` as for `reviews` | `GET /products/{id}/questions` |
| `blog_list` | Blog posts with the blog categories as filters; a tap sends `open_blog`. `limit` 1 to 48, default 48 | `GET /blogs-posts`, `GET /blogs-categories` |
| `blog_post` | One blog post: cover, title and its content as text. `post` (slug), or the post the app opened the screen for | `GET /blogs/{slug}` |
| `page` | One store page: title and its content as text. `page` (slug), or the page the app opened the screen for | `GET /pages/{slug}` |
| `faqs` | The store's questions, each with its answer as text | `GET /pages/faqs` |
| `shipping_payment` | Shipping methods with their costs, enabled payment methods with their fees, and visible bank accounts | `GET /shipping-and-payment` |
| `links` | A list of labelled actions | The screen |
| `testimonials` | Customer quotes: each item's `text`, optional `name` and `rating` (1 to 5 stars) | The screen |

`product_grid.source` uses the storefront API's own query names and values: `categories` (category ids, comma separated; slugs
match nothing), `q`, `brand` (a uuid), `sort_by` (`popularity_order`, `price`, `display_order`, `created_at`), `order` (`asc`, `desc`), `on_sale` and
`availability` (`in_stock`, `out_of_stock`). `limit` is 1 to 48, and the SDK sends it as `page_size` (default 12 here, 24 in the API).

A screen is a template when a block leaves out its target. A `product_detail` with no `product` shows the product the
app opened the screen for, and a `product_grid` with no `source.categories` shows the category the app opened it for. That is how
one `product.json` serves every product. `reviews` and `questions` always show the product the app opened the screen for.

The cart block writes each quantity change to the cart itself. Once the cart accepts it, the renderer calls the app's
cart-change callback with `add_to_cart` or `remove_from_cart`, the cart item and the quantity changed, so the app can pass it
to the scripts bridge.

A `product_grid` with no `source.brand` shows the brand the app opened the screen for (a slug or an id), and one with no
`source.q` searches the query the app opened it with. That is how one `brand.json` serves every brand and one
`products.json` every search. A screen the app keeps mounted reloads its blocks when the app changes any of these.

## Actions

`text`, `image`, banner slides, `links` items and a `product_grid` title row take an `action`:

| `type` | Fields | Does |
| --- | --- | --- |
| `open_product` | `product` (id or slug) | Opens the app's product screen |
| `open_category` | `category` (id or slug) | Opens the app's category screen |
| `open_brand` | `brand` (id or slug) | Opens the app's brand screen |
| `open_screen` | `url` | Loads another screen JSON from an https URL or a path relative to this screen's URL |
| `open_url` | `url` (https), `external` | Opens a web page in an in-app WebView, or the system browser when `external` is true |
| `open_blog` | `post` (slug) | Opens the app's blog post screen |
| `open_page` | `page` (slug) | Opens the app's page screen |
| `open_cart` | none | Opens the native cart |
| `open_checkout` | none | Opens the checkout WebView |
| `add_to_cart` | `product`, `quantity` (default 1) | Adds the product's default variant to the cart |
| `search` | `query` (optional) | Opens search, filled with `query` |

Every URL is `https://`, except an `open_screen` path relative to the screen. So a screen cannot point the app at
`http:`, `file:` or `javascript:`.
The app decides which screen JSON opens for `open_product`, `open_category` and `open_brand`.

## Serving screens

Anything that returns the JSON over https works: a file in the app bundle, a static host (S3, Cloudflare Pages,
GitHub Pages), a CMS or your own builder's API.

- Send `Content-Type: application/json` and a cache header you choose, for example `Cache-Control: max-age=300`.
- Validate before you publish. Every renderer also skips an unknown or invalid block. JS and Flutter log it, and Android
  and iOS list it in the screen's `skipped`.
- Keep store data out of the JSON. Products, prices, stock and categories come live from the storefront API, so a
  screen never goes stale when the merchant edits the catalog.
- Keep secrets and shopper data out of a screen, because anyone with its URL can read it.

## Validate a screen

```bash
uv run --no-project --with jsonschema==4.26.0 python spec/screens/test_screen_schema.py   # the contract's own tests
uv run --no-project --with jsonschema==4.26.0 python -c 'import json,sys,jsonschema; jsonschema.Draft202012Validator(json.load(open(sys.argv[1])), format_checker=jsonschema.FormatChecker()).validate(json.load(open(sys.argv[2])))' \
  spec/screens/screen.v1.schema.json my-screen.json
```

Any JSON Schema 2020-12 validator works. Add `"$schema"` pointing at the schema file to get completion in an editor.

## Changing the contract

- Adding an optional field or a new block or action type is a v1 change. Update the schema, a sample, the tests and
  this page in one PR. An older renderer skips the block it does not know, per the rule above.
- Removing or renaming anything, or making a field required, is v2. It ships as `screen.v2.schema.json` next to v1.
- Every renderer change that adds a block keeps the samples rendering in its package's tests.
