package com.bavly.fixit_technician.features.chat.data.dto

import com.bavly.fixit_technician.features.chat.domain.model.JobMessage
import java.time.OffsetDateTime

data class JobMessageDto(
    val id: String,
    val jobId: String,
    val senderId: String,
    val text: String,
    val clientMessageId: String,
    val createdAt: String?,
) {
    fun toDomain(): JobMessage = JobMessage(
        id = id,
        jobId = jobId,
        senderId = senderId,
        text = text,
        clientMessageId = clientMessageId,
        createdAt = createdAt?.let {
            runCatching { OffsetDateTime.parse(it) }.getOrNull()
        },
    )
}
