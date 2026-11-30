package sa.zid.storefront

import androidx.compose.ui.test.assertCountEquals
import androidx.compose.ui.test.hasClickAction
import androidx.compose.ui.test.junit4.createComposeRule
import androidx.compose.ui.test.onAllNodesWithText
import androidx.compose.ui.test.onNodeWithText
import androidx.compose.ui.test.performClick
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import kotlin.test.assertEquals

@RunWith(RobolectricTestRunner::class)
class ZidScreenTest {
    @get:Rule val compose = createComposeRule()

    private fun banner(action: Action?, onAction: (Action) -> Unit = {}) = compose.setContent {
        ZidScreen(
            storefront = Storefront("store-a.zid.store"),
            screen = Screen(version = 1, blocks = listOf(BannerBlock(listOf(BannerSlide(image = "", title = LocalizedText(mapOf("en" to "Shop now")), action = action))))),
            onAction = onAction,
        )
    }

    @Test fun bannerSlideTapDispatchesItsAction() {
        val got = mutableListOf<Action>()
        banner(Action.OpenScreen("products")) { got += it }
        compose.onNodeWithText("Shop now").performClick()
        assertEquals(listOf<Action>(Action.OpenScreen("products")), got)
    }

    @Test fun bannerSlideWithoutActionIsNotClickable() {
        banner(null)
        compose.onAllNodesWithText("Shop now").assertCountEquals(1)
        compose.onAllNodes(hasClickAction()).assertCountEquals(0)
    }
}
