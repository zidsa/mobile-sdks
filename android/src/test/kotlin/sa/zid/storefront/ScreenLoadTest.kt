package sa.zid.storefront

import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.runBlocking
import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertFailsWith
import kotlin.test.assertNull

class ScreenLoadTest {
    private val reported = mutableListOf<Throwable>()

    @Test
    fun cancellationIsNotReported() {
        assertFailsWith<CancellationException> { runBlocking { loadOrReport<String>({ throw CancellationException("left composition") }, reported::add) } }
        assertEquals(emptyList(), reported)
    }

    @Test
    fun failureIsReported() {
        val failure = IllegalStateException("http 500")
        assertNull(runBlocking { loadOrReport<String>({ throw failure }, reported::add) })
        assertEquals(listOf<Throwable>(failure), reported)
    }

    @Test
    fun valueIsReturned() {
        assertEquals("ok", runBlocking { loadOrReport({ "ok" }, reported::add) })
        assertEquals(emptyList(), reported)
    }
}
