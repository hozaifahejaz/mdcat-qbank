package com.markhorprep.app.ui.player

import androidx.activity.compose.BackHandler
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.Bookmark
import androidx.compose.material.icons.filled.BookmarkBorder
import androidx.compose.material.icons.filled.Flag
import androidx.compose.material.icons.filled.FormatSize
import androidx.compose.material.icons.outlined.Flag
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.RadioButton
import androidx.compose.material3.RadioButtonDefaults
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.material.icons.filled.GridView
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.markhorprep.app.ui.components.Glyphs
import com.markhorprep.app.ui.components.card
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.NavHostController
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import com.markhorprep.app.AppContainer
import com.markhorprep.app.ui.R
import com.markhorprep.app.ui.components.ErrorState
import com.markhorprep.app.ui.components.Field
import com.markhorprep.app.ui.components.Loading
import com.markhorprep.app.ui.components.Note
import com.markhorprep.app.ui.components.MainButton
import com.markhorprep.app.ui.theme.Ex
import com.markhorprep.app.ui.watermark.Watermarked

val REPORT_REASONS = listOf(
    "The answer key is wrong", "More than one answer is correct", "The explanation is wrong or unclear", "Typo or formatting problem", "Something else",
)

@Composable
fun PlayerScreen(container: AppContainer, nav: NavHostController, id: String) {
    val vm: PlayerViewModel = viewModel(key = "player:$id") { PlayerViewModel(OnlineSource(container, id)) }
    Player(container, nav, vm)
}

@Composable
fun OfflinePlayerScreen(container: AppContainer, nav: NavHostController, packId: String) {
    val vm: PlayerViewModel = viewModel(key = "offline:$packId") { PlayerViewModel(OfflineSource(container, packId)) }
    Player(container, nav, vm)
}

@Composable
private fun Player(container: AppContainer, nav: NavHostController, vm: PlayerViewModel) {
    val state by vm.state.collectAsStateWithLifecycle()
    val size by container.prefs.textSize.collectAsState(initial = 0)
    val scope = rememberCoroutineScope()
    val user by container.account.user.collectAsStateWithLifecycle()

    LaunchedEffect(state.done) {
        when (val d = state.done) {
            is Done.Review -> nav.navigate(R.review(d.id)) { popUpTo(nav.currentDestination!!.route!!) { inclusive = true } }
            is Done.LocalReview -> nav.navigate(R.localReview(d.sessionId)) { popUpTo(nav.currentDestination!!.route!!) { inclusive = true } }
            Done.Back -> nav.popBackStack()
            null -> Unit
        }
    }

    var askLeave by remember { mutableStateOf(false) }
    val leave: () -> Unit = {
        if (state.offline) { vm.leave { nav.popBackStack() } } else { askLeave = true }
        Unit
    }
    BackHandler(enabled = state.done == null) { leave() }

    Watermarked(user?.id) {
        when {
            state.error != null -> Column(Modifier.fillMaxSize()) {
                PlayerTop("", state, null, size, onBack = { nav.popBackStack() }, onSize = {})
                ErrorState(state.error!!, onRetry = if (state.offline) null else vm::load)
            }
            state.loading || state.current == null -> Loading()
            else -> PlayerBody(
                state, size,
                secondsLeft = { vm.secondsLeft() },
                onBack = leave,
                onSize = { scope.launch { container.prefs.setTextSize((size + 1) % 3) } },
                vm = vm,
            )
        }
    }

    if (askLeave) AlertDialog(
        onDismissRequest = { askLeave = false },
        title = { Text("Leave this test?") },
        text = { Text("It stays open, so you can come back and finish it.") },
        confirmButton = { TextButton({ askLeave = false; nav.popBackStack() }) { Text("Leave") } },
        dismissButton = { TextButton({ askLeave = false }) { Text("Stay") } },
    )
}

@Composable
private fun PlayerTop(title: String, state: PlayerState, secondsLeft: (() -> Long?)?, size: Int, onBack: () -> Unit, onSize: () -> Unit, onFlag: (() -> Unit)? = null) {
    val c = Ex.c
    val cur = state.current
    Column(Modifier.background(c.bg).padding(horizontal = 8.dp)) {
        Row(Modifier.fillMaxWidth().height(64.dp), verticalAlignment = Alignment.CenterVertically) {
            IconButton(onClick = onBack) { Icon(Glyphs.Back, contentDescription = "Leave", tint = c.ink, modifier = Modifier.size(22.dp)) }
            Column(Modifier.weight(1f)) {
                if (state.items.isNotEmpty()) Text("${state.index + 1} of ${state.items.size}", style = MaterialTheme.typography.titleLarge, color = c.ink)
                if (title.isNotBlank()) Text(title, style = MaterialTheme.typography.bodySmall, color = c.muted, maxLines = 1)
            }
            if (secondsLeft != null && state.deadlineAt != null) Countdown(secondsLeft)
            IconButton(onClick = onSize) { Icon(Icons.Filled.FormatSize, contentDescription = "Text size ${size + 1} of 3", tint = c.muted) }
            if (onFlag != null && cur != null) IconButton(onClick = onFlag) {
                Icon(Glyphs.Flag, contentDescription = if (cur.flagged) "Unflag" else "Flag for review", tint = if (cur.flagged) c.warn else c.muted, modifier = Modifier.size(21.dp))
            }
        }
        if (state.items.isNotEmpty()) {
            val done = if (state.tutor) state.items.count { it.checked } else state.answeredCount
            Box(Modifier.fillMaxWidth().padding(horizontal = 8.dp).height(4.dp).clip(RoundedCornerShape(2.dp)).background(c.line)) {
                Box(Modifier.fillMaxWidth(done.toFloat() / state.items.size).height(4.dp).clip(RoundedCornerShape(2.dp)).background(c.blue))
            }
        }
    }
}

@Composable
private fun Countdown(secondsLeft: () -> Long?) {
    var left by remember { mutableLongStateOf(secondsLeft() ?: 0) }
    LaunchedEffect(Unit) { while (true) { left = secondsLeft() ?: 0; delay(500) } }
    val c = Ex.c
    Text(clock(left), style = MaterialTheme.typography.titleMedium, color = if (left < 60) c.bad else c.ink, fontWeight = FontWeight.Bold, modifier = Modifier.padding(horizontal = 8.dp))
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun PlayerBody(state: PlayerState, size: Int, secondsLeft: () -> Long?, onBack: () -> Unit, onSize: () -> Unit, vm: PlayerViewModel?) {
    val c = Ex.c
    val cur = state.current!!
    val ts = textSize(size)
    var navigator by remember { mutableStateOf(false) }
    var reporting by remember { mutableStateOf(false) }
    var confirm by remember { mutableStateOf(false) }
    val last = state.index == state.items.lastIndex

    Column(Modifier.fillMaxSize().background(c.bg)) {
        PlayerTop(state.title, state, secondsLeft, size, onBack, onSize, onFlag = { vm?.flag() })
        val scroll = rememberScrollState()
        LaunchedEffect(state.index) { scroll.scrollTo(0) }
        Column(Modifier.weight(1f).verticalScroll(scroll).padding(horizontal = 16.dp, vertical = 16.dp), verticalArrangement = Arrangement.spacedBy(16.dp)) {
            state.shortNote?.let { if (state.index == 0) Note(it) }
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text(listOf(cur.q.subject, cur.q.chapter).filter { it.isNotBlank() }.joinToString(" · "), style = MaterialTheme.typography.labelMedium, color = c.muted, modifier = Modifier.weight(1f), maxLines = 1)
                IconButton(onClick = { vm?.bookmark() }) {
                    Icon(if (cur.bookmarked) Icons.Filled.Bookmark else Icons.Filled.BookmarkBorder, contentDescription = if (cur.bookmarked) "Remove from saved" else "Save question", tint = if (cur.bookmarked) c.blue else c.muted)
                }
            }
            Stem(cur.q.stem, ts)
            val reveal = cur.reveal
            if (state.tutor && cur.checked && reveal != null) {
                AnsweredOptions(reveal, cur.answer, cur.stats, ts)
                ResultStrip(reveal, cur.answer, cur.stats, cur.seconds)
                Explanation(reveal, cur.answer, ts, onReport = { reporting = true })
            } else {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    cur.q.options.forEachIndexed { k, o ->
                        val selected = if (state.tutor) cur.picked == k else cur.answer == k
                        OptionRow(k, o, selected, k in state.crossed[cur.idx].orEmpty(), ts, enabled = !state.busy, onClick = { vm?.choose(k) }, onCross = { vm?.cross(k) })
                    }
                }
                if (!state.tutor) Text("Hold an option to cross it out.", style = MaterialTheme.typography.bodySmall, color = c.muted)
            }
            state.message?.let { Note(it, "warn") }
            Spacer(Modifier.height(8.dp))
        }
        // Bottom: back one question, the question grid, and the main step (Check, Next question, Finish or Submit).
        val answering = state.tutor && !cur.checked
        Row(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            SquareButton(Glyphs.Back, "Previous question", enabled = state.index > 0) { vm?.prev() }
            SquareButton(Icons.Filled.GridView, "All questions") { navigator = true }
            when {
                answering -> MainButton("Check answer", { vm?.check() }, enabled = cur.picked != null, busy = state.busy, modifier = Modifier.weight(1f).height(56.dp))
                !last -> MainButton(if (state.tutor) "Next question" else "Next", { vm?.next() }, modifier = Modifier.weight(1f).height(56.dp))
                state.tutor -> MainButton("Finish", { vm?.submit() }, busy = state.busy, modifier = Modifier.weight(1f).height(56.dp))
                else -> MainButton("Submit", { confirm = true }, busy = state.busy, modifier = Modifier.weight(1f).height(56.dp))
            }
        }
    }

    if (navigator) ModalBottomSheet(onDismissRequest = { navigator = false }, containerColor = c.card) {
        Navigator(state, secondsLeft) { i -> navigator = false; vm?.go(i) }
    }
    if (reporting) ModalBottomSheet(onDismissRequest = { reporting = false }, containerColor = c.card) {
        ReportSheet { reason, note -> reporting = false; vm?.report(reason, note) }
    }
    if (confirm) AlertDialog(
        onDismissRequest = { confirm = false },
        title = { Text("Submit this test?") },
        text = { Text("You've answered ${state.answeredCount} of ${state.items.size}. You can't change answers after submitting.") },
        confirmButton = { TextButton({ confirm = false; vm?.submit() }) { Text("Submit") } },
        dismissButton = { TextButton({ confirm = false }) { Text("Keep going") } },
    )
}

/* The whole test at a glance: the clock on a timed test, then a square per question. Answered is blue, flagged is
   amber, the one on screen has a blue ring; in tutor mode, right is green and wrong is red. */
@Composable
private fun Navigator(state: PlayerState, secondsLeft: () -> Long?, onPick: (Int) -> Unit) {
    val c = Ex.c
    Column(Modifier.padding(horizontal = 16.dp).padding(bottom = 28.dp).verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(16.dp)) {
        if (state.deadlineAt != null) Column(Modifier.fillMaxWidth(), horizontalAlignment = Alignment.CenterHorizontally) {
            var left by remember { mutableLongStateOf(secondsLeft() ?: 0) }
            LaunchedEffect(Unit) { while (true) { left = secondsLeft() ?: 0; delay(500) } }
            Text(clock(left), style = MaterialTheme.typography.displaySmall.copy(fontSize = 50.sp, fontWeight = FontWeight.Bold, fontFeatureSettings = "tnum"), color = if (left < 60) c.bad else c.ink)
            Text("left · ${state.answeredCount} of ${state.items.size} answered", style = MaterialTheme.typography.bodyMedium, color = c.muted)
        } else Text("Questions", style = MaterialTheme.typography.titleLarge, color = c.ink)
        Column(Modifier.fillMaxWidth().card(20.dp).padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
            state.items.chunked(10).forEachIndexed { r, row ->
                Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    row.forEachIndexed { k, it ->
                        val i = r * 10 + k
                        val right = it.checked && it.reveal != null && it.answer == it.reveal.answer
                        val wrong = it.checked && it.reveal != null && it.answer != it.reveal.answer
                        val (bg, fg) = when {
                            right -> c.good to Color.White
                            wrong -> c.bad to Color.White
                            it.flagged -> c.warn to Color.White
                            it.answer != null -> c.blue to Color.White
                            else -> Color.Transparent to c.muted
                        }
                        val shape = RoundedCornerShape(8.dp)
                        Box(
                            Modifier.weight(1f).aspectRatio(1f).clip(shape).background(if (i == state.index) Color.Transparent else bg)
                                .border(if (i == state.index) 2.dp else 1.5.dp, if (i == state.index) c.blue else if (bg == Color.Transparent) c.line else Color.Transparent, shape)
                                .clickable(onClickLabel = "Go to question ${i + 1}") { onPick(i) },
                            contentAlignment = Alignment.Center,
                        ) { Text("${i + 1}", style = MaterialTheme.typography.labelSmall, fontWeight = FontWeight.Bold, color = if (i == state.index) c.blue else fg) }
                    }
                    repeat(10 - row.size) { Spacer(Modifier.weight(1f)) }
                }
            }
            Row(Modifier.padding(top = 8.dp), horizontalArrangement = Arrangement.spacedBy(16.dp)) {
                if (state.tutor) { Key(c.good, "Right"); Key(c.bad, "Wrong") } else Key(c.blue, "Answered")
                Key(c.warn, "Flagged")
                Key(null, "Not yet")
            }
        }
    }
}

@Composable
private fun Key(color: Color?, label: String) {
    val c = Ex.c
    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
        Box(Modifier.size(10.dp).clip(RoundedCornerShape(3.dp)).background(color ?: Color.Transparent).border(if (color == null) 1.5.dp else 0.dp, c.line, RoundedCornerShape(3.dp)))
        Text(label, style = MaterialTheme.typography.labelSmall, color = c.muted, fontWeight = FontWeight.Medium)
    }
}

@Composable
private fun SquareButton(icon: ImageVector, label: String, enabled: Boolean = true, onClick: () -> Unit) {
    val c = Ex.c
    val shape = RoundedCornerShape(16.dp)
    Box(
        Modifier.size(56.dp).clip(shape).border(1.dp, c.outline, shape).clickable(enabled = enabled, role = Role.Button, onClick = onClick).semantics { contentDescription = label },
        contentAlignment = Alignment.Center,
    ) { Icon(icon, contentDescription = null, tint = if (enabled) c.ink else c.faint, modifier = Modifier.size(22.dp)) }
}

private fun clock(left: Long): String {
    val h = left / 3600; val m = (left % 3600) / 60; val s = left % 60
    return if (h > 0) "%d:%02d:%02d".format(h, m, s) else "%d:%02d".format(m, s)
}

@Composable
private fun ReportSheet(onSend: (String, String) -> Unit) {
    val c = Ex.c
    var reason by remember { mutableStateOf<String?>(null) }
    var note by remember { mutableStateOf("") }
    Column(Modifier.padding(horizontal = 18.dp).padding(bottom = 28.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text("Report a problem", style = MaterialTheme.typography.titleLarge, color = c.ink)
        REPORT_REASONS.forEach { r ->
            Row(Modifier.fillMaxWidth().selectable(reason == r, onClick = { reason = r }), verticalAlignment = Alignment.CenterVertically) {
                RadioButton(reason == r, onClick = { reason = r }, colors = RadioButtonDefaults.colors(selectedColor = c.blue))
                Text(r, style = MaterialTheme.typography.bodyLarge, color = c.ink)
            }
        }
        Field(note, { note = it.take(1000) }, "Anything else? (optional)")
        MainButton("Send", { onSend(reason!!, note) }, enabled = reason != null, modifier = Modifier.fillMaxWidth())
    }
}
