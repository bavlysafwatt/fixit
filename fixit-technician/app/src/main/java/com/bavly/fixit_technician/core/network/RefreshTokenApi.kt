package com.bavly.fixit_technician.core.network

import com.bavly.fixit_technician.core.data.dto.RefreshTokenRequest
import com.bavly.fixit_technician.core.data.dto.RefreshTokenResponse
import retrofit2.http.Body
import retrofit2.http.POST

interface RefreshTokenApi {
    @POST("api/v1/auth/refresh")
    suspend fun refresh(@Body request: RefreshTokenRequest): RefreshTokenResponse
}
