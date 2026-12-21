package com.bavly.fixit_technician.features.chat.data.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.core.network.safeApiCall
import com.bavly.fixit_technician.features.chat.data.dto.SendMessageRequest
import com.bavly.fixit_technician.features.chat.data.remote.ChatApi
import com.bavly.fixit_technician.features.chat.domain.model.JobMessage
import com.bavly.fixit_technician.features.chat.domain.model.MessagesPage
import com.bavly.fixit_technician.features.chat.domain.repository.ChatRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class ChatRepositoryImpl @Inject constructor(
    private val chatApi: ChatApi,
) : ChatRepository {

    override suspend fun getMessages(
        jobId: String,
        before: String?,
        limit: Int,
    ): Result<MessagesPage> = safeApiCall {
        val response = chatApi.getMessages(jobId, before, limit)

        MessagesPage(
            messages = response.data?.map { it.toDomain() } ?: emptyList(),
            hasMore = response.hasMore,
        )
    }

    override suspend fun sendMessage(
        jobId: String,
        text: String,
        clientMessageId: String,
    ): Result<JobMessage> = safeApiCall {
        chatApi.sendMessage(jobId, SendMessageRequest(text, clientMessageId))
            .data?.message?.toDomain() ?: throw AppError.Unknown()
    }
}
