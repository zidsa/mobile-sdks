package sa.zid.storefront

import kotlin.test.Test
import kotlin.test.assertEquals
import sa.zid.storefront.api.apis.StorefrontApi
import sa.zid.storefront.api.infrastructure.Serializer
import sa.zid.storefront.api.models.BlogPost
import sa.zid.storefront.api.models.Page
import sa.zid.storefront.api.models.PaginatedBlogCategories
import sa.zid.storefront.api.models.PaginatedBlogPosts

class ContentTest {
    private fun <T> decode(json: String, type: Class<T>): T = Serializer.moshi.adapter(type).fromJson(json)!!

    @Test
    fun theBlogsBlockListsTheCategoryFiltersThenThePosts() {
        val categories = decode(CATEGORIES, PaginatedBlogCategories::class.java).results.orEmpty()
        val posts = decode(POSTS, PaginatedBlogPosts::class.java).results.orEmpty()
        assertEquals(
            listOf("All Posts", "News", "Zid in Saudi", "A short look."),
            categories.map { it.name } + posts.flatMap { listOfNotNull(it.title, it.snippet) },
        )
        assertEquals("https://img.zid.store/large/c1", coverUri(posts[0].cover?.image))
        assertEquals("zid-in-saudi", posts[0].slug)
        assertEquals(Action.OpenBlog("zid-in-saudi"), posts[0].slug?.let { Action.OpenBlog(it) })
    }

    @Test
    fun theCategoryFilterIsThePostsCategoryQuery() {
        val api = StorefrontApi("https://demo.zid.store/api/v1")
        assertEquals("/blogs-categories", api.listBlogCategoriesRequestConfig(1, 24).path)
        val news = api.listBlogsPostsRequestConfig(1, 48, "news", null, null)
        assertEquals("/blogs-posts", news.path)
        assertEquals(mapOf("page" to listOf("1"), "page_size" to listOf("48"), "category" to listOf("news")), news.query)
        assertEquals(mapOf("page" to listOf("1"), "page_size" to listOf("48")), api.listBlogsPostsRequestConfig(1, 48, null, null, null).query)
    }

    @Test
    fun theBlogPageShowsThePostCoverTitleAndContentAsText() {
        val post = decode(BLOG, BlogPost::class.java)
        assertEquals("https://img.zid.store/large/c1", coverUri(post.cover?.image))
        assertEquals(listOf("Zid in Saudi", "First & best\nSecond"), listOf(post.title, htmlText(post.content.orEmpty())))
    }

    @Test
    fun thePageBlockAndTheFaqsPageShowTheirContentAsText() {
        val page = decode(ABOUT, Page::class.java)
        assertEquals(listOf("About us", "Who\nWe sell coffee."), listOf(page.title, htmlText(page.content as String)))
        val faqs = decode(FAQS, Page::class.java)
        val items = (faqs.content as List<*>).filterIsInstance<Map<*, *>>()
        assertEquals(
            listOf("Refunds?", "Within 14 days\n. 5 work days", "Shipping?", "3 days"),
            items.flatMap { listOf(it["question"].toString(), htmlText(it["answer"].toString())) },
        )
    }

    @Test
    fun theShippingAndPaymentBlockListsCostsEnabledPaymentsAndVisibleBanks() {
        @Suppress("UNCHECKED_CAST")
        val data = decode(PAYMENT, Any::class.java) as Map<*, *>
        assertEquals(
            listOf(
                "Shipping", "SMSA", "Starting from 21 SAR", "To 105 SAR", "Cash on delivery 0 SAR", "Store Courier", "10 SAR",
                "Payment", "Cash on Delivery", "اس تي سي باي", "5.00 SAR",
                "Bank accounts", "Test Bank", "Coffee Co", "111", "SA00 0000",
            ),
            shippingPaymentRows(data, "ar").map { it.text },
        )
        assertEquals(listOf("Shipping", "SMSA", "Store Courier", "Payment", "Cash on Delivery", "اس تي سي باي", "Bank accounts", "Test Bank"),
            shippingPaymentRows(data, "ar").filter { it.bold }.map { it.text })
    }

    @Test
    fun htmlTextGivesTheWebStoreTextForTheContentSamples() {
        assertEquals("First & best\nSecond", htmlText("<p>First &amp; best</p><p>Second</p>"))
        assertEquals("Within 14 days\n. 5 work days", htmlText("<div>Within 14 days</div><div>.&nbsp;<strong>5 work days</strong></div>"))
        assertEquals("Who\nWe sell coffee.", htmlText("<h2>Who</h2><p>We sell coffee.</p>"))
        assertEquals("3 days", htmlText("<p>3 days</p>"))
    }

    private companion object {
        const val COVER = """{"id":"c1","post_id":"p1","type":"cover","kind":"image","image":{"full_size":"https://media.zid.store/blogs/c1","large":"https://img.zid.store/large/c1"}}"""
        const val CATEGORIES = """{"count":2,"pages_count":1,"results":[{"id":"k1","name":"All Posts","slug":"posts","is_default":true},{"id":"k2","name":"News","slug":"news","is_default":false}]}"""
        const val POSTS = """{"count":1,"page":1,"page_size":48,"pages_count":1,"results":[{"id":"p1","title":"Zid in Saudi","slug":"zid-in-saudi","snippet":"A short look.","content":null,"cover":$COVER}]}"""
        const val BLOG = """{"id":"p1","title":"Zid in Saudi","slug":"zid-in-saudi","content":"<p>First &amp; best</p><p>Second</p>","cover":$COVER}"""
        const val FAQS = """{"id":null,"title":"","slug":null,"content":[{"id":1,"question":"Refunds?","answer":"<div>Within 14 days</div><div>.&nbsp;<strong>5 work days</strong></div>"},{"id":2,"question":"Shipping?","answer":"<p>3 days</p>"}]}"""
        const val ABOUT = """{"id":7,"title":"About us","slug":"about-us","content":"<h2>Who</h2><p>We sell coffee.</p>"}"""
        const val PAYMENT = """{
            "shipping_methods": [
                {"id":1,"name":"SMSA","cost":[{"title":"Starting from","cost_string":"21 SAR"},{"title":"To","cost_string":"105 SAR"}],"cod_fee":[{"title":"","cod_fee_string":"0 SAR","is_cod_enabled":true}]},
                {"id":2,"name":"Store Courier","cost":[{"title":"","cost_string":"10 SAR"}],"cod_fee":[{"title":"","cod_fee_string":"0 SAR","is_cod_enabled":false}]}
            ],
            "payment_methods": [
                {"id":1,"enabled":true,"code":"zid_cod","name":"Cash on Delivery","fees":0,"fees_string":"0.00 SAR"},
                {"id":2,"enabled":true,"code":"prepaid_stcpay","name":{"ar":"اس تي سي باي","en":"StcPay"},"fees":5,"fees_string":"5.00 SAR"},
                {"id":3,"enabled":false,"code":"tabby","name":"Tabby"}
            ],
            "banks": [
                {"id":1,"account_number":"111","iban":"SA00 0000","beneficiary_name":"Coffee Co","is_visible":1,"bank":{"id":9,"name":"Test Bank"}},
                {"id":2,"account_number":"222","iban":"SA00 1111","beneficiary_name":"Hidden","is_visible":0,"bank":{"id":9,"name":"Hidden Bank"}}
            ]
        }"""
    }
}
