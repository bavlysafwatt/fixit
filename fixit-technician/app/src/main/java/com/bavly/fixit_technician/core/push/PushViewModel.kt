package com.bavly.fixit_technician.core.push

import androidx.lifecycle.ViewModel
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.flow.Flow

@HiltViewModel
class PushViewModel @Inject constructor(
    pushManager: PushManager,
) : ViewModel() {
    val openedEvents: Flow<PushEvent> = pushManager.openedEvents
}
