package com.bavly.fixit_technician.features.chat.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.chat.domain.model.JobMessage
import com.bavly.fixit_technician.features.chat.domain.repository.ChatRepository
import javax.inject.Inject

class SendMessageUseCase @Inject constructor(
    private val chatRepository: ChatRepository,
) {
    suspend operator fun invoke(
        jobId: String,
        text: String,
        clientMessageId: String,
    ): Result<JobMessage> = chatRepository.sendMessage(jobId, text, clientMessageId)
}
