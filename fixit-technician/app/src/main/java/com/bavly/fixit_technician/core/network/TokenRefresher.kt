package com.bavly.fixit_technician.core.network

import android.util.Base64
import com.bavly.fixit_technician.core.data.dto.RefreshTokenRequest
import com.bavly.fixit_technician.core.data.local.TokenManager
import javax.inject.Inject
import javax.inject.Provider
import javax.inject.Singleton
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import org.json.JSONObject

/**
 * Keeps the access token fresh. Shared by HTTP (TokenAuthenticator) and
 * Socket.IO (SocketManager) so only one refresh runs at a time.
 */
@Singleton
class TokenRefresher @Inject constructor(
    private val tokenManager: TokenManager,
    private val refreshTokenApi: Provider<RefreshTokenApi>,
) {
    private val mutex = Mutex()

    suspend fun ensureValidAccessToken(): String? {
        val token = tokenManager.getAccessToken()

        if (token.isNullOrEmpty()) {
            return null
        }

        return if (isExpired(token)) refresh(token) else token
    }

    /** Refreshes unless another caller already replaced [staleToken]. */
    suspend fun refresh(staleToken: String? = null): String? = mutex.withLock {
        val current = tokenManager.getAccessToken()

        if (!current.isNullOrEmpty() && staleToken != null && current != staleToken) {
            return@withLock current
        }

        val refreshToken = tokenManager.getRefreshToken()
        if (refreshToken.isNullOrEmpty()) {
            return@withLock null
        }

        try {
            val data = refreshTokenApi.get()
                .refresh(RefreshTokenRequest(refreshToken))
                .data

            if (data == null) {
                tokenManager.clearTokens()
                return@withLock null
            }

            tokenManager.saveTokens(data.accessToken, data.refreshToken)
            data.accessToken
        } catch (exception: Exception) {
            // Only end the session when the server rejected the refresh token.
            // A network error keeps the tokens so the user can retry later.
            if (exception is retrofit2.HttpException &&
                exception.code() in listOf(400, 401)
            ) {
                tokenManager.clearTokens()
            }
            null
        }
    }

    private fun isExpired(token: String): Boolean {
        return try {
            val payload = token.split(".")[1]
            val json = String(
                Base64.decode(
                    payload,
                    Base64.URL_SAFE or Base64.NO_PADDING or Base64.NO_WRAP,
                ),
            )
            val exp = JSONObject(json).optLong("exp", 0)

            exp > 0 && System.currentTimeMillis() / 1000 >= exp - 30
        } catch (exception: Exception) {
            true
        }
    }
}
