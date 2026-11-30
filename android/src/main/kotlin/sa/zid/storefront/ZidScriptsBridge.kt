package sa.zid.storefront

import android.webkit.CookieManager
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.size
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.runtime.withFrameNanos
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import androidx.lifecycle.compose.LocalLifecycleOwner
import com.squareup.moshi.JsonReader
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import okhttp3.Request
import org.json.JSONObject

internal const val BRIDGE_IDLE_MS = 30_000L

/**
 * Sends native events into the bridge page. Events queue while the store's scripts load and until the page
 * has loaded; once the store turns out to have none (or scripts are off), events are dropped.
 */
class ScriptsBridgeController {
    internal var sends by mutableIntStateOf(0)
        private set

    internal var mounted by mutableStateOf(false)
        private set

    private var run: ((String) -> Unit)? = null
    private var ready = false
    private var open = true
    private val pending = mutableListOf<String>()

    internal val pendingCount: Int get() = synchronized(this) { pending.size }

    fun send(event: ScriptsEvent, product: JSONObject, quantity: Int = 1) {
        val js = scriptsEventCall(event, product, quantity) + "true;"
        val target = synchronized(this) {
            if (!open) return
            run.takeIf { ready } ?: run { pending += js; null }
        }
        mounted = true
        sends++
        target?.invoke(js)
    }

    internal fun attach(run: (String) -> Unit) {
        synchronized(this) { this.run = run; ready = false; open = true }
    }

    internal fun detach() {
        synchronized(this) { run = null; ready = false }
    }

    internal fun release() {
        mounted = false
    }

    internal fun close() {
        synchronized(this) { run = null; ready = false; open = false; pending.clear() }
        mounted = false
    }

    internal fun pageFinished(from: (String) -> Unit) {
        val queue = synchronized(this) {
            if (run !== from) return
            ready = true
            pending.toList().also { pending.clear() }
        }
        queue.forEach(from)
    }
}

internal fun loadBridgePage(client: OkHttpClient, apiBase: String, scripts: Boolean): String? {
    if (!scripts) return null
    val payload = getJson(client, "$apiBase/scripts") ?: return null
    val uuid = get(client, "$apiBase/settings") { storeUuid(it) } ?: return null
    return scriptsBridgeHtml(payload, uuid)
}

// org.json rejects duplicate keys and live /settings repeats is_gifting_v2_enabled, so stream past everything but uuid.
private fun storeUuid(body: okio.BufferedSource): String {
    val reader = JsonReader.of(body)
    var uuid = ""
    reader.beginObject()
    while (reader.hasNext()) {
        if (reader.nextName() == "uuid" && reader.peek() == JsonReader.Token.STRING) uuid = reader.nextString() else reader.skipValue()
    }
    return uuid
}

/** Runs the store's tracking snippets in one hidden WebView so native pages report like the web storefront. */
@Composable
fun ZidScriptsBridge(
    storeHost: String,
    scripts: Boolean = true,
    controller: ScriptsBridgeController = remember { ScriptsBridgeController() },
    modifier: Modifier = Modifier,
) {
    val storefront = remember(storeHost) { Storefront(storeHost) }
    var html by remember(storeHost, scripts) { mutableStateOf<String?>(null) }
    LaunchedEffect(storeHost, scripts) {
        if (scripts) withFrameNanos { }
        html = runCatching { withContext(Dispatchers.IO) { loadBridgePage(storefront.client, storefront.apiBase, scripts) } }.getOrNull()
        if (html == null) controller.close()
    }
    DisposableEffect(controller) { onDispose { controller.close() } }
    LaunchedEffect(controller.sends, html) {
        if (!controller.mounted || html == null) return@LaunchedEffect
        delay(BRIDGE_IDLE_MS)
        controller.release()
    }
    val page = html?.takeIf { controller.mounted } ?: return
    var webView by remember { mutableStateOf<WebView?>(null) }
    AndroidView(
        modifier = modifier.size(1.dp).offset((-10).dp, (-10).dp).alpha(0f),
        factory = { ctx ->
            WebView(ctx).apply {
                val run: (String) -> Unit = { js -> evaluateJavascript(js, null) }
                settings.javaScriptEnabled = true
                settings.domStorageEnabled = true
                CookieManager.getInstance().setAcceptThirdPartyCookies(this, true)
                webViewClient = object : WebViewClient() {
                    override fun onPageFinished(view: WebView?, url: String?) {
                        super.onPageFinished(view, url)
                        controller.pageFinished(run)
                    }
                }
                controller.attach(run)
                loadDataWithBaseURL(storefront.origin, page, "text/html", "utf-8", null)
                webView = this
            }
        },
        onRelease = { view ->
            controller.detach()
            webView = null
            view.resumeTimers() // pauseTimers is process-wide: a view released while paused would freeze login and checkout WebViews.
            view.destroy()
        },
    )
    val lifecycle = LocalLifecycleOwner.current.lifecycle
    DisposableEffect(lifecycle) {
        val observer = LifecycleEventObserver { _, event ->
            when (event) {
                Lifecycle.Event.ON_PAUSE -> webView?.run { onPause(); pauseTimers() }
                Lifecycle.Event.ON_RESUME -> webView?.run { onResume(); resumeTimers() }
                else -> Unit
            }
        }
        lifecycle.addObserver(observer)
        onDispose { lifecycle.removeObserver(observer) }
    }
}

private fun <T> get(client: OkHttpClient, url: String, read: (okio.BufferedSource) -> T): T? =
    client.newCall(Request.Builder().url(url).build()).execute().use { r ->
        if (r.isSuccessful) read(r.body.source()) else null
    }

private fun getJson(client: OkHttpClient, url: String): JSONObject? = get(client, url) { JSONObject(it.readUtf8()) }
