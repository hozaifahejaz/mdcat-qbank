package com.markhorprep.app.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Icon
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.graphics.vector.PathParser
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import com.markhorprep.app.ui.theme.Ex
import com.markhorprep.app.ui.theme.subject

/* Line icons drawn on a 24-unit grid, the same strokes as the app design and the website's subject marks. */
object Glyphs {
    private fun line(name: String, d: String, width: Float = 1.9f): ImageVector = ImageVector.Builder(name, 24.dp, 24.dp, 24f, 24f)
        .addPath(
            pathData = PathParser().parsePathString(d).toNodes(),
            stroke = SolidColor(Color.Black),
            strokeLineWidth = width,
            strokeLineCap = StrokeCap.Round,
            strokeLineJoin = StrokeJoin.Round,
        ).build()

    val Dna = line("dna", "M7 3c0 6 10 6 10 12s-10 3-10 6M17 3c0 6-10 6-10 12s10 3 10 6M8.5 6h7M8.5 18h7M10 9.5h4")
    val Flask = line("flask", "M9 3h6M10 3v6l-5 9a2 2 0 0 0 1.8 3h10.4A2 2 0 0 0 19 18l-5-9V3M7.5 14h9")
    val Atom = line("atom", "M12 3c-2.5 0-4 4-4 9s1.5 9 4 9 4-4 4-9-1.5-9-4-9zM4.2 7.5c-1.2 2.2 1.6 5.6 6.1 8.2s8.8 3.2 10-1M19.8 7.5c-1.2-2.2-5.5-1.6-10 1s-7.3 6-6.1 8.2")
    val Book = line("book", "M5 4.5A1.5 1.5 0 0 1 6.5 3H19v15H6.5A1.5 1.5 0 0 0 5 19.5zM5 19.5A1.5 1.5 0 0 0 6.5 21H19M9 7h6")
    val Bulb = line("bulb", "M9 18h6M10 21h4M12 3a6 6 0 0 0-3.5 10.9c.6.5 1 1.2 1 2.1h5c0-.9.4-1.6 1-2.1A6 6 0 0 0 12 3z")
    val Sigma = line("sigma", "M17 5H7l6 7-6 7h10")

    val Home = line("home", "M4 10.5L12 4l8 6.5V20h-5v-6h-6v6H4z")
    val Practice = line("practice", "M12 3l9 5-9 5-9-5zM3 13l9 5 9-5")
    val Mocks = line("mocks", "M12 13m-7 0a7 7 0 1 0 14 0a7 7 0 1 0-14 0M12 13V9.5M10 3h4")
    val Retry = line("retry", "M4 12a8 8 0 1 0 2.5-5.8M4 4v4.5h4.5")
    val Back = line("back", "M19 12H5M11 6l-6 6 6 6", 2f)
    val Close = line("close", "M6 6l12 12M18 6L6 18", 2f)
    val Flag = line("flag", "M6 21V4M6 4h10l-2 4 2 4H6")
    val Chevron = line("chevron", "M9 6l6 6-6 6", 2.2f)
    val Tick = line("tick", "M5 12.5l4.5 4.5L19 7.5", 3f)

    fun forSubject(name: String): ImageVector = when {
        name.startsWith("Bio", true) -> Dna
        name.startsWith("Chem", true) -> Flask
        name.startsWith("Phys", true) -> Atom
        name.startsWith("Eng", true) -> Book
        name.startsWith("Math", true) -> Sigma
        else -> Bulb
    }
}

/* A subject's mark: its line icon in white on a tile of the subject's colour. */
@Composable
fun SubjectTile(subject: String, size: Dp = 40.dp, modifier: Modifier = Modifier) {
    val c = Ex.c
    Box(modifier.size(size).clip(RoundedCornerShape(size * 0.3f)).background(c.subject(subject)), contentAlignment = Alignment.Center) {
        Icon(Glyphs.forSubject(subject), contentDescription = null, tint = Color.White, modifier = Modifier.size(size / 2))
    }
}
