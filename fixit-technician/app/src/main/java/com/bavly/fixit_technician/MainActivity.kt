package com.bavly.fixit_technician

import android.content.Intent
import android.os.Bundle
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.getValue
import androidx.core.splashscreen.SplashScreen.Companion.installSplashScreen
import androidx.hilt.lifecycle.viewmodel.compose.hiltViewModel
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import com.bavly.fixit_technician.core.localization.LanguageViewModel
import com.bavly.fixit_technician.core.localization.ProvideAppLanguage
import com.bavly.fixit_technician.core.navigation.RootNavHost
import com.bavly.fixit_technician.core.push.PushEvent
import com.bavly.fixit_technician.core.push.PushManager
import com.bavly.fixit_technician.core.theme.FixItTheme
import dagger.hilt.android.AndroidEntryPoint
import javax.inject.Inject
import kotlinx.coroutines.launch

@AndroidEntryPoint
class MainActivity : ComponentActivity() {

    @Inject
    lateinit var pushManager: PushManager

    override fun onCreate(savedInstanceState: Bundle?) {
        installSplashScreen()
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()

        // A notification tap that launched the app.
        lifecycleScope.launch { pushManager.handleIntent(intent) }

        // Foreground pushes: in-app feedback.
        lifecycleScope.launch {
            repeatOnLifecycle(Lifecycle.State.STARTED) {
                pushManager.foregroundMessages.collect { event ->
                    val messageRes = if (event.type == PushEvent.MESSAGE_NEW) {
                        R.string.new_message
                    } else {
                        R.string.job_updated
                    }
                    Toast.makeText(this@MainActivity, getString(messageRes), Toast.LENGTH_SHORT)
                        .show()
                }
            }
        }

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

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        lifecycleScope.launch { pushManager.handleIntent(intent) }
    }
}
