package com.bavly.fixit_technician.core.push

data class PushEvent(
    val type: String,
    val jobId: String,
) {
    companion object {
        const val JOB_UPDATED = "JOB_UPDATED"
        const val MESSAGE_NEW = "MESSAGE_NEW"
    }
}
