package com.bavly.fixit_technician.features.auth.data.remote

import com.bavly.fixit_technician.features.auth.data.dto.AuthResponseDto
import com.bavly.fixit_technician.features.auth.data.dto.LoginRequest
import com.bavly.fixit_technician.features.auth.data.dto.LogoutRequest
import com.bavly.fixit_technician.features.auth.data.dto.RegisterRequest
import retrofit2.http.Body
import retrofit2.http.POST

interface AuthApi {
    @POST("api/v1/auth/login")
    suspend fun login(@Body request: LoginRequest): AuthResponseDto

    @POST("api/v1/auth/register")
    suspend fun register(@Body request: RegisterRequest): AuthResponseDto

    @POST("api/v1/auth/logout")
    suspend fun logout(@Body request: LogoutRequest)
}
