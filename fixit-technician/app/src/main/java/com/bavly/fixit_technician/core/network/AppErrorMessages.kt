package com.bavly.fixit_technician.core.network

import androidx.annotation.StringRes
import com.bavly.fixit_technician.R

@StringRes
fun AppError.messageRes(): Int = when (this) {
    is AppError.Network -> R.string.network_error
    is AppError.Unauthorized -> R.string.invalid_credentials
    is AppError.Server -> when (statusCode) {
        403 -> R.string.complete_technician_setup_first
        409 -> R.string.phone_taken
        429 -> R.string.too_many_requests
        else -> R.string.something_went_wrong
    }
    is AppError.Unknown -> R.string.something_went_wrong
}
