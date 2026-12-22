package com.bavly.fixit_technician.core.push

import com.google.firebase.messaging.FirebaseMessagingService
import com.google.firebase.messaging.RemoteMessage
import dagger.hilt.android.AndroidEntryPoint
import javax.inject.Inject

@AndroidEntryPoint
class FixItFirebaseMessagingService : FirebaseMessagingService() {

    @Inject
    lateinit var pushManager: PushManager

    override fun onMessageReceived(message: RemoteMessage) {
        val type = message.data["type"]
        val jobId = message.data["jobId"]

        if (type != null && jobId != null) {
            pushManager.onForegroundMessage(PushEvent(type = type, jobId = jobId))
        }
    }
}
