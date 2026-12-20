package com.bavly.fixit_technician.features.jobs.presentation.detail

import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.features.jobs.domain.model.Job

data class JobDetailUiState(
    val isLoading: Boolean = true,
    val job: Job? = null,
    val isAccepting: Boolean = false,
    val isUpdatingStatus: Boolean = false,
    val error: AppError? = null,
)
