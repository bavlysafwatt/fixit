package com.bavly.fixit_technician.core.theme

import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.ui.graphics.Color

// Exact key colors of FlexScheme.tealM3, the scheme used by the customer app.
private val LightPrimary = Color(0xFF006A60)
private val LightPrimaryContainer = Color(0xFFBBEDE6)
private val LightSecondary = Color(0xFF4A635F)
private val LightSecondaryContainer = Color(0xFFCCE8E2)
private val LightTertiary = Color(0xFF48617A)
private val LightTertiaryContainer = Color(0xFFCFE5FF)

private val DarkPrimary = Color(0xFF53DBCA)
private val DarkPrimaryContainer = Color(0xFF005048)
private val DarkSecondary = Color(0xFFAECCCE)
private val DarkSecondaryContainer = Color(0xFF304B4D)
private val DarkTertiary = Color(0xFFC0C3EF)
private val DarkTertiaryContainer = Color(0xFF404468)

val FixItLightColorScheme = lightColorScheme(
    primary = LightPrimary,
    onPrimary = Color(0xFFFFFFFF),
    primaryContainer = LightPrimaryContainer,
    onPrimaryContainer = Color(0xFF00201D),
    secondary = LightSecondary,
    onSecondary = Color(0xFFFFFFFF),
    secondaryContainer = LightSecondaryContainer,
    onSecondaryContainer = Color(0xFF05201C),
    tertiary = LightTertiary,
    onTertiary = Color(0xFFFFFFFF),
    tertiaryContainer = LightTertiaryContainer,
    onTertiaryContainer = Color(0xFF031C30),
    error = Color(0xFFBA1A1A),
    onError = Color(0xFFFFFFFF),
    errorContainer = Color(0xFFFFDAD6),
    onErrorContainer = Color(0xFF410002),
    background = Color(0xFFF5FAF8),
    onBackground = Color(0xFF171D1C),
    surface = Color(0xFFF5FAF8),
    onSurface = Color(0xFF171D1C),
    surfaceVariant = Color(0xFFDAE5E1),
    onSurfaceVariant = Color(0xFF3F4947),
    surfaceTint = LightPrimary,
    inverseSurface = Color(0xFF2C3130),
    inverseOnSurface = Color(0xFFECF2F0),
    inversePrimary = DarkPrimary,
    outline = Color(0xFF6F7977),
    outlineVariant = Color(0xFFBEC9C6),
    surfaceDim = Color(0xFFD9E5E1),
    surfaceBright = Color(0xFFF5FAF8),
    surfaceContainerLowest = Color(0xFFFFFFFF),
    surfaceContainerLow = Color(0xFFEFF5F2),
    surfaceContainer = Color(0xFFE9EFEC),
    surfaceContainerHigh = Color(0xFFE4E9E7),
    surfaceContainerHighest = Color(0xFFDEE4E1),
)

val FixItDarkColorScheme = darkColorScheme(
    primary = DarkPrimary,
    onPrimary = Color(0xFF003731),
    primaryContainer = DarkPrimaryContainer,
    onPrimaryContainer = LightPrimaryContainer,
    secondary = DarkSecondary,
    onSecondary = Color(0xFF193432),
    secondaryContainer = DarkSecondaryContainer,
    onSecondaryContainer = LightSecondaryContainer,
    tertiary = DarkTertiary,
    onTertiary = Color(0xFF2A3050),
    tertiaryContainer = DarkTertiaryContainer,
    onTertiaryContainer = Color(0xFFDFE0FF),
    error = Color(0xFFFFB4AB),
    onError = Color(0xFF690005),
    errorContainer = Color(0xFF93000A),
    onErrorContainer = Color(0xFFFFDAD6),
    background = Color(0xFF0F1513),
    onBackground = Color(0xFFDEE4E2),
    surface = Color(0xFF0F1513),
    onSurface = Color(0xFFDEE4E2),
    surfaceVariant = Color(0xFF3F4947),
    onSurfaceVariant = Color(0xFFBEC9C6),
    surfaceTint = DarkPrimary,
    inverseSurface = Color(0xFFDEE4E2),
    inverseOnSurface = Color(0xFF2C3130),
    inversePrimary = LightPrimary,
    outline = Color(0xFF889391),
    outlineVariant = Color(0xFF3F4947),
    surfaceDim = Color(0xFF0F1513),
    surfaceBright = Color(0xFF353B39),
    surfaceContainerLowest = Color(0xFF0A100E),
    surfaceContainerLow = Color(0xFF171D1B),
    surfaceContainer = Color(0xFF1B2120),
    surfaceContainerHigh = Color(0xFF262B2A),
    surfaceContainerHighest = Color(0xFF303634),
)
