package com.bavly.fixit_technician.features.chat.domain.model

import java.time.OffsetDateTime

data class JobMessage(
    val id: String,
    val jobId: String,
    val senderId: String,
    val text: String,
    val clientMessageId: String,
    val createdAt: OffsetDateTime?,
)
