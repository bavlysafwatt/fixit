package com.bavly.fixit_technician.features.auth.presentation.register

import androidx.annotation.StringRes
import com.bavly.fixit_technician.core.network.AppError

data class RegisterUiState(
    val name: String = "",
    val phone: String = "",
    val password: String = "",
    @StringRes val nameError: Int? = null,
    @StringRes val phoneError: Int? = null,
    @StringRes val passwordError: Int? = null,
    val isLoading: Boolean = false,
    val isRegistered: Boolean = false,
    val error: AppError? = null,
)
