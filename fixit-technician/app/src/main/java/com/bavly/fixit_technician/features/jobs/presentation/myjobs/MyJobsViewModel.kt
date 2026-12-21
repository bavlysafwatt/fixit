package com.bavly.fixit_technician.features.jobs.presentation.myjobs

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.realtime.SocketManager
import com.bavly.fixit_technician.features.jobs.domain.usecase.GetMyJobsUseCase
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

@HiltViewModel
class MyJobsViewModel @Inject constructor(
    private val getMyJobsUseCase: GetMyJobsUseCase,
    private val socketManager: SocketManager,
) : ViewModel() {

    private val _uiState = MutableStateFlow(MyJobsUiState())
    val uiState: StateFlow<MyJobsUiState> = _uiState.asStateFlow()

    init {
        load()

        // A job I am part of changed (status, cancellation) - refresh quietly.
        viewModelScope.launch {
            socketManager.jobUpdateStream.collect { refreshQuietly() }
        }

        viewModelScope.launch {
            socketManager.reconnectStream.collect { refreshQuietly() }
        }
    }

    /** Reloads page 1 without showing the shimmer. */
    private fun refreshQuietly() {
        if (_uiState.value.isLoading || _uiState.value.isLoadingMore) {
            return
        }

        viewModelScope.launch {
            val result = getMyJobsUseCase(1, PAGE_SIZE, _uiState.value.statusFilter)

            if (result is Result.Success) {
                _uiState.update {
                    it.copy(
                        jobs = result.data.jobs,
                        hasMore = result.data.hasMore,
                        page = 1,
                    )
                }
            }
        }
    }

    fun load(statusFilter: String? = _uiState.value.statusFilter) {
        viewModelScope.launch {
            _uiState.update {
                it.copy(isLoading = true, statusFilter = statusFilter, error = null)
            }

            when (val result = getMyJobsUseCase(1, PAGE_SIZE, statusFilter)) {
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

    fun refresh() = load()

    fun setFilter(status: String?) {
        if (_uiState.value.statusFilter == status) {
            return
        }
        load(statusFilter = status)
    }

    fun loadMore() {
        val state = _uiState.value
        if (!state.hasMore || state.isLoadingMore || state.isLoading) {
            return
        }

        viewModelScope.launch {
            _uiState.update { it.copy(isLoadingMore = true) }
            val nextPage = state.page + 1

            when (val result = getMyJobsUseCase(nextPage, PAGE_SIZE, state.statusFilter)) {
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
