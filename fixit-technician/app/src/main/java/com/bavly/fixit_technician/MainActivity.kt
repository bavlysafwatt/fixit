package com.bavly.fixit_technician

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.getValue
import androidx.core.splashscreen.SplashScreen.Companion.installSplashScreen
import androidx.hilt.lifecycle.viewmodel.compose.hiltViewModel
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.bavly.fixit_technician.core.localization.LanguageViewModel
import com.bavly.fixit_technician.core.localization.ProvideAppLanguage
import com.bavly.fixit_technician.core.navigation.RootNavHost
import com.bavly.fixit_technician.core.theme.FixItTheme
import dagger.hilt.android.AndroidEntryPoint

@AndroidEntryPoint
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        installSplashScreen()
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            val languageViewModel: LanguageViewModel = hiltViewModel()
            val languageCode by languageViewModel.languageCode.collectAsStateWithLifecycle()

            FixItTheme {
                ProvideAppLanguage(languageCode = languageCode) {
                    RootNavHost()
                }
            }
        }
    }
}
