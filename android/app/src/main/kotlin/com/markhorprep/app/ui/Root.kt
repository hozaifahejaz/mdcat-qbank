package com.markhorprep.app.ui

import android.net.Uri
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.safeDrawing
import androidx.compose.foundation.layout.windowInsetsPadding
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.ui.Alignment
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.semantics.Role
import com.markhorprep.app.ui.components.Glyphs
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.unit.dp
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.compose.LocalLifecycleOwner
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.NavHostController
import androidx.navigation.NavType
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import androidx.navigation.navArgument
import kotlinx.coroutines.delay
import kotlinx.coroutines.isActive
import com.markhorprep.app.AppContainer
import com.markhorprep.app.ui.auth.ForgotScreen
import com.markhorprep.app.ui.auth.PhoneScreen
import com.markhorprep.app.ui.auth.SignInScreen
import com.markhorprep.app.ui.auth.SignUpScreen
import com.markhorprep.app.ui.device.DeviceLimitScreen
import com.markhorprep.app.ui.device.DevicesScreen
import com.markhorprep.app.ui.device.GateScreen
import com.markhorprep.app.ui.device.LockedScreen
import com.markhorprep.app.ui.home.HomeScreen
import com.markhorprep.app.ui.mocks.MocksScreen
import com.markhorprep.app.ui.more.DeleteAccountScreen
import com.markhorprep.app.ui.more.EditNameScreen
import com.markhorprep.app.ui.more.MoreScreen
import com.markhorprep.app.ui.offline.DownloadsScreen
import com.markhorprep.app.ui.player.OfflinePlayerScreen
import com.markhorprep.app.ui.player.PlayerScreen
import com.markhorprep.app.ui.practice.PracticeScreen
import com.markhorprep.app.ui.progress.BookmarksScreen
import com.markhorprep.app.ui.progress.HistoryScreen
import com.markhorprep.app.ui.progress.MistakesScreen
import com.markhorprep.app.ui.progress.ProgressScreen
import com.markhorprep.app.ui.review.LocalReviewScreen
import com.markhorprep.app.ui.review.ReviewScreen
import com.markhorprep.app.ui.start.BlockedScreen
import com.markhorprep.app.ui.start.SplashScreen
import com.markhorprep.app.ui.start.UpdateScreen
import com.markhorprep.app.ui.theme.Ex
import com.markhorprep.app.ui.theme.MarkhorPrepTheme
import com.markhorprep.app.work.SyncWorker
import com.markhorprep.core.api.SessionEvent
import com.markhorprep.core.model.CheckResult

object R {
    const val SPLASH = "splash"
    const val UPDATE = "update"
    const val BLOCKED = "blocked?msg={msg}"
    const val SIGNIN = "signin"
    const val SIGNUP = "signup"
    const val PHONE = "phone"
    const val FORGOT = "forgot"
    const val GATE = "gate"
    const val DEVICE_LIMIT = "device-limit"
    const val LOCKED = "locked"
    const val HOME = "home"
    const val PRACTICE = "practice?bank={bank}"
    const val MOCKS = "mocks"
    const val PROGRESS = "progress"
    const val MORE = "more"
    const val PLAYER = "player/{id}"
    const val REVIEW = "review/{id}"
    const val HISTORY = "history"
    const val MISTAKES = "mistakes"
    const val BOOKMARKS = "bookmarks"
    const val DEVICES = "devices"
    const val EDIT_NAME = "edit-name"
    const val DELETE = "delete-account"
    const val DOWNLOADS = "downloads"
    const val OFFLINE_PLAYER = "offline-player/{pack}"
    const val LOCAL_REVIEW = "local-review/{session}"

    fun practice(bank: String? = null) = if (bank == null) "practice" else "practice?bank=${Uri.encode(bank)}"
    fun player(id: String) = "player/${Uri.encode(id)}"
    fun review(id: String) = "review/${Uri.encode(id)}"
    fun blocked(msg: String) = "blocked?msg=${Uri.encode(msg)}"
    fun offlinePlayer(pack: String) = "offline-player/${Uri.encode(pack)}"
    fun localReview(session: String) = "local-review/${Uri.encode(session)}"

    val tabs = listOf(HOME, PRACTICE, MOCKS, MISTAKES)
    /* Screens a lock or sign-out shouldn't stack on top of. */
    val outside = setOf(SPLASH, UPDATE, BLOCKED, SIGNIN, SIGNUP, PHONE, FORGOT, GATE, DEVICE_LIMIT, LOCKED)
}

private data class Tab(val route: String, val label: String, val icon: ImageVector, val go: String)

/* Four tabs. Progress opens from Home, and the account and settings from the initial at the top of Home. */
private val tabs = listOf(
    Tab(R.HOME, "Home", Glyphs.Home, R.HOME),
    Tab(R.PRACTICE, "Practice", Glyphs.Practice, R.practice()),
    Tab(R.MOCKS, "Mocks", Glyphs.Mocks, R.MOCKS),
    Tab(R.MISTAKES, "Mistakes", Glyphs.Retry, R.MISTAKES),
)

/* Clears everything and opens [route]. */
fun NavHostController.reset(route: String) = navigate(route) { popUpTo(0) { inclusive = true }; launchSingleTop = true }

@Composable
fun MarkhorPrepRoot(container: AppContainer) {
    MarkhorPrepTheme {
        val nav = rememberNavController()
        val entry by nav.currentBackStackEntryAsState()
        val route = entry?.destination?.route

        // Answers from anywhere that move the student: signed out, locked by another device, app too old, refused phone.
        LaunchedEffect(Unit) {
            container.api.events.collect { e ->
                val here = nav.currentDestination?.route
                when (e) {
                    SessionEvent.SignedOut -> {
                        container.account.setUser(null)
                        container.forgetAccount()
                        if (here !in setOf(R.SIGNIN, R.SIGNUP, R.PHONE, R.FORGOT)) nav.reset(R.SIGNIN)
                    }
                    SessionEvent.Locked -> if (here != R.LOCKED) nav.navigate(R.LOCKED) { launchSingleTop = true }
                    SessionEvent.UpdateRequired -> nav.reset(R.UPDATE)
                    is SessionEvent.IntegrityFailed -> {
                        container.offline.wipePacks()
                        nav.reset(R.blocked(e.message))
                    }
                }
            }
        }

        // Coming to the front: check this phone is still the active device, renew offline packs, send what waits.
        val lifecycle = LocalLifecycleOwner.current.lifecycle
        LaunchedEffect(lifecycle) {
            lifecycle.repeatOnLifecycle(Lifecycle.State.STARTED) {
                if (nav.currentDestination?.route in R.outside || container.account.user.value == null) return@repeatOnLifecycle
                checkIn(container, nav)
                container.outbox.kick()
                SyncWorker.queue(container.app)
                if (container.account.user.value?.isFree == false && container.config.config.value?.offline?.enabled == true) {
                    runCatching { container.offline.renew() }
                }
            }
        }

        // During a test, check in every checkinSeconds.
        LaunchedEffect(route, lifecycle) {
            if (route != R.PLAYER) return@LaunchedEffect
            lifecycle.repeatOnLifecycle(Lifecycle.State.STARTED) {
                val every = (container.config.config.value?.checkinSeconds ?: 60).coerceAtLeast(15) * 1000L
                while (isActive) {
                    delay(every)
                    checkIn(container, nav)
                }
            }
        }

        val c = Ex.c
        val showTabs = route in R.tabs
        Column(Modifier.fillMaxSize().background(c.bg).windowInsetsPadding(WindowInsets.safeDrawing)) {
            Box(Modifier.weight(1f)) {
                NavHost(nav, startDestination = R.SPLASH) {
                    composable(R.SPLASH) { SplashScreen(container, nav) }
                    composable(R.UPDATE) { UpdateScreen() }
                    composable(R.BLOCKED, arguments = listOf(navArgument("msg") { type = NavType.StringType; defaultValue = "" })) {
                        BlockedScreen(it.arguments?.getString("msg").orEmpty(), container, nav)
                    }
                    composable(R.SIGNIN) { SignInScreen(container, nav) }
                    composable(R.SIGNUP) { SignUpScreen(container, nav) }
                    composable(R.PHONE) { PhoneScreen(container, nav) }
                    composable(R.FORGOT) { ForgotScreen(container, nav) }
                    composable(R.GATE) { GateScreen(container, nav) }
                    composable(R.DEVICE_LIMIT) { DeviceLimitScreen(container, nav) }
                    composable(R.LOCKED) { LockedScreen(container, nav) }
                    composable(R.HOME) { HomeScreen(container, nav) }
                    composable(R.PRACTICE, arguments = listOf(navArgument("bank") { type = NavType.StringType; nullable = true; defaultValue = null })) {
                        PracticeScreen(container, nav, it.arguments?.getString("bank"))
                    }
                    composable(R.MOCKS) { MocksScreen(container, nav) }
                    composable(R.PROGRESS) { ProgressScreen(container, nav) }
                    composable(R.MORE) { MoreScreen(container, nav) }
                    composable(R.PLAYER) { PlayerScreen(container, nav, it.arguments?.getString("id").orEmpty()) }
                    composable(R.REVIEW) { ReviewScreen(container, nav, it.arguments?.getString("id").orEmpty()) }
                    composable(R.HISTORY) { HistoryScreen(container, nav) }
                    composable(R.MISTAKES) { MistakesScreen(container, nav) }
                    composable(R.BOOKMARKS) { BookmarksScreen(container, nav) }
                    composable(R.DEVICES) { DevicesScreen(container, nav) }
                    composable(R.EDIT_NAME) { EditNameScreen(container, nav) }
                    composable(R.DELETE) { DeleteAccountScreen(container, nav) }
                    composable(R.DOWNLOADS) { DownloadsScreen(container, nav) }
                    composable(R.OFFLINE_PLAYER) { OfflinePlayerScreen(container, nav, it.arguments?.getString("pack").orEmpty()) }
                    composable(R.LOCAL_REVIEW) { LocalReviewScreen(container, nav, it.arguments?.getString("session").orEmpty()) }
                }
            }
            if (showTabs) {
                // The tab bar. The picked tab's icon sits on a soft blue rounded rectangle (not a pill).
                Row(Modifier.fillMaxWidth().background(c.bar).padding(top = 12.dp, bottom = 14.dp).selectableGroup()) {
                    tabs.forEach { t ->
                        val on = route == t.route
                        Column(
                            Modifier.weight(1f).selectable(on, role = Role.Tab, onClick = {
                                if (!on) nav.navigate(t.go) { popUpTo(R.HOME) { saveState = false }; launchSingleTop = true }
                            }),
                            horizontalAlignment = Alignment.CenterHorizontally,
                            verticalArrangement = Arrangement.spacedBy(4.dp),
                        ) {
                            Box(Modifier.size(56.dp, 32.dp).clip(RoundedCornerShape(10.dp)).background(if (on) c.blueSoft else Color.Transparent), contentAlignment = Alignment.Center) {
                                Icon(t.icon, contentDescription = null, tint = if (on) c.ink else c.muted, modifier = Modifier.size(22.dp))
                            }
                            Text(t.label, style = MaterialTheme.typography.labelSmall, color = if (on) c.ink else c.muted)
                        }
                    }
                }
            }
        }
    }
}


/* device/check: locked shows the Locked screen; idle claims again without asking. */
private suspend fun checkIn(container: AppContainer, nav: NavHostController) {
    val r = runCatching { container.account.check() }.getOrNull() ?: return
    when (r) {
        is CheckResult.Locked -> if (nav.currentDestination?.route != R.LOCKED) nav.navigate(R.LOCKED) { launchSingleTop = true }
        CheckResult.Idle -> runCatching { container.account.claim() }
        CheckResult.Active -> Unit
    }
}
