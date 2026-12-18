package com.bavly.fixit_technician.features.auth.data.dto

data class AuthDataDto(
    val accessToken: String,
    val refreshToken: String,
    val user: UserDto,
)
