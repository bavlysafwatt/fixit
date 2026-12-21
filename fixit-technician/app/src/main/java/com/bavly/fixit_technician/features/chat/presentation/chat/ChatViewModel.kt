package com.bavly.fixit_technician.features.chat.presentation.chat

import androidx.lifecycle.SavedStateHandle
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import androidx.navigation.toRoute
import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.navigation.Route
import com.bavly.fixit_technician.core.network.messageRes
import com.bavly.fixit_technician.core.realtime.SocketManager
import com.bavly.fixit_technician.core.realtime.SocketMessageEvent
import com.bavly.fixit_technician.core.utils.generateUuid
import com.bavly.fixit_technician.features.chat.domain.model.JobMessage
import com.bavly.fixit_technician.features.chat.domain.usecase.GetMessagesUseCase
import com.bavly.fixit_technician.features.chat.domain.usecase.SendMessageUseCase
import com.bavly.fixit_technician.features.jobs.domain.usecase.GetJobUseCase
import dagger.hilt.android.lifecycle.HiltViewModel
import java.time.OffsetDateTime
import javax.inject.Inject
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharedFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asSharedFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

@HiltViewModel
class ChatViewModel @Inject constructor(
    private val getJobUseCase: GetJobUseCase,
    private val getMessagesUseCase: GetMessagesUseCase,
    private val sendMessageUseCase: SendMessageUseCase,
    private val socketManager: SocketManager,
    savedStateHandle: SavedStateHandle,
) : ViewModel() {

    private val jobId: String = savedStateHandle.toRoute<Route.Chat>().jobId

    private val _uiState = MutableStateFlow(ChatUiState())
    val uiState: StateFlow<ChatUiState> = _uiState.asStateFlow()

    private val _messages = MutableSharedFlow<Int>(extraBufferCapacity = 1)
    val messages: SharedFlow<Int> = _messages.asSharedFlow()

    init {
        observeRealtime()
        loadJob()
        loadFirstPage()
    }

    private fun observeRealtime() {
        viewModelScope.launch {
            socketManager.messageStream.collect(::onSocketMessage)
        }

        viewModelScope.launch {
            socketManager.reconnectStream.collect { syncLatest() }
        }

        viewModelScope.launch {
            socketManager.connect()
            socketManager.joinJob(jobId)
        }
    }

    private fun loadJob() {
        viewModelScope.launch {
            when (val result = getJobUseCase(jobId)) {
                is Result.Success -> _uiState.update { it.copy(job = result.data) }
                is Result.Error -> Unit
            }
        }
    }

    private fun loadFirstPage() {
        viewModelScope.launch {
            _uiState.update { it.copy(isLoading = true, error = null) }

            when (val result = getMessagesUseCase(jobId)) {
                is Result.Success -> _uiState.update {
                    it.copy(
                        isLoading = false,
                        messages = result.data.messages,
                        hasMore = result.data.hasMore,
                    )
                }
                is Result.Error -> _uiState.update {
                    it.copy(isLoading = false, error = result.error)
                }
            }
        }
    }

    private fun syncLatest() {
        viewModelScope.launch {
            val result = getMessagesUseCase(jobId)

            if (result is Result.Success) {
                _uiState.update {
                    it.copy(messages = mergeNewestFirst(it.messages, result.data.messages))
                }
            }
        }
    }

    fun loadMore() {
        val state = _uiState.value
        if (!state.hasMore || state.isLoadingMore || state.messages.isEmpty()) {
            return
        }

        viewModelScope.launch {
            _uiState.update { it.copy(isLoadingMore = true) }

            when (val result = getMessagesUseCase(jobId, before = state.messages.last().id)) {
                is Result.Success -> _uiState.update {
                    it.copy(
                        isLoadingMore = false,
                        messages = mergeNewestFirst(it.messages, result.data.messages),
                        hasMore = result.data.hasMore,
                    )
                }
                is Result.Error -> _uiState.update {
                    it.copy(isLoadingMore = false, error = result.error)
                }
            }
        }
    }

    fun send(text: String) {
        val trimmed = text.trim()

        if (trimmed.isEmpty() || _uiState.value.isSending || !_uiState.value.isWritable) {
            return
        }

        viewModelScope.launch {
            _uiState.update { it.copy(isSending = true) }

            when (val result = sendMessageUseCase(jobId, trimmed, generateUuid())) {
                is Result.Success -> _uiState.update {
                    it.copy(
                        isSending = false,
                        messages = mergeNewestFirst(it.messages, listOf(result.data)),
                    )
                }
                is Result.Error -> {
                    _uiState.update { it.copy(isSending = false) }
                    _messages.emit(result.error.messageRes())
                }
            }
        }
    }

    private fun onSocketMessage(event: SocketMessageEvent) {
        if (event.jobId != jobId) {
            return
        }

        val message = JobMessage(
            id = event.id,
            jobId = event.jobId,
            senderId = event.senderId,
            text = event.text,
            clientMessageId = event.clientMessageId,
            createdAt = event.createdAt,
        )

        _uiState.update { it.copy(messages = mergeNewestFirst(it.messages, listOf(message))) }
    }

    private fun mergeNewestFirst(
        current: List<JobMessage>,
        incoming: List<JobMessage>,
    ): List<JobMessage> {
        val byId = current.associateBy { it.id }.toMutableMap()
        incoming.forEach { byId[it.id] = it }

        return byId.values.sortedByDescending {
            it.createdAt ?: OffsetDateTime.MIN
        }
    }

    override fun onCleared() {
        socketManager.leaveJob()
        super.onCleared()
    }
}
