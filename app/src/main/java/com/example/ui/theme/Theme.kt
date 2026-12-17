package com.example.ui.theme

import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.darkColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.dp

private val DrtDarkColorScheme = darkColorScheme(
    primary = CinemaPalette.Accent,
    onPrimary = CinemaPalette.OnAccent,
    primaryContainer = CinemaPalette.AccentContainer,
    onPrimaryContainer = CinemaPalette.Ink,
    secondary = CinemaPalette.Done,
    onSecondary = CinemaPalette.Bg,
    secondaryContainer = CinemaPalette.Raised,
    onSecondaryContainer = CinemaPalette.Ink,
    tertiary = CinemaPalette.Warning,
    background = CinemaPalette.Bg,
    onBackground = CinemaPalette.Ink,
    surface = CinemaPalette.Surface,
    onSurface = CinemaPalette.Ink,
    surfaceVariant = CinemaPalette.Raised,
    onSurfaceVariant = CinemaPalette.Muted,
    outline = CinemaPalette.CardBorder,
    error = CinemaPalette.Error,
    onError = CinemaPalette.Ink
)

val DrtShapes = Shapes(
    small = RoundedCornerShape(10.dp),
    medium = RoundedCornerShape(16.dp),
    large = RoundedCornerShape(22.dp),
    extraLarge = RoundedCornerShape(28.dp)
)

@Composable
fun DrtTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colorScheme = DrtDarkColorScheme,
        typography = DrtTypography,
        shapes = DrtShapes,
        content = content
    )
}
