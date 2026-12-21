package com.bavly.fixit_technician.core.realtime

import java.time.OffsetDateTime
import org.json.JSONObject

data class SocketMessageEvent(
    val id: String,
    val jobId: String,
    val senderId: String,
    val text: String,
    val clientMessageId: String,
    val createdAt: OffsetDateTime?,
) {
    companion object {
        fun fromJson(json: JSONObject): SocketMessageEvent = SocketMessageEvent(
            id = json.optString("id"),
            jobId = json.optString("jobId"),
            senderId = json.optString("senderId"),
            text = json.optString("text"),
            clientMessageId = json.optString("clientMessageId"),
            createdAt = json.optString("createdAt")
                .takeIf { it.isNotEmpty() }
                ?.let { runCatching { OffsetDateTime.parse(it) }.getOrNull() },
        )
    }
}
