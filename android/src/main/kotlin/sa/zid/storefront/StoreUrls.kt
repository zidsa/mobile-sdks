package sa.zid.storefront

import java.net.URI

object StoreUrls {
    private val LOCALE = Regex("^/[a-z]{2}(?:-[a-z]{2})?(?=/|$)", RegexOption.IGNORE_CASE)
    private val THANK_YOU = Regex("^/(?:order-completed/([^/]+)/invoice|orders/([^/]+)/completed)/?$")
    private val AUTH_PREFIX = Regex("^/(?:auth|sso|api)(?:/|$)")

    fun storeApiBase(storeHost: String): String {
        val host = storeHost.trim().removePrefix("https://").removePrefix("http://").substringBefore('/')
        require(host.isNotEmpty()) { "storeHost is empty" }
        return "https://$host/api/v1"
    }

    fun storeOrigin(storeHost: String): String = storeApiBase(storeHost).removeSuffix("/api/v1")

    private fun storePath(url: String, storeHost: String): String? {
        val parsed = runCatching { URI(url) }.getOrNull() ?: return null
        val origin = runCatching { URI(storeOrigin(storeHost)) }.getOrNull() ?: return null
        if (parsed.scheme != origin.scheme || parsed.host != origin.host || parsed.port != origin.port) return null
        val path = parsed.rawPath.ifEmpty { "/" }
        return LOCALE.replaceFirst(path, "") .ifEmpty { "/" }
    }

    fun loginUrl(storeHost: String): String = "${storeOrigin(storeHost)}/auth/login?redirect_to=%2F"

    fun checkoutUrl(storeHost: String): String = "${storeOrigin(storeHost)}/checkout"

    fun isLoginDone(url: String, storeHost: String): Boolean {
        val path = storePath(url, storeHost) ?: return false
        return !AUTH_PREFIX.containsMatchIn(path)
    }

    fun orderCodeFromUrl(url: String, storeHost: String): String? {
        val path = storePath(url, storeHost) ?: return null
        val m = THANK_YOU.find(path) ?: return null
        return (m.groupValues[1].ifEmpty { m.groupValues[2] }).let { java.net.URLDecoder.decode(it, "UTF-8") }
    }
}
