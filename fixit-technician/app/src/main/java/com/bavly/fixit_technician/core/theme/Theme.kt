package com.bavly.fixit_technician.core.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable

@Composable
fun FixItTheme(
    darkTheme: Boolean = isSystemInDarkTheme(),
    content: @Composable () -> Unit,
) {
    MaterialTheme(
        colorScheme = if (darkTheme) FixItDarkColorScheme else FixItLightColorScheme,
        typography = FixItTypography,
        shapes = FixItShapes,
        content = content,
    )
}
