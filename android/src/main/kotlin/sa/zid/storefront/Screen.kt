package sa.zid.storefront

import org.json.JSONArray
import org.json.JSONObject
import java.util.UUID

data class LocalizedText(val values: Map<String, String>) {
    fun resolve(lang: String): String =
        values[lang] ?: values["en"] ?: values.values.firstOrNull().orEmpty()
    companion object {
        fun parse(o: Any?): LocalizedText? = when (o) {
            is String -> if (o.isNotEmpty()) LocalizedText(mapOf("en" to o)) else null
            is JSONObject -> {
                val m = mutableMapOf<String, String>()
                val keys = o.keys()
                while (keys.hasNext()) {
                    val k = keys.next()
                    val v = o.optString(k)
                    if (v.isNotEmpty()) m[k] = v
                }
                if (m.isEmpty()) null else LocalizedText(m)
            }
            is Map<*, *> -> parse(JSONObject(o))
            else -> null
        }
    }
}

sealed interface Action {
    data class OpenProduct(val product: String) : Action
    data class OpenCategory(val category: String) : Action
    data class OpenBrand(val brand: String) : Action
    data class OpenScreen(val url: String) : Action
    data class OpenUrl(val url: String, val external: Boolean = false) : Action
    data class OpenBlog(val post: String) : Action
    data class OpenPage(val page: String) : Action
    object OpenCart : Action
    object OpenCheckout : Action
    data class AddToCart(val product: String, val quantity: Int = 1) : Action
    data class Search(val query: String?) : Action
}

fun parseAction(o: JSONObject?): Action? {
    if (o == null) return null
    return when (o.optString("type")) {
        "open_product" -> o.optString("product").takeIf { it.isNotEmpty() }?.let { Action.OpenProduct(it) }
        "open_category" -> o.optString("category").takeIf { it.isNotEmpty() }?.let { Action.OpenCategory(it) }
        "open_brand" -> o.optString("brand").takeIf { it.isNotEmpty() }?.let { Action.OpenBrand(it) }
        "open_screen" -> o.optString("url").takeIf { it.isNotEmpty() }?.let { Action.OpenScreen(it) }
        "open_url" -> o.optString("url").takeIf { it.isNotEmpty() }?.let { Action.OpenUrl(it, o.optBoolean("external", false)) }
        "open_blog" -> if (o.hasOnly("type", "post")) o.optString("post").takeIf { it.isNotEmpty() }?.let { Action.OpenBlog(it) } else null
        "open_page" -> if (o.hasOnly("type", "page")) o.optString("page").takeIf { it.isNotEmpty() }?.let { Action.OpenPage(it) } else null
        "open_cart" -> Action.OpenCart
        "open_checkout" -> Action.OpenCheckout
        "add_to_cart" -> o.optString("product").takeIf { it.isNotEmpty() }?.let { Action.AddToCart(it, o.optInt("quantity", 1).coerceAtLeast(1)) }
        "search" -> Action.Search(o.optString("query").takeIf { it.isNotEmpty() })
        else -> null
    }
}

sealed interface Block
data class TextBlock(val text: LocalizedText, val style: String = "body", val align: String = "start", val action: Action? = null) : Block
data class ImageBlock(val src: String, val alt: LocalizedText? = null, val aspectRatio: Double? = null, val action: Action? = null) : Block
data class BannerSlide(val image: String, val alt: LocalizedText? = null, val title: LocalizedText? = null, val subtitle: LocalizedText? = null, val action: Action? = null)
data class BannerBlock(val slides: List<BannerSlide>, val aspectRatio: Double? = null, val autoplaySeconds: Double? = null) : Block
data class ProductGridBlock(val title: LocalizedText? = null, val source: Map<String, Any?> = emptyMap(), val limit: Int = 12, val layout: String = "grid", val columns: Int? = null, val action: Action? = null) : Block
data class CategoryListBlock(val title: LocalizedText? = null, val parent: String? = null, val layout: String = "grid", val columns: Int = 3, val ids: String? = null) : Block
data class BrandListBlock(val title: LocalizedText? = null, val layout: String = "grid", val columns: Int = 3) : Block
data class ProductDetailBlock(val product: String? = null) : Block
data class CartButtonBlock(val label: LocalizedText? = null, val placement: String = "inline") : Block
object CartBlock : Block
/** [limit] null lists up to 48; set, it is a preview with a See all link. */
data class FeedbackBlock(val kind: String, val limit: Int? = null) : Block
data class BlogListBlock(val limit: Int = 48) : Block
/** [post] null shows the post the screen was opened for. */
data class BlogPostBlock(val post: String? = null) : Block
/** [page] null shows the page the screen was opened for. */
data class PageBlock(val page: String? = null) : Block
object FaqsBlock : Block
object ShippingPaymentBlock : Block
data class LinkItem(val label: LocalizedText, val action: Action)
data class LinksBlock(val title: LocalizedText? = null, val items: List<LinkItem> = emptyList()) : Block
data class TestimonialItem(val text: LocalizedText, val name: LocalizedText? = null, val rating: Int? = null)
data class TestimonialsBlock(val title: LocalizedText? = null, val items: List<TestimonialItem> = emptyList()) : Block

/** [skipped] names each block the renderer dropped and why, so a bad screen is visible to the host. */
data class Screen(val version: Int, val title: LocalizedText? = null, val blocks: List<Block>, val baseUrl: String? = null, val skipped: List<String> = emptyList())

fun parseScreen(json: String, baseUrl: String? = null): Screen? {
    val o = runCatching { JSONObject(json) }.getOrNull() ?: return null
    if (o.optInt("version") != 1) return null
    val arr = o.optJSONArray("blocks") ?: return null
    val blocks = mutableListOf<Block>()
    val skipped = mutableListOf<String>()
    for (i in 0 until arr.length()) {
        val b = arr.optJSONObject(i) ?: continue
        runCatching { parseBlock(b) }
            .onSuccess { if (it != null) blocks.add(it) else skipped.add("blocks[$i] ${b.optString("type")}: unknown type or missing required field") }
            .onFailure { skipped.add("blocks[$i] ${b.optString("type")}: ${it.message}") }
    }
    return Screen(1, LocalizedText.parse(o.opt("title")), blocks, baseUrl, skipped)
}

fun parseBlock(o: JSONObject): Block? = when (o.optString("type")) {
    "text" -> {
        val t = LocalizedText.parse(o.opt("text")) ?: return null
        TextBlock(t, o.optString("style", "body"), o.optString("align", "start"), actionOf(o))
    }
    "image" -> {
        val src = o.optString("src").takeIf { it.startsWith("https://") } ?: return null
        ImageBlock(src, LocalizedText.parse(o.opt("alt")), o.optDouble("aspect_ratio").takeIf { !it.isNaN() && it > 0 }, actionOf(o))
    }
    "banner" -> {
        val slidesArr = o.optJSONArray("slides") ?: return null
        val slides = mutableListOf<BannerSlide>()
        for (i in 0 until slidesArr.length()) {
            val s = slidesArr.optJSONObject(i) ?: continue
            val img = s.optString("image").takeIf { it.startsWith("https://") } ?: continue
            slides.add(BannerSlide(img, LocalizedText.parse(s.opt("alt")), LocalizedText.parse(s.opt("title")), LocalizedText.parse(s.opt("subtitle")), actionOf(s)))
        }
        if (slides.isEmpty()) null else BannerBlock(slides, o.optDouble("aspect_ratio").takeIf { !it.isNaN() && it > 0 }, o.optDouble("autoplay_seconds").takeIf { !it.isNaN() && it > 0 })
    }
    "product_grid" -> {
        val srcObj = o.optJSONObject("source")
        val src = mutableMapOf<String, Any?>()
        if (srcObj != null) {
            val keys = srcObj.keys()
            while (keys.hasNext()) {
                val k = keys.next()
                src[k] = srcObj.opt(k)
            }
        }
        require(!src.containsKey("category")) { "source.category was removed from the contract, use source.categories (category ids)" }
        src["categories"]?.let { require(it is String && CATEGORY_IDS.matches(it)) { "source.categories must be comma-separated category ids" } }
        src["brand"]?.let { require(it is String && UUID_RE.matches(it)) { "source.brand must be a brand id" } }
        ProductGridBlock(LocalizedText.parse(o.opt("title")), src, o.optInt("limit", 12).coerceIn(1, 48), o.optString("layout", "grid"), if (o.has("columns")) o.optInt("columns", 2).coerceIn(1, 4) else null, actionOf(o))
    }
    "category_list" -> CategoryListBlock(
        LocalizedText.parse(o.opt("title")),
        o.optString("parent").takeIf { it.isNotEmpty() },
        o.optString("layout", "grid"),
        o.optInt("columns", 3).coerceIn(1, 4),
        o.optString("ids").takeIf { it.isNotEmpty() }?.also { require(CATEGORY_IDS.matches(it)) { "ids must be comma-separated category ids" } },
    )
    "brand_list" -> {
        val layout = o.optString("layout", "grid")
        require(layout in setOf("grid", "carousel", "list")) { "brand_list.layout must be grid, carousel or list" }
        BrandListBlock(LocalizedText.parse(o.opt("title")), layout, o.optInt("columns", 3).coerceIn(1, 4))
    }
    "product_detail" -> ProductDetailBlock(o.optString("product").takeIf { it.isNotEmpty() })
    "cart_button" -> CartButtonBlock(LocalizedText.parse(o.opt("label")), o.optString("placement", "inline"))
    "cart" -> CartBlock
    "reviews", "questions" -> FeedbackBlock(o.optString("type"), if (o.has("limit")) o.optInt("limit").also { require(it in 1..48) { "limit must be 1 to 48" } } else null)
    "blog_list" -> {
        require(o.hasOnly("type", "limit")) { "unknown field" }
        BlogListBlock(if (o.has("limit")) o.optInt("limit").also { require(it in 1..48) { "limit must be 1 to 48" } } else 48)
    }
    "blog_post" -> {
        require(o.hasOnly("type", "post")) { "unknown field" }
        BlogPostBlock(refOf(o, "post"))
    }
    "page" -> {
        require(o.hasOnly("type", "page")) { "unknown field" }
        PageBlock(refOf(o, "page"))
    }
    "faqs" -> {
        require(o.hasOnly("type")) { "unknown field" }
        FaqsBlock
    }
    "shipping_payment" -> {
        require(o.hasOnly("type")) { "unknown field" }
        ShippingPaymentBlock
    }
    "links" -> {
        val arr = o.optJSONArray("items") ?: JSONArray()
        val items = mutableListOf<LinkItem>()
        for (i in 0 until arr.length()) {
            val s = arr.optJSONObject(i) ?: continue
            val label = LocalizedText.parse(s.opt("label")) ?: continue
            val action = parseAction(s.optJSONObject("action")) ?: continue
            items.add(LinkItem(label, action))
        }
        if (items.isEmpty()) null else LinksBlock(LocalizedText.parse(o.opt("title")), items)
    }
    "testimonials" -> {
        require(o.hasOnly("type", "title", "items")) { "unknown field" }
        val arr = o.optJSONArray("items") ?: return null
        val items = (0 until arr.length()).map { i ->
            val item = arr.optJSONObject(i) ?: throw IllegalArgumentException("items[$i] must be an object")
            require(item.hasOnly("text", "name", "rating")) { "items[$i] has an unknown field" }
            val rating = if (item.has("rating")) {
                val v = item.opt("rating")
                require(v is Number && v.toDouble() % 1.0 == 0.0 && v.toInt() in 1..5) { "items[$i].rating must be an integer 1 to 5" }
                v.toInt()
            } else null
            TestimonialItem(
                LocalizedText.parse(item.opt("text")) ?: throw IllegalArgumentException("items[$i].text must be text"),
                if (item.has("name")) LocalizedText.parse(item.opt("name")) ?: throw IllegalArgumentException("items[$i].name must be text") else null,
                rating,
            )
        }
        if (items.isEmpty()) null else TestimonialsBlock(LocalizedText.parse(o.opt("title")), items)
    }
    else -> null
}

private fun actionOf(o: JSONObject): Action? {
    val action = parseAction(o.optJSONObject("action"))
    require(!o.has("action") || action != null) { "action is invalid" }
    return action
}

private fun JSONObject.hasOnly(vararg allowed: String): Boolean = keys().asSequence().all { it in allowed }

private fun refOf(o: JSONObject, key: String): String? =
    if (o.has(key)) o.optString(key).also { require(it.isNotEmpty()) { "$key must be a ref" } } else null

/** Vitrin nests the URL one level down: main_image.image.medium and images[i].image.medium. */
internal fun mediumUrl(image: Any?): String? = ((image as? Map<*, *>)?.get("image") as? Map<*, *>)?.get("medium")?.toString()

internal fun productImage(p: Map<*, *>): String? = mediumUrl(p["main_image"]) ?: (p["images"] as? List<*>)?.firstNotNullOfOrNull(::mediumUrl)

/** Moshi decodes the cart item's numeric id as a Double, whose toString() is 1.098834268E9 and the cart rejects. */
internal fun cartItemId(id: Any?): String = (id as? Number)?.toLong()?.toString() ?: id.toString()

internal fun cartEvent(before: Int, after: Int): Pair<ScriptsEvent, Int>? = when {
    after > before -> ScriptsEvent.ADD_TO_CART to after - before
    after < before -> ScriptsEvent.REMOVE_FROM_CART to before - after
    else -> null
}

internal fun reviewHeading(r: Map<*, *>): String {
    val name = if (r["is_anonymous"] == true) "" else ((r["customer"] as? Map<*, *>)?.get("name")?.toString().orEmpty())
    return "${"★".repeat((r["rating"] as? Number)?.toDouble()?.let(Math::round)?.toInt() ?: 0)} $name".trim()
}

internal fun addToCart(p: Map<*, *>): Action? = p["id"]?.toString()?.let { Action.AddToCart(it) }

internal data class TestimonialRow(val text: String, val name: String?, val stars: String, val ratingLabel: String?)

internal fun testimonialRows(block: TestimonialsBlock, lang: String): List<TestimonialRow> = block.items.map {
    TestimonialRow(
        it.text.resolve(lang),
        it.name?.resolve(lang),
        "★".repeat(it.rating ?: 0),
        it.rating?.let { r -> "$r/5" },
    )
}

/** A ref is an id or a slug; Moshi decodes a JSON integer read as Any into a Double (1486524.0). */
internal fun refMatches(o: Map<*, *>, ref: String): Boolean =
    (o["id"] as? Number)?.toLong()?.toString() == ref || o["slug"]?.toString() == ref

private val UUID_RE = Regex("^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$", RegexOption.IGNORE_CASE)
private val CATEGORY_IDS = Regex("^[0-9]+(,[0-9]+)*$")

/** The products API filters `brand` by UUID only; every other ref is a brand slug to resolve first. */
internal fun uuidOrNull(ref: String?): UUID? = ref?.takeIf(UUID_RE::matches)?.let(UUID::fromString)

/** The products API filters `categories` by id only, while open_category may name a category by slug. */
internal fun categoryIdOf(categories: List<Map<String, Any?>>, ref: String): String? =
    categories.firstNotNullOfOrNull { c ->
        if (refMatches(c, ref)) (c["id"] as? Number)?.toLong()?.toString()
        else categoryIdOf((c["sub_categories"] as? List<*>).orEmpty().filterIsInstance<Map<String, Any?>>(), ref)
    }

internal fun subCategories(categories: List<Map<String, Any?>>, parent: String?): List<Map<String, Any?>> =
    if (parent == null) categories
    else (categories.find { refMatches(it, parent) }?.get("sub_categories") as? List<*>)?.filterIsInstance<Map<String, Any?>>() ?: emptyList()

internal fun categoriesByIds(categories: List<Map<String, Any?>>, ids: String): List<Map<String, Any?>> {
    val flat = mutableListOf<Map<String, Any?>>()
    fun walk(cs: List<Map<String, Any?>>) {
        for (c in cs) {
            flat.add(c)
            walk((c["sub_categories"] as? List<*>).orEmpty().filterIsInstance<Map<String, Any?>>())
        }
    }
    walk(categories)
    return ids.split(',').mapNotNull { id -> flat.find { (it["id"] as? Number)?.toLong()?.toString() == id || it["id"] == id } }
}
