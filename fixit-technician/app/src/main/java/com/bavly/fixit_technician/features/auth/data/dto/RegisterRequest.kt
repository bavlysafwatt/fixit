package com.bavly.fixit_technician.features.auth.data.dto

data class RegisterRequest(
    val name: String,
    val phone: String,
    val password: String,
    val role: String = "TECHNICIAN",
)
