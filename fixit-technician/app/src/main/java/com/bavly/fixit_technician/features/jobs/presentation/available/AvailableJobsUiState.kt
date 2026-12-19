package com.bavly.fixit_technician.features.jobs.presentation.available

import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.features.jobs.domain.model.Job

data class AvailableJobsUiState(
    val isLoading: Boolean = true,
    val jobs: List<Job> = emptyList(),
    val hasMore: Boolean = false,
    val isLoadingMore: Boolean = false,
    val page: Int = 1,
    val error: AppError? = null,
)
