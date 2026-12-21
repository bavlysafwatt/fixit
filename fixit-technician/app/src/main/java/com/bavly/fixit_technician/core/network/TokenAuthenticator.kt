package com.bavly.fixit_technician.core.network

import com.bavly.fixit_technician.core.data.local.TokenManager
import javax.inject.Inject
import javax.inject.Singleton
import kotlinx.coroutines.runBlocking
import okhttp3.Authenticator
import okhttp3.Request
import okhttp3.Response
import okhttp3.Route

/**
 * Refreshes the access token once when a request gets a 401, then retries it.
 */
@Singleton
class TokenAuthenticator @Inject constructor(
    private val tokenRefresher: TokenRefresher,
    private val tokenManager: TokenManager,
    private val sessionExpiredNotifier: SessionExpiredNotifier,
) : Authenticator {

    override fun authenticate(route: Route?, response: Response): Request? {
        val path = response.request.url.encodedPath

        val isAuthPath = path.contains("auth/login") ||
            path.contains("auth/register") ||
            path.contains("auth/refresh")

        if (isAuthPath) {
            return null
        }

        val staleToken = response.request.header("Authorization")
            ?.removePrefix("Bearer ")

        // Only retry requests that actually carried a token.
        if (staleToken == null) {
            return null
        }

        // Give up after one retry to avoid loops.
        if (response.priorResponse?.priorResponse != null) {
            return null
        }

        return runBlocking {
            val newToken = tokenRefresher.refresh(staleToken)

            if (newToken == null) {
                // Only force a logout when the session is really gone
                // (tokens cleared by a rejected refresh), not on network errors.
                if (tokenManager.getRefreshToken().isNullOrEmpty()) {
                    sessionExpiredNotifier.notifySessionExpired()
                }
                return@runBlocking null
            }

            response.request.newBuilder()
                .header("Authorization", "Bearer $newToken")
                .build()
        }
    }
}
