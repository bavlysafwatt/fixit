package com.bavly.fixit_technician.features.chat.presentation.chat

import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.features.chat.domain.model.JobMessage
import com.bavly.fixit_technician.features.jobs.domain.model.Job

data class ChatUiState(
    val isLoading: Boolean = true,
    val job: Job? = null,
    /** Newest first. */
    val messages: List<JobMessage> = emptyList(),
    val hasMore: Boolean = false,
    val isLoadingMore: Boolean = false,
    val isSending: Boolean = false,
    val error: AppError? = null,
) {
    val isWritable: Boolean
        get() = job?.canChat == true
}
