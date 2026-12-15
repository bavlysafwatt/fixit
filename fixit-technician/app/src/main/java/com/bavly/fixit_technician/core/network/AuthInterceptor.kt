package com.bavly.fixit_technician.core.network

import com.bavly.fixit_technician.core.data.local.TokenManager
import javax.inject.Inject
import javax.inject.Singleton
import kotlinx.coroutines.runBlocking
import okhttp3.Interceptor
import okhttp3.Response

@Singleton
class AuthInterceptor @Inject constructor(
    private val tokenManager: TokenManager,
) : Interceptor {

    override fun intercept(chain: Interceptor.Chain): Response {
        val request = chain.request()
        val path = request.url.encodedPath

        val isAuthPath = path.contains("auth/login") ||
            path.contains("auth/register") ||
            path.contains("auth/refresh")

        if (isAuthPath) {
            return chain.proceed(request)
        }

        val token = runBlocking { tokenManager.getAccessToken() }

        val newRequest = if (!token.isNullOrEmpty()) {
            request.newBuilder()
                .header("Authorization", "Bearer $token")
                .build()
        } else {
            request
        }

        return chain.proceed(newRequest)
    }
}
