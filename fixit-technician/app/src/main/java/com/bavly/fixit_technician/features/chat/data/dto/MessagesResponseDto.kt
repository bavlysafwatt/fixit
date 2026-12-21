package com.bavly.fixit_technician.features.chat.data.dto

/** GET /jobs/:id/messages returns {data: [messages], hasMore}. */
data class MessagesResponseDto(
    val data: List<JobMessageDto>?,
    val hasMore: Boolean = false,
)
