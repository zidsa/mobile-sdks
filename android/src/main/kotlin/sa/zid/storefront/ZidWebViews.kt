package sa.zid.storefront

import android.webkit.CookieManager
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.viewinterop.AndroidView

@Composable
fun ZidLoginWebView(storeHost: String, onLogin: () -> Unit, modifier: Modifier = Modifier) {
    val fired = remember { booleanArrayOf(false) }
    AndroidView(
        modifier = modifier,
        factory = { ctx ->
            WebView(ctx).apply {
                settings.javaScriptEnabled = true
                settings.domStorageEnabled = true
                CookieManager.getInstance().setAcceptThirdPartyCookies(this, true)
                webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, url: String?) {
                        super.onPageFinished(view, url)
                        if (!fired[0] && url != null && StoreUrls.isLoginDone(url, storeHost)) {
                            fired[0] = true
                            onLogin()
                        }
                    }
                }
                loadUrl(StoreUrls.loginUrl(storeHost))
            }
        },
        onRelease = { it.destroy() },
    )
}

@Composable
fun ZidCheckoutWebView(storeHost: String, onOrder: (String) -> Unit, modifier: Modifier = Modifier) {
    val fired = remember { booleanArrayOf(false) }
    AndroidView(
        modifier = modifier,
        factory = { ctx ->
            WebView(ctx).apply {
                settings.javaScriptEnabled = true
                settings.domStorageEnabled = true
                CookieManager.getInstance().setAcceptThirdPartyCookies(this, true)
                webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, url: String?) {
                        super.onPageFinished(view, url)
                        if (!fired[0] && url != null) {
                            val code = StoreUrls.orderCodeFromUrl(url, storeHost)
                            if (code != null) {
                                fired[0] = true
                                onOrder(code)
                            }
                        }
                    }
                }
                loadUrl(StoreUrls.checkoutUrl(storeHost))
            }
        },
        onRelease = { it.destroy() },
    )
}
