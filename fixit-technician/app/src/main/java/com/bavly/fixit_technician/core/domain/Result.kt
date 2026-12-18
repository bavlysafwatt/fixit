package com.bavly.fixit_technician.core.domain

import com.bavly.fixit_technician.core.network.AppError

sealed interface Result<out T> {
    data class Success<T>(val data: T) : Result<T>

    data class Error(val error: AppError) : Result<Nothing>
}
