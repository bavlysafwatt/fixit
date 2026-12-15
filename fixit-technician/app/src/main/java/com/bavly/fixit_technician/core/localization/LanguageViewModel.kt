package com.bavly.fixit_technician.core.localization

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.bavly.fixit_technician.core.data.local.SettingsPreferences
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.launch

@HiltViewModel
class LanguageViewModel @Inject constructor(
    private val settingsPreferences: SettingsPreferences,
) : ViewModel() {

    val languageCode: StateFlow<String?> = settingsPreferences.languageCode
        .stateIn(viewModelScope, SharingStarted.Eagerly, null)

    fun toggle(current: String?) {
        viewModelScope.launch {
            settingsPreferences.setLanguage(if (current == "ar") "en" else "ar")
        }
    }
}
