package sa.zid.storefront

import okhttp3.Cookie
import okhttp3.CookieJar
import okhttp3.HttpUrl

class SharedCookieJar(
    private val getCookie: (String) -> String?,
    private val setCookie: (String, String) -> Unit,
) : CookieJar {
    override fun saveFromResponse(url: HttpUrl, cookies: List<Cookie>) {
        val u = url.toString()
        for (c in cookies) setCookie(u, c.toString())
    }

    override fun loadForRequest(url: HttpUrl): List<Cookie> {
        val raw = getCookie(url.toString()) ?: return emptyList()
        return raw.split(';').mapNotNull { part ->
            Cookie.parse(url, part.trim())
        }
    }

    companion object {
            fun forWebView(): SharedCookieJar = SharedCookieJar(
            getCookie = { u -> android.webkit.CookieManager.getInstance().getCookie(u) },
            setCookie = { u, c -> android.webkit.CookieManager.getInstance().setCookie(u, c) },
        )
    }
}
