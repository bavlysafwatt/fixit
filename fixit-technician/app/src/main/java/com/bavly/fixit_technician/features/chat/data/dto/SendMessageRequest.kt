package com.bavly.fixit_technician.features.chat.data.dto

data class SendMessageRequest(
    val text: String,
    val clientMessageId: String,
)
