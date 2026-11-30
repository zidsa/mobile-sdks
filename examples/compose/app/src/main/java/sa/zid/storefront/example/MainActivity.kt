package sa.zid.storefront.example

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.BackHandler
import androidx.activity.compose.setContent
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import org.json.JSONObject
import sa.zid.storefront.Action
import sa.zid.storefront.ScriptsBridgeController
import sa.zid.storefront.ScriptsEvent
import sa.zid.storefront.Storefront
import sa.zid.storefront.ZidCheckoutWebView
import sa.zid.storefront.ZidLoginWebView
import sa.zid.storefront.ZidScreen
import sa.zid.storefront.ZidScriptsBridge
import sa.zid.storefront.api.infrastructure.Serializer
import sa.zid.storefront.api.apis.StorefrontApi
import sa.zid.storefront.api.models.BodyAddCartItemCartItemsPost
import sa.zid.storefront.api.models.TemplatePage
import sa.zid.storefront.homeScreen
import sa.zid.storefront.kitPage
import sa.zid.storefront.parseScreen
import sa.zid.storefront.readTheme

sealed interface Route {
    data class Screen(val file: String, val product: String? = null, val category: String? = null, val brand: String? = null, val query: String? = null, val post: String? = null, val page: String? = null) : Route
    object Login : Route
    object Checkout : Route
}

val HOME = Route.Screen("home")

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val host = intent.getStringExtra("store") ?: "shop.zid.store"
        val scripts = intent.getStringExtra("scripts") != "off"
        android.util.Log.i("ZidExample", "scripts=${if (scripts) "on" else "off"}")
        val store = Storefront(host)
        val home = parseScreen(assets.open("home.json").bufferedReader().readText())!!
        val screens = buildMap {
            put("home", home)
            put("home.json", home)
            for (file in listOf("new-arrivals.json", "category.json", "product.json")) put(file, parseScreen(assets.open(file).bufferedReader().readText())!!)
            for (name in listOf("products", "product", "categories", "category", "brands", "brand", "not_found", "cart", "reviews", "questions", "blogs", "blog", "page", "faqs", "shipping_payment")) put(name, kitPage(name))
        }
        setContent {
            MaterialTheme {
                var route by remember { mutableStateOf<Route>(intent.getStringExtra("product")?.let { Route.Screen("product.json", it) } ?: HOME) }
                var message by remember { mutableStateOf("") }
                var query by remember { mutableStateOf("") }
                val bridge = remember { ScriptsBridgeController() }
                var product by remember { mutableStateOf<JSONObject?>(null) }
                val scope = rememberCoroutineScope()
                var theme by remember { mutableStateOf(readTheme(null)) }
                var storeHome by remember { mutableStateOf(homeScreen(null)) }
                LaunchedEffect(Unit) {
                    withContext(Dispatchers.IO) { runCatching { jsonOf(StorefrontApi(store.apiBase, store.client).templateSettings(TemplatePage.home)) } }
                        .onSuccess { theme = readTheme(it); storeHome = homeScreen(it) }
                }
                BackHandler(route != HOME) { route = HOME }

                LaunchedEffect(route) {
                    val r = route
                    product = if (r is Route.Screen && r.product != null) withContext(Dispatchers.IO) {
                        runCatching { jsonOf(store.products.productBySlug(r.product)) }.getOrNull()
                    } else null
                    product?.let { bridge.send(ScriptsEvent.PRODUCT_VIEW, it) }
                }

                fun onAction(action: Action) {
                    when (action) {
                        is Action.OpenProduct -> route = Route.Screen("product", product = action.product)
                        is Action.OpenCategory -> route = Route.Screen("category", category = action.category)
                        is Action.OpenBrand -> route = Route.Screen("brand", brand = action.brand)
                        is Action.OpenBlog -> route = Route.Screen("blog", post = action.post)
                        is Action.OpenPage -> route = Route.Screen("page", page = action.page)
                        // The product carries over, so the product page's See all opens that product's reviews or questions.
                        is Action.OpenScreen -> route = Route.Screen(if (action.url in screens) action.url else "not_found", product = (route as? Route.Screen)?.product)
                        is Action.OpenUrl -> runCatching { startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(action.url))) }.onFailure { message = "No app for ${action.url}" }
                        Action.OpenCart -> route = Route.Screen("cart")
                        Action.OpenCheckout -> route = Route.Checkout
                        is Action.AddToCart -> scope.launch {
                            message = runCatching {
                                val count = withContext(Dispatchers.IO) {
                                    store.checkout.addCartItem(BodyAddCartItemCartItemsPost(productId = action.product, quantity = action.quantity))
                                    store.checkout.getCart().productsCount
                                }
                                bridge.send(ScriptsEvent.ADD_TO_CART, product ?: JSONObject().put("id", action.product), action.quantity)
                                "Added to cart (${count ?: "?"} items)"
                            }.getOrElse { it.toString() }
                        }
                        is Action.Search -> route = Route.Screen("products", query = action.query)
                    }
                }

                ZidScriptsBridge(host, scripts = scripts, controller = bridge)
                Column(Modifier.fillMaxSize().safeDrawingPadding()) {
                    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceAround) {
                        TextButton(onClick = { route = HOME }) { Text("Home") }
                        TextButton(onClick = { route = Route.Screen("categories") }) { Text("Categories") }
                        TextButton(onClick = { route = Route.Screen("brands") }) { Text("Brands") }
                        TextButton(onClick = { route = Route.Screen("not_found") }) { Text("404") }
                        TextButton(onClick = { route = Route.Login }) { Text("Log in") }
                        TextButton(onClick = { route = Route.Screen("cart") }) { Text("Cart") }
                    }
                    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceAround) {
                        TextButton(onClick = { route = Route.Screen("blogs") }) { Text("Blog") }
                        TextButton(onClick = { route = Route.Screen("faqs") }) { Text("FAQs") }
                        TextButton(onClick = { route = Route.Screen("shipping_payment") }) { Text("Shipping") }
                        // GET /blogs lists the store's pages; the example opens the first one.
                        TextButton(onClick = {
                            scope.launch {
                                message = runCatching {
                                    val pages = withContext(Dispatchers.IO) { storePages(store) }
                                    val slug = pages.firstOrNull()?.slug ?: throw IllegalStateException("No pages")
                                    onAction(Action.OpenPage(slug))
                                    ""
                                }.getOrElse { it.toString() }
                            }
                        }) { Text("Page") }
                    }
                    OutlinedTextField(
                        value = query,
                        onValueChange = { query = it },
                        placeholder = { Text("Search products") },
                        singleLine = true,
                        keyboardOptions = KeyboardOptions(imeAction = ImeAction.Search),
                        keyboardActions = KeyboardActions(onSearch = { onAction(Action.Search(query)) }),
                        modifier = Modifier.fillMaxWidth().padding(horizontal = 8.dp),
                    )
                    if (message.isNotEmpty()) Text(message, Modifier.padding(8.dp))
                    when (val r = route) {
                        is Route.Screen -> ZidScreen(store, if (r.file == "home") storeHome else screens.getValue(r.file), onAction = ::onAction, productSlug = r.product,
                            category = r.category, brand = r.brand, query = r.query, postSlug = r.post, pageSlug = r.page, theme = theme,
                            onError = { message = it.toString() }, modifier = Modifier.fillMaxSize(),
                            onCartChange = { event, item, quantity -> bridge.send(event, JSONObject().put("id", item.productId), quantity) })
                        Route.Login -> ZidLoginWebView(host, onLogin = { message = "Logged in"; route = HOME }, Modifier.fillMaxSize())
                        Route.Checkout -> ZidCheckoutWebView(host, onOrder = { message = "Order $it placed"; route = HOME }, Modifier.fillMaxSize())
                    }
                }
            }
        }
    }
}

private fun jsonOf(value: Any?): JSONObject = JSONObject(Serializer.moshi.adapter(Any::class.java).toJson(value))

/** GET /blogs is the only endpoint that lists the store's pages. */
@Suppress("DEPRECATION")
private fun storePages(store: Storefront) = store.content.listBlogs()
