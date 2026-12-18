package com.bavly.fixit_technician.features.profile.presentation

import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.features.profile.domain.model.Profile

data class ProfileUiState(
    val isLoading: Boolean = true,
    val profile: Profile? = null,
    val isUpdatingAvailability: Boolean = false,
    val error: AppError? = null,
)
