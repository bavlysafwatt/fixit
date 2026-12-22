package com.bavly.fixit_technician.features.jobs.presentation.available

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.push.PushManager
import com.bavly.fixit_technician.core.realtime.SocketManager
import com.bavly.fixit_technician.features.jobs.domain.usecase.GetAvailableJobsUseCase
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

@HiltViewModel
class AvailableJobsViewModel @Inject constructor(
    private val getAvailableJobsUseCase: GetAvailableJobsUseCase,
    private val socketManager: SocketManager,
    private val pushManager: PushManager,
) : ViewModel() {

    private val _uiState = MutableStateFlow(AvailableJobsUiState())
    val uiState: StateFlow<AvailableJobsUiState> = _uiState.asStateFlow()

    init {
        load()
        // Connect once the authenticated area opens.
        viewModelScope.launch { socketManager.connect() }
        viewModelScope.launch { pushManager.registerToken() }
    }

    fun load() {
        viewModelScope.launch {
            _uiState.update { it.copy(isLoading = true, error = null) }

            when (val result = getAvailableJobsUseCase(1, PAGE_SIZE)) {
                is Result.Success -> _uiState.update {
                    it.copy(
                        isLoading = false,
                        jobs = result.data.jobs,
                        hasMore = result.data.hasMore,
                        page = 1,
                    )
                }
                is Result.Error -> _uiState.update {
                    it.copy(isLoading = false, error = result.error)
                }
            }
        }
    }

    fun loadMore() {
        val state = _uiState.value
        if (!state.hasMore || state.isLoadingMore || state.isLoading) {
            return
        }

        viewModelScope.launch {
            _uiState.update { it.copy(isLoadingMore = true) }
            val nextPage = state.page + 1

            when (val result = getAvailableJobsUseCase(nextPage, PAGE_SIZE)) {
                is Result.Success -> _uiState.update {
                    it.copy(
                        isLoadingMore = false,
                        jobs = it.jobs + result.data.jobs,
                        hasMore = result.data.hasMore,
                        page = nextPage,
                    )
                }
                is Result.Error -> _uiState.update {
                    it.copy(isLoadingMore = false, error = result.error)
                }
            }
        }
    }

    companion object {
        const val PAGE_SIZE = 10
    }
}
