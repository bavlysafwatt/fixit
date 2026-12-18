package com.bavly.fixit_technician.core.navigation

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.bavly.fixit_technician.core.network.SessionExpiredNotifier
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.flow.SharedFlow

@HiltViewModel
class SessionViewModel @Inject constructor(
    sessionExpiredNotifier: SessionExpiredNotifier,
) : ViewModel() {
    val sessionExpired: SharedFlow<Unit> = sessionExpiredNotifier.events
}
