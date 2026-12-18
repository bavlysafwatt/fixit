package com.bavly.fixit_technician.features.auth.data.dto

data class LoginRequest(
    val phone: String,
    val password: String,
)
