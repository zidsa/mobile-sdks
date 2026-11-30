package sa.zid.storefront

import org.json.JSONArray
import org.json.JSONObject

data class Gifting(val cartPage: Boolean, val productPage: Boolean, val addToCartPopup: Boolean)

internal fun hexColor(css: String): Long? {
    val h = css.removePrefix("#").let { if (it.length <= 4) it.map { c -> "$c$c" }.joinToString("") else it }
    return when (h.length) {
        6 -> h.toLongOrNull(16)?.or(0xFF000000L)
        8 -> h.toLongOrNull(16)?.let { (it ushr 8) or ((it and 0xFF) shl 24) }
        else -> null
    }
}

data class KitTheme(
    val colors: Map<String, String>,
    val fontFamily: String,
    val radius: Double,
    val cardColumns: Int,
    val cardImageAspectRatio: String,
    val gifting: Gifting,
)

private val COLOR_DEFAULTS = linkedMapOf(
    "primary" to "#0B0A09", "primaryForeground" to "#FFFFFF", "secondary" to "#F6F5F4", "accent" to "#A89C90",
    "background" to "#FFFFFF", "foreground" to "#0B0A09", "muted" to "#545352", "border" to "#B5B5B5", "input" to "#545352", "ring" to "#0B0A09",
)
private val HEX = Regex("^#[0-9a-f]{3,8}$", RegexOption.IGNORE_CASE)
private val UPPER = Regex("[A-Z]")

private fun JSONObject.value(key: String): Any? = opt(key).takeUnless { it == null || it == JSONObject.NULL }
private fun snake(camel: String) = camel.replace(UPPER) { "_${it.value.lowercase()}" }

private fun jsNumber(v: Any?): Double? = when (v) {
    is Number -> v.toDouble()
    is String -> v.trim().let { if (it.isEmpty()) 0.0 else it.toDoubleOrNull() }
    is Boolean -> if (v) 1.0 else 0.0
    else -> null
}

private fun truthy(v: Any?): Boolean = when (v) {
    null, JSONObject.NULL -> false
    is String -> v.isNotEmpty()
    is Number -> !v.toDouble().isNaN() && v.toDouble() != 0.0
    is Boolean -> v
    else -> true
}

private fun flag(v: Any?, fallback: Boolean): Boolean = when (v) {
    is Boolean -> v
    is Number -> if (v.toDouble() == 1.0) true else if (v.toDouble() == 0.0) false else fallback
    is String -> if (v == "true" || v == "1") true else if (v == "false" || v == "0") false else fallback
    else -> fallback
}

/** A built-in page (`spec/kit/pages`) as a parsed screen. */
fun kitPage(name: String): Screen {
    val json = KIT_PAGES[name] ?: throw IllegalArgumentException("screen: unknown kit page $name")
    return requireNotNull(parseScreen(json)) { "screen: kit page $name is invalid" }
}

private val HTML_BLOCK_TAG = Regex("</?(?:p|div|li|ul|ol|h[1-6]|tr|table|blockquote)\\b[^>]*>|<br\\b[^>]*>", RegexOption.IGNORE_CASE)
private val HTML_TAG = Regex("<[^>]*>")
private val SPACES = Regex("\\s+")
private val HTML_ENTITIES = listOf("&nbsp;" to " ", "&lt;" to "<", "&gt;" to ">", "&quot;" to "\"", "&#39;" to "'", "&amp;" to "&")

/** API HTML as plain text: block tags become line breaks, other tags are dropped, the common entities decoded. */
fun htmlText(html: String): String {
    val decoded = HTML_ENTITIES.fold(html.replace(SPACES, " ").replace(HTML_BLOCK_TAG, "\n").replace(HTML_TAG, "")) { s, (entity, ch) -> s.replace(entity, ch) }
    return decoded.split("\n").map { it.replace(SPACES, " ").trim() }.filter { it.isNotEmpty() }.joinToString("\n")
}

/** Theme from a `GET /template-settings` response. Keys and defaults are Growth's layout.schema.json. */
fun readTheme(templateSettings: JSONObject?): KitTheme {
    val s = templateSettings?.optJSONObject("settings") ?: JSONObject()
    val colors = COLOR_DEFAULTS.toMutableMap()
    for (key in COLOR_DEFAULTS.keys) {
        val v = s.opt("theme_${snake(key)}") as? String
        if (v != null && HEX.matches(v)) colors[key] = v
    }
    val radius = jsNumber(s.opt("theme_radius"))
    val columns = jsNumber(s.opt("product_card_columns_mobile"))
    val ratio = s.opt("product_card_image_aspect_ratio") as? String
    val font = s.opt("font_family") as? String
    return KitTheme(
        colors = colors,
        fontFamily = if (!font.isNullOrEmpty()) font.replace("+", " ") else "IBM Plex Sans Arabic",
        radius = if (s.value("theme_radius") != null && radius != null && radius.isFinite() && radius >= 0) radius else 4.0,
        cardColumns = if (columns == 1.0 || columns == 2.0) columns.toInt() else 2,
        cardImageAspectRatio = if (ratio == "portrait" || ratio == "square" || ratio == "adapt") ratio else "adapt",
        gifting = Gifting(
            flag(s.opt("gifting_cart_page"), true),
            flag(s.opt("gifting_product_page"), true),
            flag(s.opt("gifting_add_to_cart_popup"), true),
        ),
    )
}

/** A template-settings component's section type: `meta.type`, else the Growth section file name. */
fun sectionType(component: JSONObject?): String? {
    val meta = component?.optJSONObject("meta")
    val type = meta?.opt("type") as? String
    if (!type.isNullOrEmpty()) return type
    val template = component?.opt("template") as? String ?: return null
    return template.substringAfterLast('/').removeSuffix(".jinja").ifEmpty { null }
}

fun <R> sectionRenderer(registry: Map<String, R>, component: JSONObject?): R? =
    sectionType(component)?.let(registry::get)

// The events native pages forward. Checkout start and purchase are left out on purpose: the checkout page runs its own.
enum class ScriptsEvent(val key: String, val fn: String, val param: String) {
    PRODUCT_VIEW("product_details_event", "productDetailsEvent", "productViewd"),
    ADD_TO_CART("add_to_cart_event", "addToCartEvent", "productCart"),
    REMOVE_FROM_CART("remove_from_cart_event", "removeFromCartEvent", "productCart"),
}

private fun strings(arr: JSONArray?): List<String> =
    arr?.let { a -> (0 until a.length()).mapNotNull { a.opt(it) as? String }.filter { it.isNotEmpty() } }.orEmpty()

private fun attr(v: String) = v.replace("&", "&amp;").replace("\"", "&quot;").replace("<", "&lt;")

// Vitrin prints the version with Python's str(): the API sends the decimal column as 2.0, and the web URL says `?v=2.0`.
private fun version(v: Any?): String = when (v) {
    is Number -> v.toDouble().let { d -> if (d % 1.0 == 0.0 && d.isFinite()) "${d.toLong()}.0" else d.toString() }
    is String -> v
    else -> ""
}

private val PIXELS = listOf("snapchat_pixel" to "SNAP_PIXEL_ID", "facebook_pixel" to "FB_PIXEL_ID", "tiktok_pixel" to "TIKTOK_PIXEL_ID", "openai_pixel" to "OPENAI_PIXEL_ID")

/**
 * The bridge page built from a `GET /scripts` response, the way Vitrin's head_scripts.jinja renders it.
 * Null when the store has nothing the bridge would run, so no WebView is ever created.
 */
fun scriptsBridgeHtml(scripts: JSONObject?, storeUuid: String): String? {
    val payload = scripts ?: JSONObject()
    val bundle = payload.optJSONObject("app_scripts_bundle")?.optJSONObject("scripts") ?: JSONObject()
    val params = payload.optJSONObject("app_scripts_bundle")?.optJSONObject("params") ?: JSONObject()
    val external = payload.optJSONArray("external_scripts")?.let { arr ->
        (0 until arr.length()).mapNotNull { arr.optJSONObject(it) }
            .filter { (it.opt("url") as? String)?.isNotEmpty() == true }
            .map { s ->
                "<script async src=\"${attr("${s.opt("url")}?v=${version(s.opt("version"))}&store=$storeUuid&vitrin=true")}\"></script>"
            }
    }.orEmpty()
    val head = strings(bundle.optJSONArray("global_head_script")) + strings(bundle.optJSONArray("head"))
    val handlers = ScriptsEvent.entries.mapNotNull { e ->
        val snippets = strings(bundle.optJSONArray(e.key))
        if (snippets.isEmpty()) null else "window.${e.fn} = function ${e.fn}(${e.param}) {\n${snippets.joinToString("\n")}\n};"
    }
    if (external.isEmpty() && head.isEmpty() && handlers.isEmpty()) return null
    val events = if (handlers.isEmpty()) "" else "<script>\n${handlers.joinToString("\n")}\n</script>"
    // The globals Vitrin's head_scripts.jinja sets before the snippets run. shortcut: no customer and no ScCid reach the bridge, so snippets see a guest with no click id; pass them in when the app has a login.
    val pixels = PIXELS.mapNotNull { (param, global) -> (params.opt(param) as? String)?.takeIf { it.isNotEmpty() }?.let { "window.$global = ${quote(it)};" } }
    val preamble = "<script>window.vitrin = true;window.customerLazyLoadingStores = true;window.ScCid = null;window.store_uuid = ${quote(storeUuid)};window.customerAsync = Promise.resolve(null);${pixels.joinToString("")}</script>"
    return "<!doctype html><html><head><meta charset=\"utf-8\">$preamble${external.joinToString("")}${head.joinToString("\n")}$events</head><body></body></html>"
}

private fun jsonValue(v: Any?): String = when (v) {
    null, JSONObject.NULL -> "null"
    is String -> quote(v)
    is Number -> runCatching { JSONObject.numberToString(v) }.getOrDefault(v.toString())
    is Boolean -> v.toString()
    else -> quote(v.toString())
}

private fun quote(s: String): String = buildString {
    append('"')
    for (ch in s) when (ch) {
        '"' -> append("\\\"")
        '\\' -> append("\\\\")
        '\n' -> append("\\n")
        '\r' -> append("\\r")
        '\t' -> append("\\t")
        '\b' -> append("\\b")
        '\u000C' -> append("\\f")
        '<' -> append("\\u003c") // `<` escaped so a product name can never close the script it is injected into.
        else -> if (ch < ' ') append("\\u%04x".format(ch.code)) else append(ch)
    }
    append('"')
}

private fun JSONObject.firstTruthy(vararg keys: String): Any? = keys.firstNotNullOfOrNull { opt(it).takeIf(::truthy) }

private fun firstCategory(product: JSONObject): Any? {
    val c = product.optJSONArray("categories")?.takeIf { it.length() > 0 }?.optJSONObject(0) ?: product.optJSONObject("category")
    return c?.let { it.opt("name").takeIf(::truthy) ?: it.opt("title").takeIf(::truthy) }
}

private fun dashed(id: Any?): Any? {
    val s = id?.takeUnless { it == JSONObject.NULL || it == "" }?.toString() ?: return JSONObject.NULL
    return if (s.length == 32) "${s.substring(0, 8)}-${s.substring(8, 12)}-${s.substring(12, 16)}-${s.substring(16, 20)}-${s.substring(20)}" else s
}

/** The JavaScript that sends one native event to the matching store snippet, with Vitrin's payload shape. */
fun scriptsEventCall(event: ScriptsEvent, product: JSONObject, quantity: Int = 1): String {
    val view = event == ScriptsEvent.PRODUCT_VIEW
    val idKeys = if (view) arrayOf("parent_id", "id") else arrayOf("parent_id", "product_id", "id")
    val fields = linkedMapOf<String, Any?>(
        "id" to dashed(product.firstTruthy(*idKeys)),
        "name" to (product.opt("name") as? String)?.take(50),
        "price" to (if (view) product.value("sale_price") ?: product.value("price") else product.value("price")),
        "sku" to product.value("sku"),
        "category" to firstCategory(product),
        "position" to product.value("display_order"),
    )
    if (!view) fields["quantity"] = quantity
    val json = fields.entries.joinToString(",", "{", "}") { (k, v) -> "\"$k\":${jsonValue(v)}" }
    return "window.${event.fn} && window.${event.fn}($json);"
}

private val HTTPS = Regex("^https://\\S+$")
private val DIGITS = Regex("^\\d+$")

private fun str(v: Any?): String? = (v as? String)?.trim()?.takeIf { it.isNotEmpty() }

private fun https(vararg vs: Any?): String? = vs.mapNotNull(::str).firstOrNull { HTTPS.matches(it) }

private fun orElse(vararg vs: Any?): Any? = vs.firstOrNull { it != null && it != JSONObject.NULL }

private fun idString(v: Any?): String? = when (v) {
    null, JSONObject.NULL -> null
    is Number -> if (v.toDouble() % 1.0 == 0.0) v.toLong().toString() else v.toString()
    else -> v.toString()
}

private fun list(v: JSONArray?): List<JSONObject> = v?.let { a -> (0 until a.length()).mapNotNull { a.optJSONObject(it) } }.orEmpty()

private fun text(v: Any?): LocalizedText? = str(v)?.let { LocalizedText(mapOf("en" to it)) }

private fun title(v: Any?): List<Block> = listOfNotNull(text(v)?.let { TextBlock(it, "title") })

/** A storefront link from template settings as a screen action: store paths open native pages, https opens a WebView. */
fun urlAction(url: String?): Action? {
    val u = url?.trim() ?: return null
    if (HTTPS.matches(u)) return Action.OpenUrl(u)
    if (!u.startsWith("/")) return null
    val parts = u.split('?', '#')[0].split('/').filter { it.isNotEmpty() }
    val section = parts.getOrNull(0)
    val ref = parts.getOrNull(1)
    if (section == "cart" && ref == null) return Action.OpenCart
    if (section == "products" && ref == null) return Action.OpenScreen("products")
    if (ref == null) return null
    return when (section) {
        "products" -> Action.OpenProduct(ref)
        "categories" -> Action.OpenCategory(ref)
        "brands" -> Action.OpenBrand(ref)
        "blogs" -> Action.OpenBlog(ref)
        "pages" -> Action.OpenPage(ref)
        else -> null
    }
}

private fun slideBlocks(items: List<JSONObject>, autoplay: Double? = null): List<Block> {
    val withImage = items.filter { https(it.opt("background_image_mobile"), it.opt("background_image")) != null }
    val banner = if (withImage.isEmpty()) emptyList() else listOf(
        BannerBlock(withImage.map { i ->
            BannerSlide(
                image = https(i.opt("background_image_mobile"), i.opt("background_image"))!!,
                title = text(str(orElse(i.opt("heading"), i.opt("title")))),
                subtitle = text(i.opt("description")),
                action = urlAction(str(i.opt("button_url"))),
            )
        }, autoplaySeconds = autoplay),
    )
    val plain = items.filterNot { it in withImage }.flatMap { i ->
        val action = urlAction(str(i.opt("button_url")))
        title(orElse(i.opt("heading"), i.opt("title"))) +
            listOfNotNull(text(i.opt("description"))?.let { TextBlock(it) }) +
            listOfNotNull(action?.let { a -> str(i.opt("button_text"))?.let { LinksBlock(items = listOf(LinkItem(text(it)!!, a))) } })
    }
    return banner + plain
}

private fun carousel(s: JSONObject): List<Block> {
    val delay = jsNumber(s.opt("autoplay_delay"))
    val autoplay = if (flag(s.opt("autoplay_enabled"), false) && delay != null && delay > 0) delay / 1000 else null
    return slideBlocks(list(s.optJSONArray("slides")), autoplay)
}

private fun products(s: JSONObject): List<Block> {
    val p = s.optJSONObject("products") ?: JSONObject()
    val url = str(p.opt("url")) ?: ""
    val category = Regex("^/categories/(\\d+)(/|$)").find(url.substringBefore('?'))?.groupValues?.get(1)
    if (category == null && url.substringBefore('?') != "/products") return emptyList()
    val query = url.substringAfter('?', "")
    val sort = Regex("(?:^|&)sort_by=([^&]*)").find(query)?.groupValues?.get(1).orEmpty()
    val sortBy = sort.removePrefix("-")
    val size = jsNumber(p.opt("page_size"))
    val source = buildMap {
        category?.let { put("categories", it) }
        if (sortBy in SORTS) {
            put("sort_by", sortBy)
            put("order", if (sort.startsWith("-")) "desc" else "asc")
        }
    }
    return listOf(ProductGridBlock(
        title = text(s.opt("title")),
        source = source,
        limit = if (size != null && size % 1.0 == 0.0 && size > 0) minOf(size.toInt(), 48) else 12,
        layout = if (s.opt("layout") == "carousel") "carousel" else "grid",
        columns = if (s.opt("layout") == "list") 1 else null,
        action = if (flag(s.opt("display_more"), false)) urlAction(url) else null,
    ))
}

private fun categories(s: JSONObject): List<Block> {
    val ids = list(s.optJSONArray("categories")).mapNotNull { i ->
        idString((i.opt("category") as? JSONObject)?.opt("id") ?: i.opt("category"))
    }.filter(DIGITS::matches)
    return if (ids.isEmpty()) emptyList() else listOf(CategoryListBlock(text(s.opt("title")), ids = ids.joinToString(",")))
}

private fun testimonials(s: JSONObject): List<Block> {
    val items = list(s.optJSONArray("testimonials")).mapNotNull { i ->
        val body = text(i.opt("text")) ?: return@mapNotNull null
        val rating = (i.opt("rating") as? Number)?.takeIf { it.toDouble() % 1.0 == 0.0 && it.toInt() in 1..5 }?.toInt()
        TestimonialItem(body, text(i.opt("name")), rating)
    }
    return if (items.isEmpty()) emptyList() else listOf(TestimonialsBlock(text(s.opt("title")), items))
}

private fun gallery(s: JSONObject): List<Block> {
    val items = list(s.optJSONArray("gallery")).filter { https(it.opt("src_mobile"), it.opt("src")) != null }
    if (items.isEmpty()) return emptyList()
    return title(s.opt("title")) + BannerBlock(items.map { i ->
        BannerSlide(
            image = https(i.opt("src_mobile"), i.opt("src"))!!,
            alt = text(i.opt("alt")),
            title = text(i.opt("image_title")),
            action = urlAction(str(i.opt("primary_button_url"))),
        )
    })
}

private fun partners(s: JSONObject): List<Block> {
    val items = list(s.optJSONArray("store_partners")).filter { https(it.opt("image_mobile"), it.opt("image")) != null }
    if (items.isEmpty()) return emptyList()
    return title(s.opt("title")) + BannerBlock(items.map { i ->
        BannerSlide(image = https(i.opt("image_mobile"), i.opt("image"))!!, alt = text(i.opt("name")), action = urlAction(str(i.opt("url"))))
    })
}

private fun benefits(s: JSONObject): List<Block> = list(s.optJSONArray("store_features")).flatMap { i ->
    val image = https(i.opt("image_mobile"), i.opt("image"))
    listOfNotNull(
        image?.let { ImageBlock(it, text(i.opt("title"))) },
        text(i.opt("title"))?.let { TextBlock(it, "subtitle") },
        text(i.opt("description"))?.let { TextBlock(it) },
    )
}

private fun video(s: JSONObject): List<Block> {
    val url = https(s.opt("video")) ?: return emptyList()
    val poster = https(s.opt("poster_image"))
    val heading = text(s.opt("title"))
    return when {
        poster != null -> title(s.opt("title")) + ImageBlock(poster, heading, action = Action.OpenUrl(url))
        heading != null -> listOf(TextBlock(heading, "title", action = Action.OpenUrl(url)))
        else -> emptyList()
    }
}

private val SORTS = listOf("popularity_order", "price", "display_order", "created_at")

private val SECTIONS: Map<String, (JSONObject) -> List<Block>> = mapOf(
    "hero" to { s -> slideBlocks(listOf(s)) },
    "carousel" to ::carousel,
    "countdown" to { s -> slideBlocks(listOf(s)) },
    "call-to-action" to { s -> slideBlocks(listOf(s)) },
    "gallery" to ::gallery,
    "partners" to ::partners,
    "benefits" to ::benefits,
    "products" to ::products,
    "categories" to ::categories,
    "testimonials" to ::testimonials,
    "video" to ::video,
    // meta.type aliases seen on published Growth home pages: carousel and hero as slider, benefits as feature.
    "slider" to { s -> if (s.optJSONArray("slides") != null) carousel(s) else slideBlocks(listOf(s)) },
    "feature" to ::benefits,
)

/** The home page from `GET /template-settings?template=home`: each shown section becomes blocks, unknown or empty ones are skipped. */
fun homeScreen(templateSettings: JSONObject?): Screen {
    val components = templateSettings?.optJSONArray("components") ?: JSONArray()
    val blocks = mutableListOf<Block>()
    for (i in 0 until components.length()) {
        val c = components.optJSONObject(i) ?: continue
        if (!flag(c.opt("display"), true)) continue
        sectionRenderer(SECTIONS, c)?.invoke(c.optJSONObject("settings") ?: JSONObject())?.let(blocks::addAll)
    }
    return Screen(1, blocks = blocks)
}
