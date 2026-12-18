package com.bavly.fixit_technician.core.data.dto

data class RefreshTokenRequest(
    val refreshToken: String,
)

data class RefreshTokenResponse(
    val data: RefreshTokenData?,
)

data class RefreshTokenData(
    val accessToken: String,
    val refreshToken: String,
)
