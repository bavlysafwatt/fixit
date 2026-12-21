package com.bavly.fixit_technician.features.chat.domain.model

data class MessagesPage(
    val messages: List<JobMessage>,
    val hasMore: Boolean,
)
