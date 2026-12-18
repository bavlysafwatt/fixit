package com.bavly.fixit_technician.core.network

import com.bavly.fixit_technician.core.data.dto.RefreshTokenRequest
import com.bavly.fixit_technician.core.data.local.TokenManager
import javax.inject.Inject
import javax.inject.Provider
import javax.inject.Singleton
import kotlinx.coroutines.runBlocking
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import okhttp3.Authenticator
import okhttp3.Request
import okhttp3.Response
import okhttp3.Route

/**
 * Refreshes the access token once when a request gets a 401, then retries it.
 * The mutex makes the refresh single-flight across concurrent requests.
 */
@Singleton
class TokenAuthenticator @Inject constructor(
    private val tokenManager: TokenManager,
    private val refreshTokenApi: Provider<RefreshTokenApi>,
    private val sessionExpiredNotifier: SessionExpiredNotifier,
) : Authenticator {

    private val mutex = Mutex()

    override fun authenticate(route: Route?, response: Response): Request? {
        val path = response.request.url.encodedPath

        // Never refresh for auth endpoints (a failed login is a 401 too).
        val isAuthPath = path.contains("auth/login") ||
            path.contains("auth/register") ||
            path.contains("auth/refresh")

        if (isAuthPath) {
            return null
        }

        // Only retry requests that actually carried a token.
        if (response.request.header("Authorization") == null) {
            return null
        }

        // Give up after one retry to avoid loops.
        if (response.priorResponse?.priorResponse != null) {
            return null
        }

        return runBlocking {
            mutex.withLock {
                val requestToken =
                    response.request.header("Authorization")?.removePrefix("Bearer ")
                val currentToken = tokenManager.getAccessToken()

                // Another request already refreshed while we waited.
                if (!currentToken.isNullOrEmpty() && currentToken != requestToken) {
                    return@withLock response.request.newBuilder()
                        .header("Authorization", "Bearer $currentToken")
                        .build()
                }

                val refreshToken = tokenManager.getRefreshToken()

                if (refreshToken.isNullOrEmpty()) {
                    sessionExpiredNotifier.notifySessionExpired()
                    return@withLock null
                }

                try {
                    val refreshed = refreshTokenApi.get()
                        .refresh(RefreshTokenRequest(refreshToken))
                    val data = refreshed.data

                    if (data == null) {
                        tokenManager.clearTokens()
                        sessionExpiredNotifier.notifySessionExpired()
                        return@withLock null
                    }

                    tokenManager.saveTokens(data.accessToken, data.refreshToken)

                    response.request.newBuilder()
                        .header("Authorization", "Bearer ${data.accessToken}")
                        .build()
                } catch (exception: Exception) {
                    tokenManager.clearTokens()
                    sessionExpiredNotifier.notifySessionExpired()
                    null
                }
            }
        }
    }
}
