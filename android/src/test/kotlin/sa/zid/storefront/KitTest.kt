package sa.zid.storefront

import org.json.JSONObject
import java.io.File
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertFailsWith
import kotlin.test.assertFalse
import kotlin.test.assertNull
import kotlin.test.assertTrue

class KitTest {
    private val kit = JSONObject(File("../spec/kit/fixtures.json").readText())

    private fun Block.type(): String = when (this) {
        is TextBlock -> "text"
        is ImageBlock -> "image"
        is BannerBlock -> "banner"
        is ProductGridBlock -> "product_grid"
        is CategoryListBlock -> "category_list"
        is BrandListBlock -> "brand_list"
        is ProductDetailBlock -> "product_detail"
        is CartButtonBlock -> "cart_button"
        is CartBlock -> "cart"
        is FeedbackBlock -> kind
        is BlogListBlock -> "blog_list"
        is BlogPostBlock -> "blog_post"
        is PageBlock -> "page"
        is FaqsBlock -> "faqs"
        is ShippingPaymentBlock -> "shipping_payment"
        is LinksBlock -> "links"
        is TestimonialsBlock -> "testimonials"
    }

    @Test
    fun kitPageReturnsEveryBuiltInPageWithTheBlocksTheSharedFixturesPin() {
        val pages = kit.getJSONObject("pages")
        for (name in pages.keys()) {
            val want = pages.getJSONArray(name)
            assertEquals((0 until want.length()).map { want.getString(it) }, kitPage(name).blocks.map { it.type() }, name)
        }
        assertFailsWith<IllegalArgumentException> { kitPage("nope") }
    }

    @Test
    fun htmlTextTurnsApiHtmlIntoTheSamePlainTextInEverySdk() {
        val cases = kit.getJSONArray("html_text")
        for (i in 0 until cases.length()) {
            val row = cases.getJSONObject(i)
            assertEquals(row.getString("text"), htmlText(row.getString("html")), row.getString("html"))
        }
    }

    private fun assertTheme(theme: KitTheme, expected: JSONObject) {
        val colors = expected.getJSONObject("colors")
        assertEquals(colors.keys().asSequence().associateWith { colors.getString(it) }, theme.colors)
        assertEquals(expected.getString("fontFamily"), theme.fontFamily)
        assertEquals(expected.getDouble("radius"), theme.radius, 0.0)
        assertEquals(expected.getInt("cardColumns"), theme.cardColumns)
        assertEquals(expected.getString("cardImageAspectRatio"), theme.cardImageAspectRatio)
        val g = expected.getJSONObject("gifting")
        assertEquals(Gifting(g.getBoolean("cartPage"), g.getBoolean("productPage"), g.getBoolean("addToCartPopup")), theme.gifting)
    }

    @Test
    fun readThemeMapsGrowthSettingsAndFallsBackToDefaults() {
        val theme = kit.getJSONObject("theme")
        assertTheme(readTheme(theme.getJSONObject("template_settings")), theme.getJSONObject("expected"))
        val one = readTheme(JSONObject("""{"settings":{"product_card_columns_mobile":1}}"""))
        assertEquals(1, gridColumns(null, one))
        assertEquals(3, gridColumns(3, one))
        assertTheme(readTheme(JSONObject()), theme.getJSONObject("expected_defaults"))
        assertTheme(readTheme(null), theme.getJSONObject("expected_defaults"))
    }

    @Test
    fun sectionTypeReadsMetaThenTheGrowthFileName() {
        val sections = kit.getJSONArray("sections")
        for (i in 0 until sections.length()) {
            val row = sections.getJSONObject(i)
            val expected = if (row.isNull("type")) null else row.getString("type")
            assertEquals(expected, sectionType(row.getJSONObject("component")))
        }
        assertNull(sectionType(null))
    }

    @Test
    fun sectionRendererOnlyFindsOwnSectionNames() {
        val registry = mapOf("products" to "products")
        assertEquals("products", sectionRenderer(registry, kit.getJSONArray("sections").getJSONObject(0).getJSONObject("component")))
        assertNull(sectionRenderer(registry, JSONObject("""{"template":"sections/toString.jinja"}""")))
    }

    @Test
    fun scriptsBridgeHtmlLoadsStoreScriptsAndNeverCheckoutOrPurchase() {
        val scripts = kit.getJSONObject("scripts")
        val html = scriptsBridgeHtml(scripts.getJSONObject("payload"), scripts.getString("store_uuid"))!!
        assertEquals(scripts.getString("html"), html)
        val contains = scripts.getJSONArray("html_contains")
        for (i in 0 until contains.length()) assertTrue(html.contains(contains.getString(i)), contains.getString(i))
        val excludes = scripts.getJSONArray("html_excludes")
        for (i in 0 until excludes.length()) assertFalse(html.contains(excludes.getString(i)), excludes.getString(i))
        val emptyPayloads = scripts.getJSONArray("empty_payloads")
        for (i in 0 until emptyPayloads.length()) {
            val empty = emptyPayloads.getJSONObject(i)
            assertNull(scriptsBridgeHtml(empty, scripts.getString("store_uuid")), empty.toString())
        }
        assertNull(scriptsBridgeHtml(null, scripts.getString("store_uuid")))
    }

    @Test
    fun scriptsEventCallBuildsThePayloadTheSnippetsExpect() {
        val events = kit.getJSONObject("events")
        val view = scriptsEventCall(ScriptsEvent.PRODUCT_VIEW, events.getJSONObject("product"))
        assertCall(view, events.getJSONObject("product_view"))
        assertEquals(listOf("id", "name", "price", "sku", "category", "position"), keysIn(view))
        val cart = scriptsEventCall(ScriptsEvent.ADD_TO_CART, events.getJSONObject("variant"), 2)
        assertCall(cart, events.getJSONObject("add_to_cart_variant_qty_2"))
        assertEquals(listOf("id", "name", "price", "sku", "category", "position", "quantity"), keysIn(cart))
        assertEquals("removeFromCartEvent", parseCall(scriptsEventCall(ScriptsEvent.REMOVE_FROM_CART, events.getJSONObject("variant"), 2)))
        val unsafe = scriptsEventCall(ScriptsEvent.ADD_TO_CART, JSONObject("""{"id":"1","name":"</script><script>x"}"""))
        assertFalse(unsafe.contains("</script>"))
        assertTrue(unsafe.contains("\\u003c"))
    }

    @Test
    fun urlActionOpensStorePathsAsNativePagesAndOnlyHttpsAsAWebView() {
        val cases = kit.getJSONArray("url_action")
        for (i in 0 until cases.length()) {
            val row = cases.getJSONObject(i)
            val url = if (row.isNull("url")) null else row.getString("url")
            assertEquals(parseAction(row.optJSONObject("action")), urlAction(url), url ?: "null")
        }
    }

    @Test
    fun homeScreenBuildsTheSectionsTheSharedFixturesPin() {
        val homes = kit.getJSONArray("home")
        for (i in 0 until homes.length()) {
            val row = homes.getJSONObject(i)
            val expected = parseScreen(JSONObject().put("version", 1).put("blocks", row.getJSONArray("blocks")).toString())
            assertEquals(expected, homeScreen(row.optJSONObject("template_settings")), row.getString("name"))
        }
        assertEquals(emptyList(), homeScreen(JSONObject()).blocks)
        assertEquals(emptyList(), homeScreen(null).blocks)
    }

    private fun keysIn(js: String): List<String> = Regex("\"(\\w+)\":").findAll(js).map { it.groupValues[1] }.toList()

    private fun parseCall(js: String): String =
        Regex("^window\\.(\\w+) && window\\.\\1\\((.*)\\);$", RegexOption.DOT_MATCHES_ALL).find(js)!!.groupValues[1]

    private fun assertCall(js: String, expected: JSONObject) {
        assertEquals(expected.getString("function"), parseCall(js))
        val arg = JSONObject(Regex("^window\\.(\\w+) && window\\.\\1\\((.*)\\);$", RegexOption.DOT_MATCHES_ALL).find(js)!!.groupValues[2])
        val want = expected.getJSONObject("arg")
        assertEquals(want.keys().asSequence().toSet(), arg.keys().asSequence().toSet())
        for (key in want.keys()) assertEquals(want.get(key), arg.get(key), key)
    }
}
