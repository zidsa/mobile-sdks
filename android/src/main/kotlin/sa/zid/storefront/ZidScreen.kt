package sa.zid.storefront

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.runtime.rememberCoroutineScope
import kotlinx.coroutines.launch
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import coil3.compose.AsyncImage
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import sa.zid.storefront.api.models.Brand
import sa.zid.storefront.api.models.Cart
import sa.zid.storefront.api.models.CartProduct
import sa.zid.storefront.api.models.ImageURLs
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics

private fun localized(t: LocalizedText?, lang: String): String = t?.resolve(lang).orEmpty()

/** Renders [screen] as its own vertical scroller: give it a bounded slot, never another vertical scroller. */
@Composable
fun ZidScreen(
    storefront: Storefront,
    screen: Screen,
    lang: String = "en",
    onAction: (Action) -> Unit = {},
    modifier: Modifier = Modifier,
    /** The product a product screen shows when its product_detail block names none. */
    productSlug: String? = null,
    /** The category the screen was opened for, when its product_grid has no source.categories. */
    category: String? = null,
    /** The brand the screen was opened for, when its product_grid has no source.brand. */
    brand: String? = null,
    /** The search text the screen was opened for, when its product_grid has no source.q. */
    query: String? = null,
    /** The blog post the screen was opened for, when its blog_post block names none. */
    postSlug: String? = null,
    /** The page the screen was opened for, when its page block names none. */
    pageSlug: String? = null,
    /** Colors and card columns, from [readTheme]. */
    theme: KitTheme = readTheme(null),
    /** A block was skipped by the parser ([Screen.skipped]) or its request failed (offline, 4xx, 5xx); it renders empty. */
    onError: (Throwable) -> Unit = {},
    /** Called after the cart block changed a quantity, with the add or remove event, the item and the quantity changed, so the app can forward it to the scripts bridge. */
    onCartChange: (ScriptsEvent, CartProduct, Int) -> Unit = { _, _, _ -> },
) {
    LaunchedEffect(screen) { screen.skipped.forEach { onError(IllegalArgumentException(it)) } }
    fun color(key: String) = theme.colors[key]?.let(::hexColor)?.let { Color(it) }
    val scheme = MaterialTheme.colorScheme
    MaterialTheme(colorScheme = scheme.copy(
        primary = color("primary") ?: scheme.primary,
        onPrimary = color("primaryForeground") ?: scheme.onPrimary,
        background = color("background") ?: scheme.background,
        onBackground = color("foreground") ?: scheme.onBackground,
        surface = color("background") ?: scheme.surface,
        onSurface = color("foreground") ?: scheme.onSurface,
    )) {
    Box(modifier.background(MaterialTheme.colorScheme.background)) {
    LazyColumn {
        screen.title?.let { item { Text(localized(it, lang), style = MaterialTheme.typography.titleLarge) } }
        for (b in screen.blocks) {
            if (b is CartButtonBlock && b.placement == "floating") continue
            item {
            when (b) {
                is TextBlock -> {
                    val style = when (b.style) {
                        "title" -> MaterialTheme.typography.titleLarge
                        "subtitle" -> MaterialTheme.typography.titleMedium
                        "caption" -> MaterialTheme.typography.bodySmall
                        else -> MaterialTheme.typography.bodyMedium
                    }
                    val align = when (b.align) { "center" -> TextAlign.Center; "end" -> TextAlign.End; else -> TextAlign.Start }
                    Text(localized(b.text, lang), style = style, textAlign = align, modifier = Modifier
                        .fillMaxWidth()
                        .then(if (b.action != null) Modifier.clickable { b.action?.let(onAction) } else Modifier)
                        .padding(vertical = 4.dp))
                }
                is ImageBlock -> {
                    val ratio = (b.aspectRatio ?: 1.0).toFloat()
                    AsyncImage(model = b.src, contentDescription = localized(b.alt, lang), contentScale = ContentScale.Crop, modifier = Modifier.fillMaxWidth().aspectRatio(ratio).then(if (b.action != null) Modifier.clickable { b.action?.let(onAction) } else Modifier))
                }
                is BannerBlock -> {
                    val pagerState = rememberPagerState(pageCount = { b.slides.size })
                    if (b.autoplaySeconds != null) {
                        LaunchedEffect(pagerState) {
                            while (true) {
                                kotlinx.coroutines.delay((b.autoplaySeconds * 1000).toLong())
                                pagerState.animateScrollToPage((pagerState.currentPage + 1) % b.slides.size)
                            }
                        }
                    }
                    HorizontalPager(state = pagerState, modifier = Modifier.fillMaxWidth()) { page ->
                        val s = b.slides[page]
                        Column(if (s.action != null) Modifier.clickable { s.action?.let(onAction) } else Modifier) {
                            AsyncImage(model = s.image, contentDescription = localized(s.alt, lang), contentScale = ContentScale.Crop, modifier = Modifier.fillMaxWidth().aspectRatio((b.aspectRatio ?: 1.5).toFloat()))
                            s.title?.let { Text(localized(it, lang), style = MaterialTheme.typography.titleMedium) }
                            s.subtitle?.let { Text(localized(it, lang), style = MaterialTheme.typography.bodySmall) }
                        }
                    }
                }
                is ProductGridBlock -> ProductGrid(storefront, b, gridColumns(b.columns, theme), lang, category, brand, query, onAction, onError)
                is CategoryListBlock -> CategoryList(storefront, b, lang, onAction, onError)
                is BrandListBlock -> BrandList(storefront, b, lang, onAction, onError)
                is ProductDetailBlock -> ProductDetail(storefront, b.product ?: productSlug, onAction, onError)
                is CartButtonBlock -> CartButton(b, lang, onAction, Modifier.fillMaxWidth())
                is CartBlock -> CartView(storefront, onAction, onCartChange, onError)
                is FeedbackBlock -> productSlug?.let { Feedback(storefront, b, it, onAction, onError) }
                is BlogListBlock -> BlogList(storefront, b, onAction, onError)
                is BlogPostBlock -> (b.post ?: postSlug)?.let { BlogPostView(storefront, it, onError) }
                is PageBlock -> (b.page ?: pageSlug)?.let { PageView(storefront, it, onError) }
                is FaqsBlock -> Faqs(storefront, onError)
                is ShippingPaymentBlock -> ShippingPayment(storefront, lang, onError)
                is LinksBlock -> Column {
                    b.title?.let { Text(localized(it, lang), style = MaterialTheme.typography.titleMedium) }
                    for (l in b.items) Text(localized(l.label, lang), modifier = Modifier.fillMaxWidth().clickable { onAction(l.action) }.padding(vertical = 12.dp))
                }
                is TestimonialsBlock -> Column {
                    b.title?.let { Text(localized(it, lang), style = MaterialTheme.typography.titleMedium) }
                    for (r in testimonialRows(b, lang)) Column(Modifier
                        .fillMaxWidth()
                        .padding(vertical = 4.dp)
                        .border(1.dp, color("border") ?: MaterialTheme.colorScheme.outline, RoundedCornerShape(theme.radius.dp))
                        .padding(12.dp)) {
                        Text(r.text)
                        r.name?.let { Text(it, fontWeight = FontWeight.SemiBold) }
                        r.ratingLabel?.let { label -> Text(r.stars, color = MaterialTheme.colorScheme.primary, modifier = Modifier.semantics { contentDescription = label }) }
                    }
                }
            }
            }
        }
    }
    screen.blocks.filterIsInstance<CartButtonBlock>().firstOrNull { it.placement == "floating" }?.let {
        CartButton(it, lang, onAction, Modifier.align(Alignment.BottomEnd).padding(16.dp))
    }
    }
    }
}

@Composable
private fun CartButton(b: CartButtonBlock, lang: String, onAction: (Action) -> Unit, modifier: Modifier) =
    Button(onClick = { onAction(Action.OpenCart) }, modifier = modifier) { Text(localized(b.label, lang).ifEmpty { "Cart" }) }

@Composable
private fun <T> rememberLoad(key: Any?, onError: (Throwable) -> Unit, load: () -> T?): Pair<Boolean, T?> {
    var loading by remember(key) { mutableStateOf(true) }
    var value by remember(key) { mutableStateOf<T?>(null) }
    LaunchedEffect(key) {
        value = loadOrReport({ withContext(Dispatchers.IO) { load() } }, onError)
        loading = false
    }
    return loading to value
}

internal suspend fun <T> loadOrReport(load: suspend () -> T?, onError: (Throwable) -> Unit): T? =
    try { load() } catch (e: CancellationException) { throw e } catch (e: Throwable) { onError(e); null }

@Composable
private fun Loading() = Box(Modifier.fillMaxWidth(), contentAlignment = Alignment.Center) { CircularProgressIndicator() }

/** Non-lazy grid: a lazy grid cannot sit inside the root LazyColumn. */
@Composable
private fun <T> Grid(items: List<T>, columns: Int, cell: @Composable (T) -> Unit) = Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
    for (row in items.chunked(columns)) Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
        for (x in row) Box(Modifier.weight(1f)) { cell(x) }
        repeat(columns - row.size) { Spacer(Modifier.weight(1f)) }
    }
}

@Composable
private fun ProductGrid(storefront: Storefront, block: ProductGridBlock, columns: Int, lang: String, category: String?, brand: String?, query: String?, onAction: (Action) -> Unit, onError: (Throwable) -> Unit) {
    val (loading, products) = rememberLoad(listOf(block, category, brand, query), onError) {
        val src = block.source
        val brandRef = src["brand"]?.toString() ?: brand
        val categoryRef = src["categories"]?.toString() ?: category
        val categoryIds = categoryRef?.takeUnless { Regex("\\d+(,\\d+)*").matches(it) }?.let { ref ->
            categoryIdOf((storefront.categories.listCategories() as? List<*>).orEmpty().filterIsInstance<Map<String, Any?>>(), ref)
                ?: return@rememberLoad emptyList()
        } ?: categoryRef
        val resp = storefront.products.listProducts(
            pageSize = block.limit.toString(),
            q = src["q"]?.toString() ?: query,
            sortBy = src["sort_by"]?.toString(),
            order = src["order"]?.toString(),
            categories = categoryIds,
            brand = brandRef?.let { uuidOrNull(it) ?: storefront.brands.brandDetails(it).id },
            onSale = src["on_sale"]?.toString(),
            availability = src["availability"]?.toString(),
        )
        @Suppress("UNCHECKED_CAST")
        (resp as? Map<String, Any?>)?.get("results") as? List<Map<String, Any?>>
    }
    if (loading) return Loading()
    val list = products.orEmpty()
    Column {
        block.title?.let { Text(localized(it, lang), style = MaterialTheme.typography.titleMedium) }
        if (block.layout == "carousel") {
            LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                items(list) { p -> ProductCard(p, onAction, Modifier.width(160.dp)) }
            }
        } else Grid(list, columns) { p -> ProductCard(p, onAction, Modifier.fillMaxWidth()) }
    }
}

@Composable
private fun ProductCard(p: Map<String, Any?>, onAction: (Action) -> Unit, modifier: Modifier) {
    val slug = p["slug"]?.toString().orEmpty()
    val name = p["name"]?.toString().orEmpty()
    val price = p["formatted_price"]?.toString().orEmpty()
    val img = productImage(p)
    Card(onClick = { if (slug.isNotEmpty()) onAction(Action.OpenProduct(slug)) }, modifier = modifier) {
        Column {
            if (img != null) AsyncImage(model = img, contentDescription = name, modifier = Modifier.fillMaxWidth().aspectRatio(1f))
            Text(name, style = MaterialTheme.typography.bodyMedium)
            Text(price, style = MaterialTheme.typography.bodySmall)
        }
    }
}

@Composable
private fun CategoryList(storefront: Storefront, block: CategoryListBlock, lang: String, onAction: (Action) -> Unit, onError: (Throwable) -> Unit) {
    val (loading, cats) = rememberLoad(block, onError) {
        val all = (storefront.categories.listCategories() as? List<*>).orEmpty().filterIsInstance<Map<String, Any?>>()
        block.ids?.let { categoriesByIds(all, it) } ?: subCategories(all, block.parent)
    }
    if (loading) return Loading()
    val list = cats.orEmpty()
    val card: @Composable (Map<String, Any?>, Modifier) -> Unit = { c, m ->
        val name = c["name"]?.toString().orEmpty()
        val slug = c["slug"]?.toString().orEmpty()
        val img = c["image"]?.toString()
        Card(onClick = { if (slug.isNotEmpty()) onAction(Action.OpenCategory(slug)) }, modifier = m) {
            Column {
                if (img != null && block.layout != "list") AsyncImage(model = img, contentDescription = name, modifier = Modifier.fillMaxWidth().aspectRatio(1f))
                Text(name, style = MaterialTheme.typography.bodyMedium, modifier = Modifier.padding(8.dp))
            }
        }
    }
    Column {
        block.title?.let { Text(localized(it, lang), style = MaterialTheme.typography.titleMedium) }
        when (block.layout) {
            "carousel" -> LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { items(list) { c -> card(c, Modifier.width(120.dp)) } }
            "list" -> Column(verticalArrangement = Arrangement.spacedBy(8.dp)) { for (c in list) card(c, Modifier.fillMaxWidth()) }
            else -> Grid(list, block.columns) { c -> card(c, Modifier.fillMaxWidth()) }
        }
    }
}

@Composable
private fun BrandList(storefront: Storefront, block: BrandListBlock, lang: String, onAction: (Action) -> Unit, onError: (Throwable) -> Unit) {
    val (loading, brands) = rememberLoad(block, onError) { storefront.brands.listBrands().results }
    if (loading) return Loading()
    val list = brands.orEmpty()
    val card: @Composable (Brand, Modifier) -> Unit = { b, m ->
        Card(onClick = { onAction(Action.OpenBrand(b.slug.ifEmpty { b.id.toString() })) }, modifier = m) {
            Column {
                if (b.logo.isNotEmpty() && block.layout != "list") AsyncImage(model = b.logo, contentDescription = b.name, modifier = Modifier.fillMaxWidth().aspectRatio(1f))
                Text(b.name, style = MaterialTheme.typography.bodyMedium, modifier = Modifier.padding(8.dp))
            }
        }
    }
    Column {
        block.title?.let { Text(localized(it, lang), style = MaterialTheme.typography.titleMedium) }
        when (block.layout) {
            "carousel" -> LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { items(list) { b -> card(b, Modifier.width(120.dp)) } }
            "list" -> Column(verticalArrangement = Arrangement.spacedBy(8.dp)) { for (b in list) card(b, Modifier.fillMaxWidth()) }
            else -> Grid(list, block.columns) { b -> card(b, Modifier.fillMaxWidth()) }
        }
    }
}

@Composable
private fun ProductDetail(storefront: Storefront, slug: String?, onAction: (Action) -> Unit, onError: (Throwable) -> Unit) {
    val (loading, product) = rememberLoad(slug, onError) {
        @Suppress("UNCHECKED_CAST")
        slug?.let { storefront.products.productBySlug(it) as? Map<String, Any?> }
    }
    if (loading) return Loading()
    val p = product ?: return
    val name = p["name"]?.toString().orEmpty()
    val price = p["formatted_price"]?.toString().orEmpty()
    Column {
        Text(name, style = MaterialTheme.typography.titleLarge)
        Text(price, style = MaterialTheme.typography.titleMedium)
        val urls = (p["images"] as? List<*>).orEmpty().mapNotNull(::mediumUrl).ifEmpty { listOfNotNull(productImage(p)) }
        LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            items(urls) { url -> AsyncImage(model = url, contentDescription = name, modifier = Modifier.fillParentMaxWidth(0.9f).aspectRatio(1f)) }
        }
        Button(onClick = { addToCart(p)?.let(onAction) }, modifier = Modifier.fillMaxWidth()) { Text("Add to cart") }
        val description = p["description"]?.toString()?.let(::htmlText).orEmpty()
        if (description.isNotEmpty()) Text(description, style = MaterialTheme.typography.bodyMedium)
        val related = (p["related_products"] as? List<*>).orEmpty().filterIsInstance<Map<String, Any?>>()
        if (related.isNotEmpty()) {
            p["related_products_title"]?.toString()?.let { Text(it, style = MaterialTheme.typography.titleMedium) }
            LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { items(related) { r -> ProductCard(r, onAction, Modifier.width(160.dp)) } }
        }
    }
}

internal fun gridColumns(columns: Int?, theme: KitTheme) = columns ?: theme.cardColumns

@Composable
private fun CartView(storefront: Storefront, onAction: (Action) -> Unit, onCartChange: (ScriptsEvent, CartProduct, Int) -> Unit, onError: (Throwable) -> Unit) {
    var version by remember { mutableStateOf(0) }
    var failure by remember { mutableStateOf<String?>(null) }
    val scope = rememberCoroutineScope()
    val (loading, cart) = rememberLoad<Cart>(version, onError) { storefront.checkout.getCart() }
    fun change(item: CartProduct, quantity: Int) = scope.launch {
        val id = cartItemId(item.id)
        runCatching {
            withContext(Dispatchers.IO) { if (quantity > 0) storefront.checkout.updateCartItem(id, quantity) else storefront.checkout.removeCartItem(id) }
        }.onSuccess {
            cartEvent(item.quantity, quantity)?.let { (event, n) -> onCartChange(event, item, n) }
            failure = null
            version++
        }.onFailure { if (it !is CancellationException) { failure = it.message; onError(it) } }
    }
    if (loading && cart == null) return Loading()
    val items = cart?.products.orEmpty()
    if (items.isEmpty()) return Text(if (cart == null) "The cart did not load." else "Your cart is empty", modifier = Modifier.padding(16.dp))
    Column(Modifier.padding(16.dp)) {
        for (item in items) Row(Modifier.padding(vertical = 8.dp)) {
            item.images?.firstOrNull()?.thumbs?.get("small")?.let { AsyncImage(model = it, contentDescription = item.name, modifier = Modifier.width(64.dp).aspectRatio(1f).padding(end = 8.dp)) }
            Column(Modifier.weight(1f)) {
                Text(item.name, maxLines = 2)
                Text(item.totalString)
                Row(verticalAlignment = Alignment.CenterVertically) {
                    TextButton(onClick = { change(item, item.quantity - 1) }) { Text("−") }
                    Text("${item.quantity}")
                    TextButton(onClick = { change(item, item.quantity + 1) }) { Text("+") }
                    TextButton(onClick = { change(item, 0) }) { Text("Remove") }
                }
            }
        }
        failure?.let { Text(it) }
        for (row in cart?.totals.orEmpty()) Row(Modifier.fillMaxWidth().padding(vertical = 4.dp), horizontalArrangement = Arrangement.SpaceBetween) {
            val weight = if (row.code == "total") FontWeight.SemiBold else null
            Text(row.title, fontWeight = weight)
            Text(row.valueString, fontWeight = weight)
        }
        Button(onClick = { onAction(Action.OpenCheckout) }, modifier = Modifier.fillMaxWidth().padding(top = 12.dp)) { Text("Checkout") }
    }
}

@Composable
private fun Feedback(storefront: Storefront, block: FeedbackBlock, product: String, onAction: (Action) -> Unit, onError: (Throwable) -> Unit) {
    val (loading, data) = rememberLoad(listOf(block, product), onError) {
        // Both endpoints match the product id only, while open_product may name the product by slug.
        val id = uuidOrNull(product)?.toString() ?: (storefront.products.productBySlug(product) as? Map<*, *>)?.get("id")?.toString() ?: return@rememberLoad null
        val size = (block.limit ?: 48).toString()
        (if (block.kind == "reviews") storefront.products.listProductReviews(id, pageSize = size) else storefront.products.listProductQuestions(id, pageSize = size)) as? Map<*, *>
    }
    if (loading) return Loading()
    val d = data ?: return
    val results = (d["results"] as? List<*>).orEmpty().filterIsInstance<Map<*, *>>()
    val count = (d["count"] as? Number)?.toInt() ?: 0
    Column(Modifier.padding(16.dp)) {
        Text("${if (block.kind == "reviews") "Reviews" else "Questions"} ($count)", style = MaterialTheme.typography.titleMedium)
        for (r in results) Column(Modifier.padding(vertical = 6.dp)) {
            if (block.kind == "reviews") {
                Text(reviewHeading(r))
                r["comment"]?.toString()?.takeIf { it.isNotEmpty() }?.let { Text(it) }
                (r["reply"] as? Map<*, *>)?.get("text")?.toString()?.let { Text(it, modifier = Modifier.padding(start = 12.dp)) }
            } else {
                Text(r["question"]?.toString().orEmpty(), fontWeight = FontWeight.SemiBold)
                for (a in (r["answers"] as? List<*>).orEmpty().filterIsInstance<Map<*, *>>()) Text(a["answer"]?.toString().orEmpty(), modifier = Modifier.padding(start = 12.dp))
            }
        }
        if (block.limit != null && count > 0) TextButton(onClick = { onAction(Action.OpenScreen(block.kind)) }) { Text("See all") }
    }
}

internal fun coverUri(image: ImageURLs?): String? = image?.large ?: image?.fullSize

// shortcut: a category filter shows its first `limit` posts, add load-more when a store needs more.
@Composable
private fun BlogList(storefront: Storefront, block: BlogListBlock, onAction: (Action) -> Unit, onError: (Throwable) -> Unit) {
    var category by remember { mutableStateOf<String?>(null) }
    val (_, categories) = rememberLoad(storefront.storeHost, onError) { storefront.content.listBlogCategories().results.orEmpty() }
    val (_, posts) = rememberLoad(listOf(block.limit, category), onError) {
        storefront.content.listBlogsPosts(pageSize = block.limit, category = category).results.orEmpty()
    }
    Column(Modifier.padding(12.dp)) {
        LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            items(categories.orEmpty()) { c ->
                Text(c.name.orEmpty(),
                    color = if (c.slug == category) MaterialTheme.colorScheme.primary else Color.Unspecified,
                    modifier = Modifier.semantics { contentDescription = c.name.orEmpty() }.clickable { category = c.slug }.padding(8.dp))
            }
        }
        for (p in posts.orEmpty()) Column(
            Modifier.fillMaxWidth()
                .semantics(mergeDescendants = true) { contentDescription = p.title.orEmpty() }
                .clickable { p.slug?.let { onAction(Action.OpenBlog(it)) } }
                .padding(vertical = 8.dp),
        ) {
            coverUri(p.cover?.image)?.let { AsyncImage(model = it, contentDescription = null, contentScale = ContentScale.Crop, modifier = Modifier.fillMaxWidth().aspectRatio(16f / 9f)) }
            Text(p.title.orEmpty(), style = MaterialTheme.typography.titleMedium)
            p.snippet?.takeIf { it.isNotEmpty() }?.let { Text(it) }
        }
    }
}

@Composable
private fun BlogPostView(storefront: Storefront, slug: String, onError: (Throwable) -> Unit) {
    val (loading, post) = rememberLoad(slug, onError) { storefront.content.blogs(slug) }
    if (loading) return Loading()
    val p = post ?: return
    Column {
        coverUri(p.cover?.image)?.let { AsyncImage(model = it, contentDescription = null, contentScale = ContentScale.Crop, modifier = Modifier.fillMaxWidth().aspectRatio(16f / 9f)) }
        Article(p.title, p.content)
    }
}

@Composable
private fun PageView(storefront: Storefront, slug: String, onError: (Throwable) -> Unit) {
    val (loading, page) = rememberLoad(slug, onError) { storefront.content.pages(slug) }
    if (loading) return Loading()
    val p = page ?: return
    Article(p.title, p.content as? String)
}

@Composable
private fun Article(title: String?, html: String?) {
    Column(Modifier.padding(12.dp)) {
        title?.takeIf { it.isNotEmpty() }?.let { Text(it, style = MaterialTheme.typography.titleLarge) }
        html?.let(::htmlText)?.takeIf { it.isNotEmpty() }?.let { Text(it, modifier = Modifier.padding(top = 8.dp)) }
    }
}

@Composable
private fun Faqs(storefront: Storefront, onError: (Throwable) -> Unit) {
    val (loading, page) = rememberLoad(storefront.storeHost, onError) { storefront.content.pages("faqs") }
    if (loading) return Loading()
    Column(Modifier.padding(12.dp)) {
        for (f in (page?.content as? List<*>).orEmpty().filterIsInstance<Map<*, *>>()) Column(Modifier.padding(vertical = 6.dp)) {
            Text(f["question"]?.toString().orEmpty(), fontWeight = FontWeight.SemiBold)
            Text(htmlText(f["answer"]?.toString().orEmpty()))
        }
    }
}

@Composable
private fun ShippingPayment(storefront: Storefront, lang: String, onError: (Throwable) -> Unit) {
    val (loading, data) = rememberLoad(storefront.storeHost, onError) { storefront.content.shippingPayment() as? Map<*, *> }
    if (loading) return Loading()
    val d = data ?: return
    Column(Modifier.padding(12.dp)) {
        for ((text, bold) in shippingPaymentRows(d, lang)) Text(text, fontWeight = if (bold) FontWeight.SemiBold else null)
    }
}

internal data class ContentRow(val text: String, val bold: Boolean)

internal fun shippingPaymentRows(data: Map<*, *>, lang: String): List<ContentRow> {
    fun maps(key: String) = (data[key] as? List<*>).orEmpty().filterIsInstance<Map<*, *>>()
    fun money(title: Any?, amount: Any?) = "${title ?: ""} ${amount ?: ""}".trim()
    fun truthy(v: Any?) = v == true || (v as? Number)?.toDouble()?.let { it != 0.0 } == true
    return buildList {
        add(ContentRow("Shipping", bold = true))
        for (m in maps("shipping_methods")) {
            add(ContentRow(m["name"]?.toString().orEmpty(), bold = true))
            for (c in (m["cost"] as? List<*>).orEmpty().filterIsInstance<Map<*, *>>()) add(ContentRow(money(c["title"], c["cost_string"]), bold = false))
            for (c in (m["cod_fee"] as? List<*>).orEmpty().filterIsInstance<Map<*, *>>().filter { truthy(it["is_cod_enabled"]) }) {
                add(ContentRow(money("Cash on delivery ${c["title"] ?: ""}".trim(), c["cod_fee_string"]), bold = false))
            }
        }
        add(ContentRow("Payment", bold = true))
        for (m in maps("payment_methods").filter { truthy(it["enabled"]) }) {
            add(ContentRow(LocalizedText.parse(m["name"])?.resolve(lang).orEmpty(), bold = true))
            if (truthy(m["fees"])) add(ContentRow(m["fees_string"]?.toString().orEmpty(), bold = false))
        }
        val banks = maps("banks").filter { truthy(it["is_visible"]) }
        if (banks.isNotEmpty()) {
            add(ContentRow("Bank accounts", bold = true))
            for (b in banks) {
                add(ContentRow(((b["bank"] as? Map<*, *>)?.get("name") ?: "").toString(), bold = true))
                for (key in listOf("beneficiary_name", "account_number", "iban")) b[key]?.toString()?.takeIf { it.isNotEmpty() }?.let { add(ContentRow(it, bold = false)) }
            }
        }
    }
}
