package com.bavly.fixit_technician.core.localization

import android.content.res.Configuration
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.remember
import androidx.compose.ui.platform.LocalConfiguration
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.platform.LocalResources
import androidx.compose.ui.unit.LayoutDirection
import java.util.Locale

/**
 * Applies the chosen language (or the system one when null) to Compose
 * resources and switches the layout direction for Arabic.
 */
@Composable
fun ProvideAppLanguage(
    languageCode: String?,
    content: @Composable () -> Unit,
) {
    val context = LocalContext.current
    val systemLocale = LocalConfiguration.current.locales[0]
    val resolvedLanguage = languageCode ?: systemLocale.language

    val configuration = remember(resolvedLanguage) {
        Configuration(context.resources.configuration).apply {
            setLocale(Locale(resolvedLanguage))
        }
    }

    val localizedContext = remember(resolvedLanguage) {
        context.createConfigurationContext(configuration)
    }

    // Keep java.time / java.text formatting in sync with the app language.
    SideEffect {
        Locale.setDefault(Locale(resolvedLanguage))
    }

    CompositionLocalProvider(
        // Keep LocalContext as the Activity context (Hilt needs it) and only
        // override the resource-related locals.
        LocalResources provides localizedContext.resources,
        LocalConfiguration provides configuration,
        LocalLayoutDirection provides if (resolvedLanguage == "ar") {
            LayoutDirection.Rtl
        } else {
            LayoutDirection.Ltr
        },
        content = content,
    )
}
