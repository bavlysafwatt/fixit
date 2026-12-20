package com.bavly.fixit_technician.features.jobs.presentation.myjobs

import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.features.jobs.domain.model.Job

data class MyJobsUiState(
    val isLoading: Boolean = true,
    val jobs: List<Job> = emptyList(),
    val hasMore: Boolean = false,
    val isLoadingMore: Boolean = false,
    val page: Int = 1,
    val statusFilter: String? = null,
    val error: AppError? = null,
)
