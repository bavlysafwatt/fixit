package com.bavly.fixit_technician.core.realtime

import org.json.JSONObject

data class SocketJobUpdateEvent(
    val jobId: String,
    val status: String,
) {
    companion object {
        fun fromJson(json: JSONObject): SocketJobUpdateEvent = SocketJobUpdateEvent(
            jobId = json.optString("jobId"),
            status = json.optString("status"),
        )
    }
}
