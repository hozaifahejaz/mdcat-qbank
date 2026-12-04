package com.markhorprep.app.ui.practice

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.ExpandLess
import androidx.compose.material.icons.filled.ExpandMore
import androidx.compose.material.icons.filled.Lock
import androidx.compose.material3.Checkbox
import androidx.compose.material3.CheckboxDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TriStateCheckbox
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.state.ToggleableState
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.foundation.layout.size
import com.markhorprep.app.ui.theme.Ex
import com.markhorprep.app.ui.theme.subject
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.draw.clip
import com.markhorprep.core.model.Bank
import com.markhorprep.core.model.Catalog

/* What the student picked, as on the website: some whole subjects, or some chapters of one subject. */
sealed interface Selection {
    data class Subjects(val set: Set<String>) : Selection
    data class Chapters(val subject: String, val set: Set<String>) : Selection

    val subjects: List<String> get() = when (this) { is Subjects -> set.toList(); is Chapters -> listOf(subject) }
    val chapters: List<String> get() = when (this) { is Subjects -> emptyList(); is Chapters -> set.toList() }

    fun toggleSubject(s: String): Selection {
        val set = (this as? Subjects)?.set ?: emptySet()
        return Subjects(if (s in set) set - s else set + s)
    }

    fun toggleChapter(bank: Bank, s: String, c: String): Selection {
        val cur = (this as? Chapters)?.takeIf { it.subject == s }?.set ?: emptySet()
        val set = if (c in cur) cur - c else cur + c
        val all = bank.subjects.firstOrNull { it.name == s }?.chapters.orEmpty()
        // Every chapter ticked is the whole book; none ticked is nothing.
        return when {
            set.size == all.size -> Subjects(setOf(s))
            set.isEmpty() -> Subjects(emptySet())
            else -> Chapters(s, set)
        }
    }

    /* The words for the Start bar. */
    fun summary(noun: String = "subject"): String = when (this) {
        is Chapters -> "$subject · ${if (set.size == 1) set.first() else "${set.size} chapters"}"
        is Subjects -> when {
            set.isEmpty() -> "All ${noun}s"
            set.size <= 2 -> set.joinToString(" + ")
            else -> "${set.size} ${noun}s"
        }
    }

    companion object { val None: Selection = Subjects(emptySet()) }
}

/* Counts from the catalog for some subjects and chapters (lib/study.ts openCount and friends). */
data class Counts(val open: Int, val total: Int, val answered: Int, val correct: Int)

fun Catalog?.counts(subjects: List<String>, chapters: List<String> = emptyList()): Counts {
    val rows = this?.chapters.orEmpty().filter { (subjects.isEmpty() || it.subject in subjects) && (chapters.isEmpty() || it.chapter in chapters) }
    return Counts(rows.sumOf { it.open }, rows.sumOf { it.total }, rows.sumOf { it.answered }, rows.sumOf { it.correct })
}

@Composable
fun ChapterPicker(bank: Bank, catalog: Catalog?, sel: Selection, paid: Boolean, onChange: (Selection) -> Unit) {
    val c = Ex.c
    var open by remember(bank.id) { mutableStateOf(setOf<String>()) }
    Column(Modifier.fillMaxWidth()) {
        bank.subjects.forEachIndexed { i, s ->
            val checked = sel is Selection.Subjects && s.name in sel.set
            val partial = sel is Selection.Chapters && sel.subject == s.name
            val expanded = s.name in open
            val n = catalog.counts(listOf(s.name))
            Row(Modifier.fillMaxWidth().clickable { onChange(sel.toggleSubject(s.name)) }.padding(start = 0.dp, end = 0.dp, top = 2.dp, bottom = 2.dp), verticalAlignment = Alignment.CenterVertically) {
                TriStateCheckbox(
                    state = if (checked) ToggleableState.On else if (partial) ToggleableState.Indeterminate else ToggleableState.Off,
                    onClick = { onChange(sel.toggleSubject(s.name)) },
                    colors = CheckboxDefaults.colors(checkedColor = c.blue),
                )
                Column(Modifier.weight(1f)) {
                    Text(s.name, style = MaterialTheme.typography.bodyLarge, color = c.ink, fontWeight = FontWeight.Medium)
                    val picked = if (partial) " · ${(sel as Selection.Chapters).set.size} picked" else ""
                    Text("${s.chapters.size} chapters$picked", style = MaterialTheme.typography.bodySmall, color = c.muted)
                }
                Score(n, paid)
                Box(Modifier.padding(start = 10.dp).size(10.dp).clip(RoundedCornerShape(3.dp)).background(c.subject(s.name)))
                IconButton(onClick = { open = if (expanded) open - s.name else open + s.name }) {
                    Icon(if (expanded) Icons.Filled.ExpandLess else Icons.Filled.ExpandMore, contentDescription = if (expanded) "Hide ${s.name} chapters" else "Show ${s.name} chapters", tint = c.muted)
                }
            }
            if (expanded) {
                s.chapters.forEachIndexed { k, ch ->
                    val on = checked || (partial && ch in (sel as Selection.Chapters).set)
                    Row(Modifier.fillMaxWidth().clickable { onChange(sel.toggleChapter(bank, s.name, ch)) }.padding(start = 24.dp, end = 68.dp), verticalAlignment = Alignment.CenterVertically) {
                        Checkbox(on, onCheckedChange = { onChange(sel.toggleChapter(bank, s.name, ch)) }, colors = CheckboxDefaults.colors(checkedColor = c.blue))
                        Text("${k + 1}. $ch", Modifier.weight(1f).padding(vertical = 10.dp), style = MaterialTheme.typography.bodyMedium, color = c.ink)
                        Score(catalog.counts(listOf(s.name), listOf(ch)), paid)
                    }
                }
            }
        }
    }
}

/* Questions in a book or chapter. A free account sees how many are open to it, with a lock when some aren't. */
@Composable
private fun Score(n: Counts, paid: Boolean) {
    val c = Ex.c
    Row(verticalAlignment = Alignment.CenterVertically) {
        if (!paid && n.open < n.total) Icon(Icons.Filled.Lock, contentDescription = null, tint = c.muted, modifier = Modifier.padding(end = 4.dp).size(14.dp))
        Text(if (paid) "${n.total}" else "${n.open}", style = MaterialTheme.typography.labelMedium, color = c.muted, fontWeight = FontWeight.SemiBold)
    }
}
