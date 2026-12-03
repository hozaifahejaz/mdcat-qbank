package com.markhorprep.app.ui.player

import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.TextUnit
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.markhorprep.app.ui.components.LinkButton
import com.markhorprep.app.ui.theme.Ex
import com.markhorprep.app.ui.components.card
import com.markhorprep.core.model.FullQuestion
import com.markhorprep.core.model.Stats

val LETTERS = listOf("A", "B", "C", "D", "E")

/* Question text in three sizes, remembered on the phone. */
fun textSize(step: Int): TextUnit = when (step) { 1 -> 19.sp; 2 -> 21.sp; else -> 17.sp }

fun share(stats: Stats?, k: Int): Int? = if (stats != null && stats.n > 0) Math.round((stats.picks.getOrElse(k) { 0 } * 100f) / stats.n) else null

fun spent(seconds: Int): String = if (seconds < 60) "$seconds sec" else "${seconds / 60} min ${(seconds % 60).toString().padStart(2, '0')} sec"

@Composable
fun Stem(text: String, size: TextUnit) {
    // Plain text with its line breaks. Not selectable: question text is never copied out of the app.
    Text(text, style = MaterialTheme.typography.bodyLarge.copy(fontSize = size * 1.12f, lineHeight = size * 1.12f * 1.38f, fontWeight = FontWeight.Bold, letterSpacing = (-0.2).sp), color = Ex.c.ink)
}

/* How an option card is drawn: its fill, ring, text and letter circle. */
private data class Look(val bg: Color, val ring: Color, val fg: Color, val dotBg: Color, val dotFg: Color, val dotRing: Color, val ringWidth: Dp = 1.5.dp)

@Composable
private fun OptionCard(index: Int, text: String, look: Look, size: TextUnit, modifier: Modifier = Modifier, crossed: Boolean = false, extra: String? = null) {
    val c = Ex.c
    val shape = RoundedCornerShape(14.dp)
    Row(
        modifier.fillMaxWidth().heightIn(min = 54.dp).clip(shape).background(look.bg).border(look.ringWidth, look.ring, shape).padding(horizontal = 14.dp, vertical = 12.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Box(Modifier.size(28.dp).clip(CircleShape).background(look.dotBg).border(1.5.dp, look.dotRing, CircleShape), contentAlignment = Alignment.Center) {
            Text(LETTERS[index], style = MaterialTheme.typography.labelMedium, color = look.dotFg, fontWeight = FontWeight.Bold)
        }
        Spacer(Modifier.width(12.dp))
        Text(
            buildAnnotatedString {
                append(text)
                if (extra != null) withStyle(SpanStyle(color = c.muted, fontWeight = FontWeight.Medium)) { append("  $extra") }
            },
            style = MaterialTheme.typography.bodyLarge.copy(fontSize = size * 0.92f, lineHeight = size * 0.92f * 1.4f),
            fontWeight = FontWeight.SemiBold,
            color = if (crossed) c.faint else look.fg,
            textDecoration = if (crossed) TextDecoration.LineThrough else null,
        )
    }
}

/* One option before the answer is out. Long-press crosses it out (kept on the phone only). */
@OptIn(ExperimentalFoundationApi::class)
@Composable
fun OptionRow(index: Int, text: String, selected: Boolean, crossed: Boolean, size: TextUnit, enabled: Boolean, onClick: () -> Unit, onCross: () -> Unit) {
    val c = Ex.c
    val look = if (selected) Look(c.blueSoft, c.blue, c.ink, c.blue, c.onBlue, c.blue, 2.dp)
    else Look(c.card, c.line, c.ink, Color.Transparent, c.muted, c.outline)
    OptionCard(
        index, text, look, size, crossed = crossed,
        modifier = Modifier.clip(RoundedCornerShape(14.dp)).combinedClickable(enabled = enabled, role = Role.RadioButton, onClick = onClick, onLongClick = onCross, onLongClickLabel = "Cross out")
            .semantics { this.selected = selected },
    )
}

/* The options once the answer is out: green for the key, red for a wrong pick, the rest quiet, and how many students
   chose each. */
@Composable
fun AnsweredOptions(q: FullQuestion, chosen: Int?, stats: Stats?, size: TextUnit) {
    val c = Ex.c
    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        q.options.forEachIndexed { k, o ->
            val key = k == q.answer
            val mine = k == chosen
            val look = when {
                key -> Look(c.goodSoft, c.good, c.ink, c.good, Color.White, c.good)
                mine -> Look(c.badSoft, c.bad, c.ink, c.bad, Color.White, c.bad)
                else -> Look(c.card, c.line, c.muted, Color.Transparent, c.muted, c.line)
            }
            val p = share(stats, k)
            OptionCard(
                k, o, look, size, extra = p?.let { "$it%" },
                modifier = Modifier.semantics { contentDescription = when { key && mine -> "Your answer, correct"; key -> "Correct answer"; mine -> "Your answer, wrong"; else -> "" } },
            )
        }
    }
}

/* One line of result under the options: right or wrong, how other students did, and the time it took. */
@OptIn(ExperimentalLayoutApi::class)
@Composable
fun ResultStrip(q: FullQuestion, chosen: Int?, stats: Stats?, seconds: Int?) {
    val c = Ex.c
    val color = when { chosen == null -> c.warn; chosen == q.answer -> c.good; else -> c.bad }
    val verdict = when { chosen == null -> "Not answered"; chosen == q.answer -> "Correct"; else -> "Incorrect" }
    FlowRow(Modifier.fillMaxWidth().padding(horizontal = 2.dp), horizontalArrangement = Arrangement.spacedBy(28.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Column {
            Text(verdict, style = MaterialTheme.typography.titleMedium, color = color, fontWeight = FontWeight.Bold)
            Text(if (chosen != q.answer) "Answer ${LETTERS[q.answer]}" else "your answer", style = MaterialTheme.typography.bodySmall, color = c.muted)
        }
        share(stats, q.answer)?.let {
            Column {
                Text("$it%", style = MaterialTheme.typography.titleMedium, color = c.ink, fontWeight = FontWeight.Bold)
                Text("got it right", style = MaterialTheme.typography.bodySmall, color = c.muted)
            }
        }
        if (seconds != null && seconds > 0) Column {
            Text(spent(seconds), style = MaterialTheme.typography.titleMedium, color = c.ink, fontWeight = FontWeight.Bold)
            Text("time spent", style = MaterialTheme.typography.bodySmall, color = c.muted)
        }
    }
}

/* Why the key is right, why each other option is wrong, then where it comes from in the book. */
@OptIn(ExperimentalLayoutApi::class)
@Composable
fun Explanation(q: FullQuestion, chosen: Int?, size: TextUnit, onReport: (() -> Unit)? = null) {
    val c = Ex.c
    val body = MaterialTheme.typography.bodyLarge.copy(fontSize = size * 0.88f, lineHeight = size * 0.88f * 1.55f)
    Column(Modifier.fillMaxWidth().card(18.dp).padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Text(buildAnnotatedString {
            withStyle(SpanStyle(fontWeight = FontWeight.Bold, color = c.good)) { append("${LETTERS[q.answer]} is right. ") }
            append(q.why)
        }, style = body, color = c.ink)
        q.options.indices.filter { it != q.answer && q.wrongFor(it) != null }.forEach { i ->
            Text(buildAnnotatedString {
                withStyle(SpanStyle(fontWeight = FontWeight.Bold, color = if (i == chosen) c.bad else c.ink)) {
                    append("Why not ${LETTERS[i]}${if (i == chosen) " (your answer)" else ""}: ")
                }
                append(q.wrongFor(i)!!)
            }, style = body, color = c.muted)
        }
        if (q.source.isNotBlank()) Column {
            Text("Reference", style = MaterialTheme.typography.labelLarge, color = c.ink)
            Text(q.source, style = MaterialTheme.typography.bodyMedium, color = c.muted)
        }
        FlowRow(horizontalArrangement = Arrangement.spacedBy(28.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Tag("Subject", q.subject)
            if (q.chapter.isNotBlank()) Tag("Chapter", q.chapter)
            if (q.topic.isNotBlank()) Tag("Topic", q.topic)
            if (q.difficulty.isNotBlank()) Tag("Difficulty", q.difficulty.replaceFirstChar { it.uppercase() })
        }
        if (onReport != null) LinkButton("Report a problem with this question", onReport, color = c.muted)
    }
}

@Composable
private fun Tag(label: String, value: String) {
    Column {
        Text(value, style = MaterialTheme.typography.bodyMedium, color = Ex.c.ink, fontWeight = FontWeight.SemiBold)
        Text(label, style = MaterialTheme.typography.labelSmall, color = Ex.c.muted)
    }
}
