package com.bavly.fixit_technician.features.splash.presentation

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.bavly.fixit_technician.core.data.local.TokenManager
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

@HiltViewModel
class SplashViewModel @Inject constructor(
    private val tokenManager: TokenManager,
) : ViewModel() {

    private val _uiState = MutableStateFlow(SplashUiState())
    val uiState: StateFlow<SplashUiState> = _uiState.asStateFlow()

    init {
        viewModelScope.launch {
            delay(MINIMUM_DISPLAY_MILLIS)

            val hasSession = !tokenManager.getRefreshToken().isNullOrEmpty()

            _uiState.update {
                it.copy(
                    destination = if (hasSession) {
                        SplashDestination.Home
                    } else {
                        SplashDestination.Login
                    },
                )
            }
        }
    }

    private companion object {
        const val MINIMUM_DISPLAY_MILLIS = 1600L
    }
}
