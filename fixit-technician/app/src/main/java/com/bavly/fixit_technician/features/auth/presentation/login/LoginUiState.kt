package com.bavly.fixit_technician.features.auth.presentation.login

import androidx.annotation.StringRes
import com.bavly.fixit_technician.core.network.AppError

data class LoginUiState(
    val phone: String = "",
    val password: String = "",
    @StringRes val phoneError: Int? = null,
    @StringRes val passwordError: Int? = null,
    val isLoading: Boolean = false,
    val isLoggedIn: Boolean = false,
    val error: AppError? = null,
)
