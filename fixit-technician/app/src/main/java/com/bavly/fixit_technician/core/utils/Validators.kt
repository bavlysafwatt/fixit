package com.bavly.fixit_technician.core.utils

import androidx.annotation.StringRes
import com.bavly.fixit_technician.R

object Validators {
    private val e164Phone = Regex("^\\+[1-9]\\d{1,14}$")

    @StringRes
    fun validatePhone(phone: String): Int? = when {
        phone.isBlank() -> R.string.phone_required
        !e164Phone.matches(phone.trim()) -> R.string.phone_invalid
        else -> null
    }

    @StringRes
    fun validatePassword(password: String): Int? = when {
        password.isEmpty() -> R.string.password_required
        password.length < 8 -> R.string.password_too_short
        password.length > 128 -> R.string.password_too_long
        else -> null
    }

    @StringRes
    fun validateName(name: String): Int? = when {
        name.trim().length < 2 -> R.string.name_too_short
        name.trim().length > 60 -> R.string.name_too_long
        else -> null
    }
}
