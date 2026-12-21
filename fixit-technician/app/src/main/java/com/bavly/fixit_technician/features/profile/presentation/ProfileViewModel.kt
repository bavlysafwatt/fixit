package com.bavly.fixit_technician.features.profile.presentation

import androidx.lifecycle.SavedStateHandle
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.network.messageRes
import com.bavly.fixit_technician.core.realtime.SocketManager
import com.bavly.fixit_technician.features.auth.domain.usecase.LogoutUseCase
import com.bavly.fixit_technician.features.profile.domain.usecase.GetMeUseCase
import com.bavly.fixit_technician.features.profile.domain.usecase.UpdateNameUseCase
import com.bavly.fixit_technician.features.technician.domain.usecase.UpdateAvailabilityUseCase
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharedFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asSharedFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.filter
import kotlinx.coroutines.flow.launchIn
import kotlinx.coroutines.flow.onEach
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

@HiltViewModel
class ProfileViewModel @Inject constructor(
    private val getMeUseCase: GetMeUseCase,
    private val updateNameUseCase: UpdateNameUseCase,
    private val updateAvailabilityUseCase: UpdateAvailabilityUseCase,
    private val logoutUseCase: LogoutUseCase,
    private val socketManager: SocketManager,
    private val savedStateHandle: SavedStateHandle,
) : ViewModel() {

    private val _uiState = MutableStateFlow(ProfileUiState())
    val uiState: StateFlow<ProfileUiState> = _uiState.asStateFlow()

    private val _messages = MutableSharedFlow<Int>(extraBufferCapacity = 1)
    val messages: SharedFlow<Int> = _messages.asSharedFlow()

    private val _loggedOut = MutableSharedFlow<Unit>()
    val loggedOut: SharedFlow<Unit> = _loggedOut.asSharedFlow()

    init {
        loadProfile()

        // Reload only when the setup screen reports it saved something.
        savedStateHandle.getStateFlow(SETUP_SAVED_KEY, false)
            .filter { it }
            .onEach {
                savedStateHandle[SETUP_SAVED_KEY] = false
                loadProfile()
            }
            .launchIn(viewModelScope)
    }

    fun loadProfile() {
        viewModelScope.launch {
            _uiState.update { it.copy(isLoading = true, error = null) }

            when (val result = getMeUseCase()) {
                is Result.Success -> _uiState.update {
                    it.copy(isLoading = false, profile = result.data)
                }
                is Result.Error -> _uiState.update {
                    it.copy(isLoading = false, error = result.error)
                }
            }
        }
    }

    fun updateName(name: String) {
        viewModelScope.launch {
            when (val result = updateNameUseCase(name)) {
                is Result.Success -> {
                    _uiState.update { it.copy(profile = result.data) }
                    _messages.emit(R.string.profile_name_updated)
                }
                is Result.Error -> _messages.emit(result.error.messageRes())
            }
        }
    }

    fun toggleAvailability(isAvailable: Boolean) {
        viewModelScope.launch {
            _uiState.update { it.copy(isUpdatingAvailability = true) }

            when (val result = updateAvailabilityUseCase(isAvailable)) {
                is Result.Success -> _uiState.update { state ->
                    state.copy(
                        isUpdatingAvailability = false,
                        profile = state.profile?.copy(technicianProfile = result.data),
                    )
                }
                is Result.Error -> {
                    _uiState.update { it.copy(isUpdatingAvailability = false) }
                    _messages.emit(result.error.messageRes())
                }
            }
        }
    }

    fun logout() {
        viewModelScope.launch {
            logoutUseCase()
            socketManager.disconnect()
            _loggedOut.emit(Unit)
        }
    }

    companion object {
        const val SETUP_SAVED_KEY = "technician_setup_saved"
    }
}
