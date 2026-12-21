package com.bavly.fixit_technician.features.jobs.presentation.detail

import androidx.lifecycle.SavedStateHandle
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import androidx.navigation.toRoute
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.navigation.Route
import com.bavly.fixit_technician.core.network.messageRes
import com.bavly.fixit_technician.core.realtime.SocketManager
import com.bavly.fixit_technician.features.jobs.domain.usecase.AcceptJobUseCase
import com.bavly.fixit_technician.features.jobs.domain.usecase.GetJobUseCase
import com.bavly.fixit_technician.features.jobs.domain.usecase.UpdateJobStatusUseCase
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharedFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asSharedFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

@HiltViewModel
class JobDetailViewModel @Inject constructor(
    private val getJobUseCase: GetJobUseCase,
    private val acceptJobUseCase: AcceptJobUseCase,
    private val updateJobStatusUseCase: UpdateJobStatusUseCase,
    private val socketManager: SocketManager,
    savedStateHandle: SavedStateHandle,
) : ViewModel() {

    private val jobId: String = savedStateHandle.toRoute<Route.JobDetail>().jobId

    private val _uiState = MutableStateFlow(JobDetailUiState())
    val uiState: StateFlow<JobDetailUiState> = _uiState.asStateFlow()

    private val _messages = MutableSharedFlow<Int>(extraBufferCapacity = 1)
    val messages: SharedFlow<Int> = _messages.asSharedFlow()

    init {
        load()
        observeRealtime()
    }

    private fun observeRealtime() {
        viewModelScope.launch { socketManager.connect() }

        viewModelScope.launch {
            socketManager.jobUpdateStream.collect { event ->
                if (event.jobId == jobId) {
                    reload()
                }
            }
        }

        viewModelScope.launch {
            socketManager.reconnectStream.collect { reload() }
        }
    }

    private fun reload() {
        viewModelScope.launch {
            when (val result = getJobUseCase(jobId)) {
                is Result.Success -> _uiState.update { it.copy(job = result.data) }
                is Result.Error -> Unit
            }
        }
    }

    fun load() {
        viewModelScope.launch {
            _uiState.update { it.copy(isLoading = true, error = null) }

            when (val result = getJobUseCase(jobId)) {
                is Result.Success -> _uiState.update {
                    it.copy(isLoading = false, job = result.data)
                }
                is Result.Error -> _uiState.update {
                    it.copy(isLoading = false, error = result.error)
                }
            }
        }
    }

    fun accept() {
        viewModelScope.launch {
            _uiState.update { it.copy(isAccepting = true) }

            when (val result = acceptJobUseCase(jobId)) {
                is Result.Success -> {
                    _uiState.update { it.copy(isAccepting = false, job = result.data) }
                    _messages.emit(R.string.job_accepted)
                }
                is Result.Error -> {
                    _uiState.update { it.copy(isAccepting = false) }
                    _messages.emit(result.error.messageRes())
                }
            }
        }
    }

    fun updateStatus() {
        val job = _uiState.value.job
        val nextStatus = job?.nextStatusAction ?: return

        viewModelScope.launch {
            _uiState.update { it.copy(isUpdatingStatus = true) }

            when (val result = updateJobStatusUseCase(job!!.id, nextStatus)) {
                is Result.Success -> {
                    _uiState.update { it.copy(isUpdatingStatus = false, job = result.data) }
                    _messages.emit(R.string.job_status_updated)
                }
                is Result.Error -> {
                    _uiState.update { it.copy(isUpdatingStatus = false) }
                    _messages.emit(result.error.messageRes())
                }
            }
        }
    }
}
