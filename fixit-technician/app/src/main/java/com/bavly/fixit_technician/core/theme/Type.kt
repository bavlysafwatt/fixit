package com.bavly.fixit_technician.core.theme

import androidx.compose.material3.Typography
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp
import com.bavly.fixit_technician.R

// Same font as the customer app - IBM Plex Sans Arabic supports both scripts.
val IbmPlexSansArabic = FontFamily(
    Font(R.font.ibm_plex_sans_arabic_thin, FontWeight.Thin),
    Font(R.font.ibm_plex_sans_arabic_extralight, FontWeight.ExtraLight),
    Font(R.font.ibm_plex_sans_arabic_light, FontWeight.Light),
    Font(R.font.ibm_plex_sans_arabic_regular, FontWeight.Normal),
    Font(R.font.ibm_plex_sans_arabic_medium, FontWeight.Medium),
    Font(R.font.ibm_plex_sans_arabic_semibold, FontWeight.SemiBold),
    Font(R.font.ibm_plex_sans_arabic_bold, FontWeight.Bold),
)

private val Default = Typography()

val FixItTypography = Typography(
    displayLarge = Default.displayLarge.withFont(),
    displayMedium = Default.displayMedium.withFont(),
    displaySmall = Default.displaySmall.withFont(),
    headlineLarge = Default.headlineLarge.withFont(),
    headlineMedium = Default.headlineMedium.withFont(),
    headlineSmall = Default.headlineSmall.withFont(),
    titleLarge = Default.titleLarge.withFont(),
    titleMedium = Default.titleMedium.withFont(),
    titleSmall = Default.titleSmall.withFont(),
    bodyLarge = Default.bodyLarge.withFont(),
    bodyMedium = Default.bodyMedium.withFont(),
    bodySmall = Default.bodySmall.withFont(),
    labelLarge = Default.labelLarge.withFont(),
    labelMedium = Default.labelMedium.withFont(),
    labelSmall = Default.labelSmall.withFont(),
)

private fun TextStyle.withFont(): TextStyle {
    return copy(fontFamily = IbmPlexSansArabic, fontSize = fontSize ?: 14.sp)
}
