package com.bavly.fixit_technician.features.auth.data.repository

import com.bavly.fixit_technician.core.data.local.TokenManager
import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.core.network.safeApiCall
import com.bavly.fixit_technician.features.auth.data.dto.AuthResponseDto
import com.bavly.fixit_technician.features.auth.data.dto.LoginRequest
import com.bavly.fixit_technician.features.auth.data.dto.LogoutRequest
import com.bavly.fixit_technician.features.auth.data.dto.RegisterRequest
import com.bavly.fixit_technician.features.auth.data.remote.AuthApi
import com.bavly.fixit_technician.features.auth.domain.model.User
import com.bavly.fixit_technician.features.auth.domain.repository.AuthRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class AuthRepositoryImpl @Inject constructor(
    private val authApi: AuthApi,
    private val tokenManager: TokenManager,
) : AuthRepository {

    override suspend fun login(phone: String, password: String): Result<User> =
        safeApiCall {
            val response = authApi.login(LoginRequest(phone = phone, password = password))
            saveSession(response)
        }

    override suspend fun register(
        name: String,
        phone: String,
        password: String,
    ): Result<User> = safeApiCall {
        val response = authApi.register(
            RegisterRequest(name = name, phone = phone, password = password),
        )
        saveSession(response)
    }

    override suspend fun logout(): Result<Unit> {
        try {
            val refreshToken = tokenManager.getRefreshToken()

            if (!refreshToken.isNullOrEmpty()) {
                authApi.logout(LogoutRequest(refreshToken))
            }
        } catch (_: Exception) {
            // Best effort: the local session is cleared even if the call fails.
        } finally {
            tokenManager.clearTokens()
        }

        return Result.Success(Unit)
    }

    private suspend fun saveSession(response: AuthResponseDto): User {
        val data = response.data ?: throw AppError.Unknown()
        val user = data.user.toDomain()

        // This app is for technicians only. Show the generic invalid
        // credentials message so the account's existence is not revealed.
        if (user.role != "TECHNICIAN") {
            tokenManager.clearTokens()
            throw AppError.Unauthorized()
        }

        tokenManager.saveTokens(data.accessToken, data.refreshToken)

        return user
    }
}
