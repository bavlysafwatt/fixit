package com.bavly.fixit_technician.features.chat.domain.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.chat.domain.model.JobMessage
import com.bavly.fixit_technician.features.chat.domain.model.MessagesPage

interface ChatRepository {
    suspend fun getMessages(
        jobId: String,
        before: String?,
        limit: Int,
    ): Result<MessagesPage>

    suspend fun sendMessage(
        jobId: String,
        text: String,
        clientMessageId: String,
    ): Result<JobMessage>
}
