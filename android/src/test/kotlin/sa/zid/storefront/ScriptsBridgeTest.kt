package sa.zid.storefront

import okhttp3.Interceptor
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.OkHttpClient
import okhttp3.Protocol
import okhttp3.Response
import okhttp3.ResponseBody.Companion.toResponseBody
import org.json.JSONObject
import java.io.File
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertFalse
import kotlin.test.assertNull
import kotlin.test.assertTrue

class ScriptsBridgeTest {
    private val kit = JSONObject(File("../spec/kit/fixtures.json").readText())
    private val scripts = kit.getJSONObject("scripts")
    private val product = kit.getJSONObject("events").getJSONObject("product")
    private val api = "https://demo.zid.store/api/v1"
    private val requests = mutableListOf<String>()

    private fun client(payload: JSONObject) = OkHttpClient.Builder().addInterceptor(Interceptor { chain ->
        val path = chain.request().url.encodedPath
        requests += path
        val body = if (path.endsWith("/scripts")) payload.toString() else scripts.getString("settings_body")
        Response.Builder().request(chain.request()).protocol(Protocol.HTTP_1_1).code(200).message("OK")
            .body(body.toResponseBody("application/json".toMediaType())).build()
    }).build()

    @Test
    fun scriptsOffMakesNoRequestAndNoPage() {
        assertNull(loadBridgePage(client(scripts.getJSONObject("payload")), api, scripts = false))
        assertEquals(emptyList(), requests)
    }

    @Test
    fun aStoreWithNoScriptsGetsNoPage() {
        val empty = scripts.getJSONArray("empty_payloads")
        for (i in 0 until empty.length()) assertNull(loadBridgePage(client(empty.getJSONObject(i)), api, scripts = true))
    }

    @Test
    fun thePageIsBuiltFromTheStoreScriptsAndUuid() {
        assertEquals(scripts.getString("html"), loadBridgePage(client(scripts.getJSONObject("payload")), api, scripts = true))
        assertEquals(listOf("/api/v1/scripts", "/api/v1/settings"), requests)
    }

    @Test
    fun eventsQueueUntilThePageLoadsThenRunInOrder() {
        val controller = ScriptsBridgeController()
        val ran = mutableListOf<String>()
        controller.send(ScriptsEvent.PRODUCT_VIEW, product)
        val run: (String) -> Unit = { ran += it }
        controller.attach(run)
        controller.send(ScriptsEvent.ADD_TO_CART, product, 2)
        assertEquals(0, ran.size)
        controller.pageFinished(run)
        assertEquals(listOf("productDetailsEvent", "addToCartEvent"), ran.map { it.substringAfter("window.").substringBefore(" ") })
        controller.send(ScriptsEvent.REMOVE_FROM_CART, product)
        assertEquals(3, ran.size)
    }

    @Test
    fun eachEventAsksForTheWebViewAndQueuesForTheNextOneAfterARelease() {
        val controller = ScriptsBridgeController()
        val ran = mutableListOf<String>()
        assertEquals(0, controller.sends)
        val first: (String) -> Unit = { ran += it }
        controller.attach(first)
        controller.pageFinished(first)
        controller.send(ScriptsEvent.PRODUCT_VIEW, product)
        controller.detach()
        controller.send(ScriptsEvent.ADD_TO_CART, product)
        assertEquals(2, controller.sends)
        assertEquals(listOf(1, 1), listOf(ran.size, controller.pendingCount))
        val second: (String) -> Unit = { ran += it }
        controller.attach(second)
        controller.pageFinished(second)
        assertEquals(listOf(2, 0), listOf(ran.size, controller.pendingCount))
    }

    @Test
    fun aReleasedViewFinishingLateKeepsTheQueueForTheNextView() {
        val controller = ScriptsBridgeController()
        val ran = mutableListOf<String>()
        val released: (String) -> Unit = { ran += "released" }
        controller.attach(released)
        controller.detach()
        controller.send(ScriptsEvent.PRODUCT_VIEW, product)
        controller.pageFinished(released)
        val next: (String) -> Unit = { ran += it }
        controller.attach(next)
        controller.pageFinished(released)
        controller.send(ScriptsEvent.ADD_TO_CART, product)
        assertEquals(listOf(0, 2), listOf(ran.size, controller.pendingCount))
        controller.pageFinished(next)
        assertEquals(listOf("productDetailsEvent", "addToCartEvent"), ran.map { it.substringAfter("window.").substringBefore(" ") })
    }

    @Test
    fun theWebViewIsWantedFromAnEventUntilItsRelease() {
        val controller = ScriptsBridgeController()
        assertFalse(controller.mounted)
        controller.send(ScriptsEvent.PRODUCT_VIEW, product)
        assertTrue(controller.mounted)
        controller.release()
        assertFalse(controller.mounted)
        controller.send(ScriptsEvent.PRODUCT_VIEW, product)
        assertTrue(controller.mounted)
        controller.close()
        assertFalse(controller.mounted)
        controller.send(ScriptsEvent.ADD_TO_CART, product)
        assertFalse(controller.mounted)
    }

    @Test
    fun eventsDropOnceTheStoreHasNoScripts() {
        val controller = ScriptsBridgeController()
        controller.send(ScriptsEvent.PRODUCT_VIEW, product)
        controller.close()
        controller.send(ScriptsEvent.ADD_TO_CART, product)
        assertEquals(0, controller.pendingCount)
    }
}
