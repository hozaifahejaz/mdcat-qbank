package com.markhorprep.app.ui.home

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.navigation.NavHostController
import com.markhorprep.app.AppContainer
import com.markhorprep.app.ui.Load
import com.markhorprep.app.ui.R
import com.markhorprep.app.ui.components.ErrorState
import com.markhorprep.app.ui.components.Loading
import com.markhorprep.app.ui.components.MainButton
import com.markhorprep.app.ui.components.Note
import com.markhorprep.app.ui.components.SubjectTile
import com.markhorprep.app.ui.components.card
import com.markhorprep.app.ui.components.pct
import com.markhorprep.app.ui.rememberLoad
import com.markhorprep.app.ui.theme.Ex
import com.markhorprep.app.ui.theme.subject
import com.markhorprep.core.model.Bank
import com.markhorprep.core.model.Dashboard
import com.markhorprep.app.R as Res

data class HomeData(val banks: List<Bank>, val dashboard: Dashboard)

@Composable
fun HomeScreen(container: AppContainer, nav: NavHostController) {
    val vm = rememberLoad(
        "home",
        cached = {
            val b = container.study.cachedBanks()
            val d = container.study.cachedDashboard()
            if (b != null && d != null) HomeData(b, d) else null
        },
        fresh = { HomeData(container.study.banks(), container.study.dashboard()) },
    )
    val state by vm.state.collectAsStateWithLifecycle()
    val user by container.account.user.collectAsStateWithLifecycle()
    val offlineOn = container.config.config.value?.offline?.enabled == true && user?.isFree == false
    HomeContent(
        state, user?.name.orEmpty(), offlineOn,
        onRetry = vm::refresh,
        onResume = { id -> nav.navigate(R.player(id)) },
        onPractice = { bank -> nav.navigate(R.practice(bank)) { popUpTo(R.HOME); launchSingleTop = true } },
        onProgress = { nav.navigate(R.PROGRESS) { launchSingleTop = true } },
        onDownloads = { nav.navigate(R.DOWNLOADS) },
        onAccount = { nav.navigate(R.MORE) { launchSingleTop = true } },
    )
}

@Composable
fun HomeContent(
    state: Load<HomeData>,
    name: String,
    offlineOn: Boolean,
    onRetry: () -> Unit,
    onResume: (String) -> Unit,
    onPractice: (String?) -> Unit,
    onProgress: () -> Unit,
    onDownloads: () -> Unit,
    onAccount: () -> Unit,
) {
    val c = Ex.c
    val data = state.data
    Column(Modifier.fillMaxSize()) {
        Header(name, onAccount)
        when {
            data == null && state.error != null -> {
                if (state.offline && offlineOn) Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                    Note("You're offline. Your downloads still work.", "warn")
                    MainButton("Open downloads", onDownloads, modifier = Modifier.fillMaxWidth())
                } else ErrorState(state.error, onRetry)
            }
            data == null -> Loading()
            else -> Column(
                Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(horizontal = 16.dp).padding(bottom = 20.dp),
                verticalArrangement = Arrangement.spacedBy(18.dp),
            ) {
                if (state.offline) {
                    Note(if (offlineOn) "You're offline. Your downloads still work." else "You're offline. Showing what you saw last.", "warn")
                    if (offlineOn) MainButton("Open downloads", onDownloads, dark = false, modifier = Modifier.fillMaxWidth())
                }
                Column {
                    Text(today(), style = MaterialTheme.typography.labelMedium, color = c.muted, fontWeight = FontWeight.Medium)
                    Text(if (name.isBlank()) "Hi" else "Hi, ${name.trim().substringBefore(' ')}", style = MaterialTheme.typography.headlineMedium, color = c.ink)
                }
                ResumeCard(data.dashboard, onResume, onStart = { onPractice(data.dashboard.bank) })
                Stats(data.dashboard, onProgress)
                Subjects(data.dashboard, onPick = { onPractice(data.dashboard.bank) })
            }
        }
    }
}

@Composable
private fun Header(name: String, onAccount: () -> Unit) {
    val c = Ex.c
    Row(Modifier.fillMaxWidth().height(64.dp).padding(horizontal = 16.dp), verticalAlignment = Alignment.CenterVertically) {
        Icon(painterResource(Res.drawable.ic_logo), contentDescription = null, tint = c.blue, modifier = Modifier.height(28.dp))
        Spacer(Modifier.size(10.dp))
        Text("Markhor Prep", style = MaterialTheme.typography.titleLarge, color = c.ink, fontWeight = FontWeight.ExtraBold, modifier = Modifier.weight(1f))
        Box(
            Modifier.size(40.dp).clip(CircleShape).background(c.blueSoft).clickable(role = Role.Button, onClick = onAccount).semantics { contentDescription = "Account and settings" },
            contentAlignment = Alignment.Center,
        ) {
            Text(name.trim().take(1).uppercase().ifEmpty { "·" }, style = MaterialTheme.typography.titleSmall, color = c.blue, fontWeight = FontWeight.Bold)
        }
    }
}

/* The open test to go back to, or a way to start one. */
@Composable
private fun ResumeCard(d: Dashboard, onResume: (String) -> Unit, onStart: () -> Unit) {
    val r = d.resume
    val id = r?.attemptId
    val blue = Ex.c.blue
    Column(
        Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(blue).padding(20.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp),
    ) {
        val soft = Color.White.copy(alpha = .8f)
        if (r != null && id != null) {
            Text("Pick up where you stopped", style = MaterialTheme.typography.labelMedium, color = soft, fontWeight = FontWeight.Medium)
            Column {
                Text(r.title, style = MaterialTheme.typography.headlineSmall, color = Color.White, fontWeight = FontWeight.ExtraBold, maxLines = 2)
                Text("${r.done} of ${r.total} answered", style = MaterialTheme.typography.bodyMedium, color = soft)
            }
            Box(Modifier.fillMaxWidth().height(6.dp).clip(RoundedCornerShape(4.dp)).background(Color.White.copy(alpha = .25f))) {
                Box(Modifier.fillMaxWidth(if (r.total > 0) r.done.toFloat() / r.total else 0f).height(6.dp).clip(RoundedCornerShape(4.dp)).background(Color.White))
            }
            WhiteButton("Continue") { onResume(id) }
        } else {
            Text(if (d.dailyGoal > 0) "Today's goal: ${d.dailyGoal} questions" else "Ready when you are", style = MaterialTheme.typography.labelMedium, color = soft, fontWeight = FontWeight.Medium)
            Text("Build a test from any chapter", style = MaterialTheme.typography.headlineSmall, color = Color.White, fontWeight = FontWeight.ExtraBold)
            WhiteButton("Start practicing", onStart)
        }
    }
}

@Composable
private fun WhiteButton(text: String, onClick: () -> Unit) {
    Box(
        Modifier.fillMaxWidth().heightIn(min = 48.dp).clip(RoundedCornerShape(12.dp)).background(Color.White).clickable(role = Role.Button, onClick = onClick),
        contentAlignment = Alignment.Center,
    ) { Text(text, style = MaterialTheme.typography.labelLarge, color = Color(0xFF2F55F0)) }
}

@Composable
private fun Stats(d: Dashboard, onClick: () -> Unit) {
    val c = Ex.c
    val today = d.daily.lastOrNull()?.answered ?: 0
    val week = d.daily.takeLast(7)
    val answered = week.sumOf { it.answered }
    val right = if (answered > 0) "${pct(week.sumOf { it.correct }, answered)}%" else "–"
    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
        Stat("$today", "answered today", c.ink, Modifier.weight(1f), onClick)
        Stat(right, "right this week", if (answered > 0) c.good else c.muted, Modifier.weight(1f), onClick)
    }
}

@Composable
private fun Stat(value: String, label: String, color: Color, modifier: Modifier, onClick: () -> Unit) {
    val c = Ex.c
    Column(modifier.card(18.dp).clickable(onClickLabel = "See progress", onClick = onClick).padding(16.dp)) {
        Text(value, style = MaterialTheme.typography.headlineMedium, color = color)
        Text(label, style = MaterialTheme.typography.bodySmall, color = c.muted)
    }
}

/* Each subject's tile with how much of it has been done. */
@Composable
private fun Subjects(d: Dashboard, onPick: (String) -> Unit) {
    val c = Ex.c
    if (d.subjects.isEmpty()) return
    Column(verticalArrangement = Arrangement.spacedBy(4.dp)) {
        Text("Subjects", style = MaterialTheme.typography.titleMedium, color = c.ink, fontWeight = FontWeight.Bold, modifier = Modifier.padding(bottom = 4.dp))
        d.subjects.forEach { s ->
            val available = s.chapters.sumOf { it.available }
            val done = if (available > 0) (s.answered.toFloat() / available).coerceIn(0f, 1f) else 0f
            Row(
                Modifier.fillMaxWidth().clip(RoundedCornerShape(12.dp)).clickable { onPick(s.subject) }.padding(vertical = 5.dp),
                verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp),
            ) {
                SubjectTile(s.subject, 38.dp)
                Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(7.dp)) {
                    Row {
                        Text(s.subject, style = MaterialTheme.typography.titleSmall, color = c.ink, modifier = Modifier.weight(1f))
                        Text("${Math.round(done * 100)}%", style = MaterialTheme.typography.bodySmall, color = c.muted, fontWeight = FontWeight.Medium)
                    }
                    Box(Modifier.fillMaxWidth().height(5.dp).clip(RoundedCornerShape(3.dp)).background(c.line)) {
                        Box(Modifier.fillMaxWidth(done).height(5.dp).clip(RoundedCornerShape(3.dp)).background(c.subject(s.subject)))
                    }
                }
            }
        }
    }
}

private fun today(): String = runCatching {
    java.time.LocalDate.now().dayOfWeek.getDisplayName(java.time.format.TextStyle.FULL, java.util.Locale.UK)
}.getOrDefault("")
