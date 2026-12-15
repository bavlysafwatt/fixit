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
class SettingsPreferences @Inject constructor(
    private val dataStore: DataStore<Preferences>,
) {
    private val languageKey = stringPreferencesKey(Constants.LANGUAGE_KEY)
    private val themeKey = stringPreferencesKey(Constants.THEME_KEY)
    private val lastOpenedPushKey = stringPreferencesKey(Constants.LAST_OPENED_PUSH_KEY)

    val languageCode: Flow<String?> = dataStore.data.map { it[languageKey] }

    val themeMode: Flow<String?> = dataStore.data.map { it[themeKey] }

    suspend fun setLanguage(languageCode: String) {
        dataStore.edit { it[languageKey] = languageCode }
    }

    suspend fun setThemeMode(themeMode: String) {
        dataStore.edit { it[themeKey] = themeMode }
    }

    suspend fun getLastOpenedPushId(): String? = dataStore.data.first()[lastOpenedPushKey]

    suspend fun setLastOpenedPushId(messageId: String) {
        dataStore.edit { it[lastOpenedPushKey] = messageId }
    }
}
