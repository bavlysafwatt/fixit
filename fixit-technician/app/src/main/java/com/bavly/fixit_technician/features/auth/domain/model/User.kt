package com.bavly.fixit_technician.features.auth.domain.model

data class User(
    val id: String,
    val name: String,
    val phone: String,
    val role: String,
)
