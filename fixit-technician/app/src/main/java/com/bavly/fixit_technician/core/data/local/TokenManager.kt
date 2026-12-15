package com.bavly.fixit_technician.core.data.local

import androidx.datastore.core.DataStore
import androidx.datastore.preferences.core.Preferences
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.stringPreferencesKey
import com.bavly.fixit_technician.core.common.Constants
import javax.inject.Inject
import javax.inject.Singleton
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.flow.map

@Singleton
class TokenManager @Inject constructor(
    private val dataStore: DataStore<Preferences>,
) {
    private val accessTokenKey = stringPreferencesKey(Constants.ACCESS_TOKEN_KEY)
    private val refreshTokenKey = stringPreferencesKey(Constants.REFRESH_TOKEN_KEY)

    val accessToken: Flow<String?> = dataStore.data.map { it[accessTokenKey] }

    val refreshToken: Flow<String?> = dataStore.data.map { it[refreshTokenKey] }

    suspend fun getAccessToken(): String? = dataStore.data.first()[accessTokenKey]

    suspend fun getRefreshToken(): String? = dataStore.data.first()[refreshTokenKey]

    suspend fun saveTokens(accessToken: String, refreshToken: String) {
        dataStore.edit {
            it[accessTokenKey] = accessToken
            it[refreshTokenKey] = refreshToken
        }
    }

    suspend fun clearTokens() {
        dataStore.edit {
            it.remove(accessTokenKey)
            it.remove(refreshTokenKey)
        }
    }
}
