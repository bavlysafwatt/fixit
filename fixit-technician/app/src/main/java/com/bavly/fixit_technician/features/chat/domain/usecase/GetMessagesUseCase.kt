package com.bavly.fixit_technician.features.chat.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.chat.domain.model.MessagesPage
import com.bavly.fixit_technician.features.chat.domain.repository.ChatRepository
import javax.inject.Inject

class GetMessagesUseCase @Inject constructor(
    private val chatRepository: ChatRepository,
) {
    suspend operator fun invoke(
        jobId: String,
        before: String? = null,
        limit: Int = 30,
    ): Result<MessagesPage> = chatRepository.getMessages(jobId, before, limit)
}
