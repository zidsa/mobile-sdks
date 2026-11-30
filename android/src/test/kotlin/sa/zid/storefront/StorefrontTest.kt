package sa.zid.storefront

import java.util.UUID
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertFailsWith

class StorefrontTest {
    @Test
    fun storeApiBaseTakesAHostOrAUrl() {
        assertEquals("https://demo.zid.store/api/v1", StoreUrls.storeApiBase("demo.zid.store"))
        assertEquals("https://demo.zid.store/api/v1", StoreUrls.storeApiBase(" https://demo.zid.store/products/x "))
        assertFailsWith<IllegalArgumentException> { StoreUrls.storeApiBase("https://") }
    }

    @Test
    fun generatedApiTakesTheStoreBase() {
        assertEquals("https://demo.zid.store/api/v1", sa.zid.storefront.api.apis.BrandsApi(StoreUrls.storeApiBase("demo.zid.store")).baseUrl)
    }

    @Test
    fun vitrinDatesWithoutAnOffsetDecodeAsUTC() {
        val adapter = sa.zid.storefront.api.infrastructure.Serializer.moshi.adapter(java.time.OffsetDateTime::class.java)
        for (s in listOf("2026-11-25T12:38:59", "2026-11-25T12:38:59.123456", "2026-11-25T15:38:59+03:00")) {
            assertEquals(1795610339L, adapter.fromJson("\"$s\"")!!.toEpochSecond(), s)
        }
    }
}

class StoreUrlsTest {
    @Test
    fun loginAndCheckoutUrls() {
        assertEquals("https://demo.zid.store/auth/login?redirect_to=%2F", StoreUrls.loginUrl("demo.zid.store"))
        assertEquals("https://demo.zid.store/checkout", StoreUrls.checkoutUrl("demo.zid.store"))
    }

    @Test
    fun loginDoneDetection() {
        assertEquals(true, StoreUrls.isLoginDone("https://demo.zid.store/account", "demo.zid.store"))
        assertEquals(false, StoreUrls.isLoginDone("https://demo.zid.store/auth/login", "demo.zid.store"))
        assertEquals(false, StoreUrls.isLoginDone("https://evil.example.com/account", "demo.zid.store"))
    }

    @Test
    fun orderCodeFromUrl() {
        assertEquals("ABC123", StoreUrls.orderCodeFromUrl("https://demo.zid.store/order-completed/ABC123/invoice", "demo.zid.store"))
        assertEquals("XYZ", StoreUrls.orderCodeFromUrl("https://demo.zid.store/orders/XYZ/completed", "demo.zid.store"))
        assertEquals(null, StoreUrls.orderCodeFromUrl("https://demo.zid.store/checkout", "demo.zid.store"))
    }

    @Test
    fun localePrefixStripped() {
        assertEquals("ABC", StoreUrls.orderCodeFromUrl("https://demo.zid.store/ar/order-completed/ABC/invoice", "demo.zid.store"))
    }
}

class ScreenParsingTest {
    @Test
    fun parsesValidScreen() {
        val json = """{"version":1,"title":{"en":"Home"},"blocks":[{"type":"text","text":{"en":"Hi"},"style":"title"},{"type":"image","src":"https://example.com/a.png","aspect_ratio":1.5}]}"""
        val s = parseScreen(json)
        assertEquals(1, s!!.version)
        assertEquals(2, s.blocks.size)
    }

    @Test
    fun skipsUnknownBlocks() {
        val json = """{"version":1,"blocks":[{"type":"nope","x":1},{"type":"text","text":"hi"}]}"""
        val s = parseScreen(json)!!
        assertEquals(1, s.blocks.size)
    }

    @Test
    fun rejectsBadVersion() {
        assertEquals(null, parseScreen("""{"version":2,"blocks":[]}"""))
    }

    @Test
    fun parsesProductGridSource() {
        val json = """{"version":1,"blocks":[{"type":"product_grid","title":{"en":"P"},"source":{"categories":"1486524","on_sale":true},"limit":8,"layout":"carousel","columns":3}]}"""
        val b = parseScreen(json)!!.blocks[0] as ProductGridBlock
        assertEquals("1486524", b.source["categories"])
        assertEquals(true, b.source["on_sale"])
        assertEquals(8, b.limit)
        assertEquals("carousel", b.layout)
        assertEquals(3, b.columns)
        assertEquals(null, (parseScreen("""{"version":1,"blocks":[{"type":"product_grid"}]}""")!!.blocks[0] as ProductGridBlock).columns)
        assertEquals(0xFF112233L, hexColor("#123"))
        assertEquals(0x80112233L, hexColor("#11223380"))
    }

    // Recorded from a live store, decoded by the generated client's Moshi as the renderer gets it.
    private fun recorded(name: String): Any? = sa.zid.storefront.api.infrastructure.Serializer.moshi
        .adapter(Any::class.java).fromJson(javaClass.getResource("/$name")!!.readText())

    @Test
    fun productImageReadsTheNestedVitrinImage() {
        @Suppress("UNCHECKED_CAST")
        val p = ((recorded("products.json") as Map<String, Any?>)["results"] as List<Map<String, Any?>>)[0]
        assertEquals(true, productImage(p)?.startsWith("https://img.zid.store/"))
        assertEquals(null, productImage(mapOf("main_image" to null, "images" to emptyList<Any>())))
        fun img(u: String) = mapOf("image" to mapOf("medium" to u))
        assertEquals("https://a/main", productImage(mapOf("main_image" to img("https://a/main"), "images" to listOf(img("https://a/1")))))
        assertEquals("https://a/1", productImage(mapOf("main_image" to null, "images" to listOf(img("https://a/1")))))
    }

    @Test
    fun addToCartSendsTheProductIdTheCartNeeds() {
        assertEquals(Action.AddToCart("3e1f"), addToCart(mapOf("id" to "3e1f", "slug" to "sa0360")))
        assertEquals(null, addToCart(mapOf("slug" to "sa0360")))
    }

    @Test
    fun subCategoriesMatchAnIdOrASlug() {
        @Suppress("UNCHECKED_CAST")
        val cats = recorded("categories.json") as List<Map<String, Any?>>
        assertEquals(listOf("إلكترونيات"), subCategories(cats, "1486524").map { it["slug"] })
        assertEquals(listOf("إلكترونيات"), subCategories(cats, "hello-world").map { it["slug"] })
        assertEquals(emptyList(), subCategories(cats, "999"))
        assertEquals(cats, subCategories(cats, null))
    }

    @Test
    fun categoryIdResolvesASlugAtAnyDepth() {
        @Suppress("UNCHECKED_CAST")
        val cats = recorded("categories.json") as List<Map<String, Any?>>
        assertEquals("1486524", categoryIdOf(cats, "hello-world"))
        assertEquals("1473476", categoryIdOf(cats, "إلكترونيات"))
        assertEquals(null, categoryIdOf(cats, "missing"))
    }

    @Test
    fun parsesLinksAndCartPlacement() {
        val json = """{"version":1,"blocks":[{"type":"links","items":[{"label":{"en":"Search","ar":"بحث"},"action":{"type":"search"}},{"label":{"en":"WhatsApp us"},"action":{"type":"open_url","url":"https://wa.me/966500000000","external":true}},{"label":"no action"},{"action":{"type":"search"}}]},{"type":"cart_button","placement":"floating"}]}"""
        val blocks = parseScreen(json)!!.blocks
        val links = blocks[0] as LinksBlock
        assertEquals(listOf("Search", "WhatsApp us"), links.items.map { it.label.resolve("en") })
        assertEquals(Action.OpenUrl("https://wa.me/966500000000", true), links.items[1].action)
        assertEquals("floating", (blocks[1] as CartButtonBlock).placement)
    }

    @Test
    fun theCategoryListShowsItsIdsFlatAndInThatOrder() {
        val tree = listOf<Map<String, Any?>>(
            mapOf("id" to 1.0, "name" to "Phones", "sub_categories" to listOf(mapOf("id" to 11.0, "name" to "Cases", "sub_categories" to listOf(mapOf("id" to 111.0, "name" to "Clear", "sub_categories" to emptyList<Any>()))))),
            mapOf("id" to 2.0, "name" to "Watches", "sub_categories" to emptyList<Any>()),
            mapOf("id" to 3.0, "name" to "Hidden", "sub_categories" to emptyList<Any>()),
        )
        val s = parseScreen("""{"version":1,"blocks":[{"type":"category_list","title":"Shop","ids":"2,111,11"},{"type":"category_list","ids":"2, 11"}]}""")!!
        val block = s.blocks[0] as CategoryListBlock
        assertEquals(listOf("Shop", "Watches", "Clear", "Cases"), listOf(block.title?.resolve("en")) + categoriesByIds(tree, block.ids!!).map { it["name"] })
        assertEquals(1, s.skipped.size)
    }

    @Test
    fun theTestimonialsBlockShowsTheQuoteTheNameAndTheStars() {
        val s = parseScreen("""{"version":1,"blocks":[
            {"type":"testimonials","title":"Reviews","items":[{"text":"Lovely abaya","name":"Raghad","rating":5},{"text":"ok"},{"text":"ok","rating":3}]},
            {"type":"testimonials","items":[{"text":"ok","rating":0}]},
            {"type":"testimonials","items":[]},
            {"type":"testimonials","items":[{"text":"ok","name":null}]},
            {"type":"testimonials","items":[{"text":"ok","rating":null}]}
        ]}""")!!
        val block = s.blocks[0] as TestimonialsBlock
        assertEquals("Reviews", block.title?.resolve("en"))
        assertEquals(3, block.items.size)
        assertEquals(
            listOf(
                TestimonialRow("Lovely abaya", "Raghad", "★★★★★", "5/5"),
                TestimonialRow("ok", null, "", null),
                TestimonialRow("ok", null, "★★★", "3/5"),
            ),
            testimonialRows(block, "en"),
        )
        assertEquals(4, s.skipped.size)
    }

    @Test
    fun cookieJarRoundTripsThroughTheLambdas() {
        val store = mutableMapOf<String, String>()
        val jar = SharedCookieJar(getCookie = { store[it] }, setCookie = { u, c -> store[u] = c.substringBefore(';') })
        val url = okhttp3.HttpUrl.Builder().scheme("https").host("localhost").build()
        jar.saveFromResponse(url, listOf(okhttp3.Cookie.Builder().name("session").value("abc").hostOnlyDomain("localhost").build()))
        assertEquals(listOf("session=abc"), jar.loadForRequest(url).map { "${it.name}=${it.value}" })
    }

    @Test
    fun productGridRejectsTheRemovedCategoryField() {
        val s = parseScreen("""{"version":1,"blocks":[{"type":"product_grid","source":{"category":"30807"}},{"type":"product_grid","source":{"categories":"winter"}},{"type":"text","text":"ok"}]}""")!!
        assertEquals(1, s.blocks.size)
        assertEquals(2, s.skipped.size)
        assertEquals(true, s.skipped[0].contains("source.categories"))
    }

    @Test
    fun brandListAndOpenBrandFollowTheContract() {
        val json = """{"version":1,"blocks":[
            {"type":"brand_list","layout":"table"},
            {"type":"text","text":"x","action":{"type":"open_brand"}},
            {"type":"product_grid","source":{"brand":"addidas"}},
            {"type":"brand_list","title":{"en":"Brands"},"layout":"carousel","columns":9},
            {"type":"brand_list"},
            {"type":"brand_list","layout":"list","columns":2},
            {"type":"text","text":"x","action":{"type":"open_brand","brand":"addidas"}},
            {"type":"product_grid","source":{"brand":"01a0c8da-3c7d-7a40-83dd-22dd7a3f372d"}}
        ]}"""
        val s = parseScreen(json)!!
        assertEquals(5, s.blocks.size)
        assertEquals(3, s.skipped.size)
        val first = s.blocks[0] as BrandListBlock
        assertEquals("Brands", first.title?.resolve("en"))
        assertEquals("carousel", first.layout)
        assertEquals(4, first.columns)
        assertEquals("grid", (s.blocks[1] as BrandListBlock).layout)
        assertEquals(3, (s.blocks[1] as BrandListBlock).columns)
        assertEquals("list", (s.blocks[2] as BrandListBlock).layout)
        assertEquals(Action.OpenBrand("addidas"), (s.blocks[3] as TextBlock).action)
        assertEquals(UUID.fromString("01a0c8da-3c7d-7a40-83dd-22dd7a3f372d"), (s.blocks[4] as ProductGridBlock).source["brand"].let { uuidOrNull(it as String) })
    }

    @Test
    fun blogPagesAndShippingPaymentFollowTheContract() {
        val bad = parseScreen("""{"version":1,"blocks":[
            {"type":"blog_list","limit":49},
            {"type":"blog_post","post":""},
            {"type":"page","color":"red"},
            {"type":"faqs","limit":3},
            {"type":"shipping_payment","title":"x"},
            {"type":"text","text":"x","action":{"type":"open_blog"}},
            {"type":"text","text":"x","action":{"type":"open_page","page":"a","url":"https://x"}}
        ]}""")!!
        assertEquals(emptyList(), bad.blocks)
        assertEquals(7, bad.skipped.size)
        val good = parseScreen("""{"version":1,"blocks":[
            {"type":"blog_list","limit":12},
            {"type":"blog_post","post":"hello-world"},
            {"type":"page"},
            {"type":"faqs"},
            {"type":"shipping_payment"},
            {"type":"text","text":"x","action":{"type":"open_blog","post":"hello-world"}},
            {"type":"text","text":"x","action":{"type":"open_page","page":"about-us"}}
        ]}""")!!
        assertEquals(emptyList(), good.skipped)
        assertEquals(listOf(
            BlogListBlock(12), BlogPostBlock("hello-world"), PageBlock(), FaqsBlock, ShippingPaymentBlock,
            TextBlock(LocalizedText(mapOf("en" to "x")), action = Action.OpenBlog("hello-world")),
            TextBlock(LocalizedText(mapOf("en" to "x")), action = Action.OpenPage("about-us")),
        ), good.blocks)
        assertEquals(BlogListBlock(), parseScreen("""{"version":1,"blocks":[{"type":"blog_list"}]}""")!!.blocks[0])
    }

    @Test
    fun cartReviewsQuestionsAndOpenCheckoutFollowTheContract() {
        val s = parseScreen("""{"version":1,"blocks":[
            {"type":"cart"},
            {"type":"reviews","limit":3},
            {"type":"questions"},
            {"type":"reviews","limit":49},
            {"type":"questions","limit":0},
            {"type":"text","text":"x","action":{"type":"open_checkout"}}
        ]}""")!!
        assertEquals(listOf(CartBlock, FeedbackBlock("reviews", 3), FeedbackBlock("questions"), TextBlock(LocalizedText(mapOf("en" to "x")), action = Action.OpenCheckout)), s.blocks)
        assertEquals(2, s.skipped.size)
    }

    @Test
    fun cartChangesBecomeTheScriptsEventAndTheQuantityMoved() {
        assertEquals(ScriptsEvent.ADD_TO_CART to 1, cartEvent(2, 3))
        assertEquals(ScriptsEvent.REMOVE_FROM_CART to 3, cartEvent(3, 0))
        assertEquals(null, cartEvent(2, 2))
    }

    @Test
    fun cartItemIdsDecodedAsDoublesKeepTheirIntegerForm() {
        assertEquals("1098834268", cartItemId(1098834268.0))
        assertEquals("abc", cartItemId("abc"))
    }

    @Test
    fun reviewHeadingShowsStarsAndHidesAnonymousNames() {
        assertEquals("★★★★ Sara", reviewHeading(mapOf("rating" to 4.0, "customer" to mapOf("name" to "Sara"))))
        assertEquals("★★★★★", reviewHeading(mapOf("rating" to 5.0, "is_anonymous" to true, "customer" to mapOf("name" to "Hidden"))))
    }

    @Test
    fun brandRefIsAUuidOnlyWhenItLooksLikeOne() {
        val id = "01a0c8da-3c7d-7a40-83dd-22dd7a3f372d"
        assertEquals(java.util.UUID.fromString(id), uuidOrNull(id))
        assertEquals(null, uuidOrNull("addidas"))
        assertEquals(null, uuidOrNull(null))
    }

    // Copies of spec/screens/examples from the contract branch (builder_screen_contract @ f637fbe7).
    @Test
    fun contractExamplesKeepEveryBlock() {
        for ((name, count) in listOf("home.json" to null, "product.json" to 4)) {
            val json = javaClass.getResource("/screens/$name")!!.readText()
            val s = parseScreen(json)!!
            assertEquals(emptyList(), s.skipped, name)
            val raw = org.json.JSONObject(json).getJSONArray("blocks").length()
            assertEquals(count ?: raw, s.blocks.size, name)
        }
    }
}
