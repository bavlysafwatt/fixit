package com.bavly.fixit_technician.core.push

import android.content.Intent
import android.util.Log
import com.bavly.fixit_technician.core.data.local.SettingsPreferences
import com.google.firebase.messaging.FirebaseMessaging
import javax.inject.Inject
import javax.inject.Singleton
import kotlinx.coroutines.channels.Channel
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.SharedFlow
import kotlinx.coroutines.flow.receiveAsFlow
import kotlinx.coroutines.tasks.await

@Singleton
class PushManager @Inject constructor(
    private val pushApi: PushApi,
    private val settingsPreferences: SettingsPreferences,
) {
    private val _foregroundMessages = MutableSharedFlow<PushEvent>(extraBufferCapacity = 4)
    val foregroundMessages: SharedFlow<PushEvent> = _foregroundMessages

    // Buffered so a tap that launched the app is not lost before the UI collects.
    private val _openedEvents = Channel<PushEvent>(Channel.CONFLATED)
    val openedEvents: Flow<PushEvent> = _openedEvents.receiveAsFlow()

    fun onForegroundMessage(event: PushEvent) {
        _foregroundMessages.tryEmit(event)
    }

    /** Sends this device's FCM token to the backend for the current session. */
    suspend fun registerToken() {
        try {
            val token = FirebaseMessaging.getInstance().token.await()
            pushApi.setFcmToken(FcmTokenRequest(token))
        } catch (exception: Exception) {
            Log.d(TAG, "Token registration failed: ${exception.message}")
        }
    }

    /**
     * Reads a notification tap from the launch intent. Android can hand the
     * same intent back after a process restart, so the message id is deduped.
     */
    suspend fun handleIntent(intent: Intent?) {
        val extras = intent?.extras ?: return
        val jobId = extras.getString("jobId") ?: return
        val messageId = extras.getString("google.message_id")

        if (messageId != null) {
            if (settingsPreferences.getLastOpenedPushId() == messageId) {
                return
            }
            settingsPreferences.setLastOpenedPushId(messageId)
        }

        _openedEvents.send(
            PushEvent(
                type = extras.getString("type") ?: PushEvent.JOB_UPDATED,
                jobId = jobId,
            ),
        )
    }

    private companion object {
        const val TAG = "PushManager"
    }
}
