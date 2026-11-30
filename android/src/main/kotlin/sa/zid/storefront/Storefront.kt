package sa.zid.storefront

import okhttp3.Cache
import okhttp3.OkHttpClient
import sa.zid.storefront.api.apis.BrandsApi
import sa.zid.storefront.api.apis.CategoriesApi
import sa.zid.storefront.api.apis.CheckoutApi
import sa.zid.storefront.api.apis.ProductsApi
import sa.zid.storefront.api.apis.StorefrontApi
import java.io.File

/** Entry point for a store. Vitrin picks the store from the Host header, so every call targets the store's own domain. */
class Storefront(
    val storeHost: String,
    cookieJar: SharedCookieJar? = null,
    cacheDir: File? = null,
) {
    val origin: String = StoreUrls.storeOrigin(storeHost)
    val apiBase: String = StoreUrls.storeApiBase(storeHost)
    val cookieJar: SharedCookieJar = cookieJar ?: SharedCookieJar.forWebView()
    val client: OkHttpClient = OkHttpClient.Builder().cookieJar(this.cookieJar)
        .apply { cacheDir?.let { cache(Cache(it, 20L * 1024 * 1024)) } }
        .build()

    val products: ProductsApi by lazy { ProductsApi(apiBase, client) }
    val categories: CategoriesApi by lazy { CategoriesApi(apiBase, client) }
    val brands: BrandsApi by lazy { BrandsApi(apiBase, client) }
    val checkout: CheckoutApi by lazy { CheckoutApi(apiBase, client) }

    /** The store's blog posts, pages, FAQs and shipping/payment settings. */
    val content: StorefrontApi by lazy { StorefrontApi(apiBase, client) }
}
