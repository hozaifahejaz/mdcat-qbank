package com.markhorprep.app.ui.practice

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Icon
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import com.markhorprep.app.ui.components.Glyphs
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
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Switch
import androidx.compose.material3.SwitchDefaults
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.lifecycle.ViewModel
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewModelScope
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.navigation.NavHostController
import kotlinx.coroutines.Job
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch
import kotlinx.serialization.json.contentOrNull
import kotlinx.serialization.json.jsonPrimitive
import com.markhorprep.app.AppContainer
import com.markhorprep.app.ui.R
import com.markhorprep.app.ui.components.Chip
import com.markhorprep.app.ui.components.ErrorState
import com.markhorprep.app.ui.components.LinkButton
import com.markhorprep.app.ui.components.Loading
import com.markhorprep.app.ui.components.Note
import com.markhorprep.app.ui.components.PassLine
import com.markhorprep.app.ui.components.MainButton
import com.markhorprep.app.ui.components.TopBar
import com.markhorprep.app.ui.theme.Ex
import com.markhorprep.core.api.ApiError
import com.markhorprep.core.model.Bank
import com.markhorprep.core.model.Catalog
import com.markhorprep.core.model.Filter
import com.markhorprep.core.model.Pool
import com.markhorprep.core.model.StartRequest

/* The question count goes up and down in fives, 5 to 100 (the server's limit). */
const val COUNT_STEP = 5
const val COUNT_MAX = 100

data class PracticeState(
    val banks: List<Bank> = emptyList(),
    val bankId: String = "mdcat",
    val catalog: Catalog? = null,
    val sel: Selection = Selection.None,
    val tutor: Boolean = true,
    val timed: Boolean = false,
    val filters: Set<Filter> = emptySet(),
    val count: Int = 20,
    val pool: Pool? = null,
    val loading: Boolean = true,
    val error: String? = null,
    val starting: Boolean = false,
    val startError: String? = null,
    val needsPass: Boolean = false,
    val openTest: String? = null,
) {
    val bank: Bank? get() = banks.firstOrNull { it.id == bankId }
    val paid: Boolean get() = catalog?.paid ?: false
    /* How many questions the picks match: the pool when known, else the catalog's open count. */
    val match: Int get() = pool?.match(filters) ?: catalog.counts(sel.subjects, sel.chapters).open
    val starts: Int get() = minOf(count, match)
}

class PracticeViewModel(private val container: AppContainer, initialBank: String?) : ViewModel() {
    private val _state = MutableStateFlow(PracticeState())
    val state: StateFlow<PracticeState> = _state.asStateFlow()
    private var poolJob: Job? = null

    /* Set when a start succeeds: the sitting to open. */
    val started = MutableStateFlow<String?>(null)

    init {
        viewModelScope.launch {
            val bank = initialBank ?: container.prefs.lastBank() ?: "mdcat"
            container.study.cachedBanks()?.let { b -> _state.update { it.copy(banks = b, bankId = bank) } }
            try {
                val b = container.study.banks()
                _state.update { it.copy(banks = b, bankId = if (b.any { x -> x.id == bank }) bank else b.firstOrNull()?.id ?: "mdcat") }
                loadBank()
            } catch (e: ApiError) {
                _state.update { it.copy(loading = false, error = if (it.banks.isEmpty()) e.message else null) }
                if (_state.value.banks.isNotEmpty()) loadBank()
            }
        }
    }

    fun retry() { _state.update { it.copy(error = null, loading = true) }; viewModelScope.launch { runCatching { _state.update { s -> s.copy(banks = container.study.banks()) } }; loadBank() } }

    fun pickBank(id: String) {
        if (id == _state.value.bankId) return
        _state.update { it.copy(bankId = id, catalog = null, sel = Selection.None, pool = null) }
        viewModelScope.launch { container.prefs.setLastBank(id); loadBank() }
    }

    private suspend fun loadBank() {
        val id = _state.value.bankId
        _state.update { it.copy(loading = true) }
        container.study.cachedCatalog(id)?.let { c -> _state.update { if (it.bankId == id) it.copy(catalog = c) else it } }
        try {
            val c = container.study.catalog(id)
            _state.update { if (it.bankId == id) it.copy(catalog = c, loading = false, error = null) else it }
        } catch (e: ApiError) {
            _state.update { it.copy(loading = false, error = if (it.catalog == null) e.message else null) }
        }
        loadPool()
    }

    fun select(sel: Selection) { _state.update { it.copy(sel = sel, pool = null) }; loadPool() }

    private fun loadPool() {
        poolJob?.cancel()
        val s = _state.value
        poolJob = viewModelScope.launch {
            runCatching { container.study.pool(s.bankId, s.sel.subjects, s.sel.chapters) }.getOrNull()?.let { p ->
                _state.update { if (it.sel == s.sel && it.bankId == s.bankId) it.copy(pool = p) else it }
            }
        }
    }

    fun setTutor(v: Boolean) = _state.update { it.copy(tutor = v) }
    fun setTimed(v: Boolean) = _state.update { it.copy(timed = v) }
    fun toggleFilter(f: Filter) = _state.update { it.copy(filters = if (f in it.filters) it.filters - f else it.filters + f) }
    fun setCount(n: Int) = _state.update { it.copy(count = n) }

    fun start() {
        val s = _state.value
        _state.update { it.copy(starting = true, startError = null, needsPass = false, openTest = null) }
        viewModelScope.launch {
            try {
                val r = container.study.start(
                    StartRequest(
                        kind = "practice", bank = s.bankId, tutor = s.tutor, timed = s.timed, count = s.count,
                        filters = s.filters.map { it.wire }.ifEmpty { null },
                        subject = s.sel.subjects.singleOrNull(),
                        subjects = s.sel.subjects.takeIf { it.size > 1 },
                        chapters = s.sel.chapters.ifEmpty { null },
                    ),
                )
                started.value = r.id
            } catch (e: ApiError) {
                _state.update {
                    it.copy(
                        startError = e.message,
                        needsPass = e.code == "needs_pass",
                        openTest = if (e.code == "open_test") e.extra["attempt"]?.jsonPrimitive?.contentOrNull else null,
                    )
                }
            } finally { _state.update { it.copy(starting = false) } }
        }
    }
}

@Composable
fun PracticeScreen(container: AppContainer, nav: NavHostController, bank: String?) {
    val vm: PracticeViewModel = viewModel(key = "practice:$bank") { PracticeViewModel(container, bank) }
    val state by vm.state.collectAsStateWithLifecycle()
    val started by vm.started.collectAsStateWithLifecycle()
    LaunchedEffect(started) { started?.let { vm.started.value = null; nav.navigate(R.player(it)) } }
    val user by container.account.user.collectAsStateWithLifecycle()
    val offlineOn = container.config.config.value?.offline?.enabled == true && user?.isFree == false
    Column(Modifier.fillMaxSize()) {
        TopBar("Practice", actions = { if (offlineOn) LinkButton("Downloads", { nav.navigate(R.DOWNLOADS) }) })
        PracticeContent(
            state,
            onRetry = vm::retry, onBank = vm::pickBank, onSelect = vm::select, onTutor = vm::setTutor, onTimed = vm::setTimed,
            onFilter = vm::toggleFilter, onCount = vm::setCount, onStart = vm::start,
            onResume = { nav.navigate(R.player(it)) },
        )
    }
}

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun PracticeContent(
    state: PracticeState,
    onRetry: () -> Unit,
    onBank: (String) -> Unit,
    onSelect: (Selection) -> Unit,
    onTutor: (Boolean) -> Unit,
    onTimed: (Boolean) -> Unit,
    onFilter: (Filter) -> Unit,
    onCount: (Int) -> Unit,
    onStart: () -> Unit,
    onResume: (String) -> Unit,
) {
    val c = Ex.c
    val bank = state.bank
    when {
        state.error != null && bank == null -> { ErrorState(state.error, onRetry); return }
        bank == null -> { Loading(); return }
    }
    Box(Modifier.fillMaxSize()) {
        Column(
            Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(start = 16.dp, end = 16.dp, top = 4.dp, bottom = 96.dp),
            verticalArrangement = Arrangement.spacedBy(18.dp),
        ) {
            if (state.banks.size > 1) ExamSegments(state.banks, state.bankId, onBank)
            Column {
                Text("Subjects", style = MaterialTheme.typography.labelMedium, color = c.blue, fontWeight = FontWeight.Bold, modifier = Modifier.padding(bottom = 6.dp))
                if (state.catalog == null && state.loading) Loading(Modifier.height(120.dp))
                else ChapterPicker(bank!!, state.catalog, state.sel, state.paid, onSelect)
                if (!state.paid && state.catalog != null) {
                    val n = state.catalog.counts(state.sel.subjects, state.sel.chapters)
                    if (n.open < n.total) PassLine(Modifier.padding(top = 8.dp))
                }
            }
            Box(Modifier.fillMaxWidth().height(1.dp).background(c.line))
            Column {
                Row(Modifier.fillMaxWidth().height(56.dp), verticalAlignment = Alignment.CenterVertically) {
                    Text("Questions", style = MaterialTheme.typography.bodyLarge, color = c.ink, fontWeight = FontWeight.Medium, modifier = Modifier.weight(1f))
                    Stepper(state.count, onCount)
                }
                Toggle("Explain as I go", state.tutor, onTutor)
                Toggle("A minute a question", state.timed, onTimed)
            }
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Text("Only questions that are", style = MaterialTheme.typography.labelMedium, color = c.blue, fontWeight = FontWeight.Bold)
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Filter.entries.forEach { f ->
                        val n = state.pool?.count(f)
                        Chip("${f.label} ${n?.toString() ?: "…"}", f in state.filters, { onFilter(f) })
                    }
                }
                if (state.filters.isEmpty()) Text("Leave these off for every question.", style = MaterialTheme.typography.bodySmall, color = c.muted)
            }
            state.startError?.let {
                Note(it, if (state.needsPass) "warn" else "bad")
                if (state.needsPass) PassLine()
                state.openTest?.let { id -> MainButton("Resume that test", { onResume(id) }, dark = false, modifier = Modifier.fillMaxWidth()) }
            }
        }
        // Start stays at the bottom, above the tabs.
        MainButton(
            when { state.match == 0 -> "Nothing matches"; else -> "Start ${state.starts} question${if (state.starts == 1) "" else "s"}" },
            onStart, enabled = state.match > 0, busy = state.starting,
            modifier = Modifier.align(Alignment.BottomCenter).fillMaxWidth().padding(horizontal = 16.dp, vertical = 12.dp).height(56.dp),
        )
    }
}

/* The exams as one segmented control: rounded rectangle, the picked one soft blue with a tick. */
@Composable
fun ExamSegments(banks: List<Bank>, selected: String, onPick: (String) -> Unit) {
    val c = Ex.c
    val shape = RoundedCornerShape(12.dp)
    Row(Modifier.fillMaxWidth().height(44.dp).clip(shape).border(1.dp, c.outline, shape).selectableGroup()) {
        banks.forEachIndexed { i, b ->
            val on = b.id == selected
            if (i > 0) Box(Modifier.width(1.dp).fillMaxHeight().background(c.outline))
            Row(
                Modifier.weight(1f).fillMaxHeight().background(if (on) c.blueSoft else Color.Transparent).selectable(on, role = Role.Tab) { onPick(b.id) },
                horizontalArrangement = Arrangement.Center, verticalAlignment = Alignment.CenterVertically,
            ) {
                if (on) Icon(Glyphs.Tick, contentDescription = null, tint = c.blue, modifier = Modifier.padding(end = 6.dp).size(14.dp))
                Text(b.short, style = MaterialTheme.typography.labelMedium, color = if (on) c.blue else c.ink, fontWeight = if (on) FontWeight.Bold else FontWeight.SemiBold, maxLines = 1)
            }
        }
    }
}

@Composable
private fun Stepper(count: Int, onCount: (Int) -> Unit) {
    val c = Ex.c
    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
        StepButton("−", "Fewer questions", count > COUNT_STEP) { onCount((count - COUNT_STEP).coerceAtLeast(COUNT_STEP)) }
        Text("$count", style = MaterialTheme.typography.titleMedium, color = c.ink, fontWeight = FontWeight.Bold, textAlign = TextAlign.Center, modifier = Modifier.width(30.dp))
        StepButton("+", "More questions", count < COUNT_MAX) { onCount((count + COUNT_STEP).coerceAtMost(COUNT_MAX)) }
    }
}

@Composable
private fun StepButton(text: String, label: String, enabled: Boolean, onClick: () -> Unit) {
    val c = Ex.c
    val shape = RoundedCornerShape(12.dp)
    Box(
        Modifier.size(40.dp).clip(shape).border(1.dp, c.outline, shape).clickable(enabled = enabled, role = Role.Button, onClickLabel = label, onClick = onClick)
            .semantics { contentDescription = label },
        contentAlignment = Alignment.Center,
    ) { Text(text, style = MaterialTheme.typography.titleLarge, color = if (enabled) c.ink else c.faint) }
}

@Composable
private fun Toggle(title: String, on: Boolean, onChange: (Boolean) -> Unit) {
    val c = Ex.c
    Row(Modifier.fillMaxWidth().height(56.dp).toggleable(on, role = Role.Switch, onValueChange = onChange), verticalAlignment = Alignment.CenterVertically) {
        Text(title, style = MaterialTheme.typography.bodyLarge, color = c.ink, fontWeight = FontWeight.Medium, modifier = Modifier.weight(1f))
        Switch(on, null, colors = SwitchDefaults.colors(checkedTrackColor = c.blue, uncheckedTrackColor = c.bar, uncheckedBorderColor = c.outline, uncheckedThumbColor = c.outline))
    }
}
