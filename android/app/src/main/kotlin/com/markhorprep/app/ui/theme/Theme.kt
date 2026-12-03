package com.markhorprep.app.ui.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.markhorprep.app.R

/* The app's colours, the same tokens as the website's new look, light and dark. */
@Immutable
data class ExColors(
    val bg: Color, val card: Color, val bar: Color, val ink: Color, val muted: Color, val faint: Color, val line: Color, val outline: Color,
    val blue: Color, val blueSoft: Color, val onBlue: Color,
    val good: Color, val goodSoft: Color, val bad: Color, val badSoft: Color, val warn: Color, val warnSoft: Color,
    val english: Color, val reasoning: Color, val dark: Boolean,
) {
    /* Kept for screens that still use the older names. */
    val pill: Color get() = blue
    val onPill: Color get() = onBlue
    val sky: Color get() = blueSoft
}

val LightColors = ExColors(
    bg = Color(0xFFFAFAFA), card = Color(0xFFFFFFFF), bar = Color(0xFFF1F1F3), ink = Color(0xFF0F1115), muted = Color(0xFF6B6F76),
    faint = Color(0xFF8D9097), line = Color(0xFFECECEC), outline = Color(0xFFC9CBD1),
    blue = Color(0xFF2F55F0), blueSoft = Color(0xFFE3E8FF), onBlue = Color.White,
    good = Color(0xFF11804A), goodSoft = Color(0xFFE4F4EA), bad = Color(0xFFCC2F2F), badSoft = Color(0xFFFDECEB),
    warn = Color(0xFFB06A00), warnSoft = Color(0xFFFFF1DE), english = Color(0xFF7A4FE0), reasoning = Color(0xFFA88700), dark = false,
)

val DarkColors = ExColors(
    bg = Color(0xFF0C0D0F), card = Color(0xFF16171A), bar = Color(0xFF141518), ink = Color(0xFFF2F2F0), muted = Color(0xFF9A9CA3),
    faint = Color(0xFF5D6068), line = Color(0xFF26272C), outline = Color(0xFF3A3C43),
    blue = Color(0xFF5B78FF), blueSoft = Color(0xFF1A2142), onBlue = Color.White,
    good = Color(0xFF48D08A), goodSoft = Color(0xFF12271B), bad = Color(0xFFFF7272), badSoft = Color(0xFF2E1717),
    warn = Color(0xFFF0AA45), warnSoft = Color(0xFF2B2112), english = Color(0xFFA083FF), reasoning = Color(0xFFD9B300), dark = true,
)

val LocalEx = staticCompositionLocalOf { LightColors }

object Ex {
    val c: ExColors @Composable get() = LocalEx.current
}

/* A subject's colour, as on the website's subject marks. */
fun ExColors.subject(name: String): Color = when {
    name.startsWith("Bio", true) -> good
    name.startsWith("Chem", true) -> blue
    name.startsWith("Phys", true) -> warn
    name.startsWith("Eng", true) -> english
    name.contains("Reason", true) || name.startsWith("Logic", true) -> reasoning
    name.startsWith("Math", true) -> Color(0xFFD9488B)
    else -> muted
}

/* Soft mixes like the site's color-mix(): a tint of [c] over the card colour. */
fun ExColors.tint(c: Color, amount: Float): Color = Color(
    red = card.red + (c.red - card.red) * amount,
    green = card.green + (c.green - card.green) * amount,
    blue = card.blue + (c.blue - card.blue) * amount,
)

val Jakarta = FontFamily(
    Font(R.font.jakarta_400, FontWeight.Normal),
    Font(R.font.jakarta_500, FontWeight.Medium),
    Font(R.font.jakarta_600, FontWeight.SemiBold),
    Font(R.font.jakarta_700, FontWeight.Bold),
    Font(R.font.jakarta_800, FontWeight.ExtraBold),
)

private fun t(size: Int, line: Int, weight: FontWeight = FontWeight.Normal, spacing: Float = 0f) =
    TextStyle(fontFamily = Jakarta, fontSize = size.sp, lineHeight = line.sp, fontWeight = weight, letterSpacing = spacing.sp)

private val type = Typography(
    displaySmall = t(36, 39, FontWeight.ExtraBold, -1.2f),
    headlineMedium = t(28, 33, FontWeight.ExtraBold, -0.8f),
    headlineSmall = t(22, 28, FontWeight.Bold, -0.4f),
    titleLarge = t(20, 26, FontWeight.Bold, -0.3f),
    titleMedium = t(16, 22, FontWeight.SemiBold),
    titleSmall = t(15, 20, FontWeight.SemiBold),
    bodyLarge = t(16, 24),
    bodyMedium = t(15, 22),
    bodySmall = t(13, 18),
    labelLarge = t(16, 20, FontWeight.Bold),
    labelMedium = t(13, 18, FontWeight.SemiBold),
    labelSmall = t(12, 16, FontWeight.SemiBold),
)

@Composable
fun MarkhorPrepTheme(dark: Boolean = isSystemInDarkTheme(), content: @Composable () -> Unit) {
    val c = if (dark) DarkColors else LightColors
    val scheme = if (dark) {
        darkColorScheme(primary = c.blue, onPrimary = c.onBlue, background = c.bg, onBackground = c.ink, surface = c.card, onSurface = c.ink,
            surfaceVariant = c.bg, onSurfaceVariant = c.muted, outline = c.outline, outlineVariant = c.line, error = c.bad, secondaryContainer = c.blueSoft,
            onSecondaryContainer = c.ink, surfaceContainer = c.card, surfaceContainerHigh = c.card, surfaceContainerLow = c.card)
    } else {
        lightColorScheme(primary = c.blue, onPrimary = c.onBlue, background = c.bg, onBackground = c.ink, surface = c.card, onSurface = c.ink,
            surfaceVariant = c.bg, onSurfaceVariant = c.muted, outline = c.outline, outlineVariant = c.line, error = c.bad, secondaryContainer = c.blueSoft,
            onSecondaryContainer = c.ink, surfaceContainer = c.card, surfaceContainerHigh = c.card, surfaceContainerLow = c.card)
    }
    CompositionLocalProvider(LocalEx provides c) {
        MaterialTheme(
            colorScheme = scheme,
            typography = type,
            shapes = Shapes(extraSmall = RoundedCornerShape(8.dp), small = RoundedCornerShape(10.dp), medium = RoundedCornerShape(14.dp), large = RoundedCornerShape(18.dp), extraLarge = RoundedCornerShape(24.dp)),
            content = content,
        )
    }
}
