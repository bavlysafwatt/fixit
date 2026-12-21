package com.bavly.fixit_technician.core.realtime

import android.util.Log
import com.bavly.fixit_technician.BuildConfig
import com.bavly.fixit_technician.core.network.TokenRefresher
import io.socket.client.IO
import io.socket.client.Socket
import io.socket.engineio.client.transports.WebSocket
import javax.inject.Inject
import javax.inject.Singleton
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.SharedFlow
import kotlinx.coroutines.launch
import org.json.JSONObject

@Singleton
class SocketManager @Inject constructor(
    private val tokenRefresher: TokenRefresher,
) {
    private companion object {
        const val TAG = "SocketManager"
        const val MAX_AUTH_RETRIES = 2
    }

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.IO)

    private var socket: Socket? = null
    private var joinedJobId: String? = null
    private var generation = 0
    private var authRetries = 0
    private var hasConnectedBefore = false

    private val _messageStream = MutableSharedFlow<SocketMessageEvent>(extraBufferCapacity = 16)
    val messageStream: SharedFlow<SocketMessageEvent> = _messageStream

    private val _jobUpdateStream = MutableSharedFlow<SocketJobUpdateEvent>(extraBufferCapacity = 16)
    val jobUpdateStream: SharedFlow<SocketJobUpdateEvent> = _jobUpdateStream

    private val _reconnectStream = MutableSharedFlow<Unit>(extraBufferCapacity = 1)
    val reconnectStream: SharedFlow<Unit> = _reconnectStream

    suspend fun connect() {
        if (socket?.connected() == true) {
            return
        }

        val token = tokenRefresher.ensureValidAccessToken() ?: return
        openSocket(token)
    }

    private fun openSocket(token: String) {
        disposeSocket()

        val currentGeneration = ++generation

        val options = IO.Options().apply {
            transports = arrayOf(WebSocket.NAME)
            auth = mapOf("token" to token)
            // Never reuse a cached Manager: after a server disconnect it is
            // destroyed and keeps the old handshake/auth state.
            forceNew = true
            reconnection = true
        }

        val socket = IO.socket(BuildConfig.BASE_URL.trimEnd('/'), options)
        this.socket = socket

        socket.on(Socket.EVENT_CONNECT) {
            if (currentGeneration != generation) return@on

            authRetries = 0
            Log.d(TAG, "connected")
            joinCurrentJob()

            if (hasConnectedBefore) {
                _reconnectStream.tryEmit(Unit)
            }
            hasConnectedBefore = true
        }

        socket.on(Socket.EVENT_DISCONNECT) { args ->
            if (currentGeneration != generation) return@on

            val reason = args.firstOrNull()?.toString()
            Log.d(TAG, "disconnected: $reason")

            if (reason == "io server disconnect") {
                // The server closed us (token expiry): the old manager is dead.
                scope.launch {
                    val newToken = tokenRefresher.refresh()
                    if (newToken != null) {
                        openSocket(newToken)
                    }
                }
            }
        }

        socket.on(Socket.EVENT_CONNECT_ERROR) { args ->
            if (currentGeneration != generation) return@on

            val error = args.firstOrNull()?.toString().orEmpty()
            Log.d(TAG, "connect error: $error")

            if (error.contains("UNAUTHORIZED") && authRetries < MAX_AUTH_RETRIES) {
                authRetries++
                scope.launch {
                    val newToken = tokenRefresher.refresh()
                    if (newToken != null) {
                        openSocket(newToken)
                    }
                }
            }
        }

        socket.on("message:new") { args ->
            if (currentGeneration != generation) return@on

            (args.firstOrNull() as? JSONObject)?.let {
                _messageStream.tryEmit(SocketMessageEvent.fromJson(it))
            }
        }

        socket.on("job:updated") { args ->
            if (currentGeneration != generation) return@on

            (args.firstOrNull() as? JSONObject)?.let {
                _jobUpdateStream.tryEmit(SocketJobUpdateEvent.fromJson(it))
            }
        }

        socket.connect()
    }

    fun joinJob(jobId: String) {
        joinedJobId = jobId
        joinCurrentJob()
    }

    private fun joinCurrentJob() {
        val jobId = joinedJobId ?: return
        socket?.emit("job:join", JSONObject(mapOf("jobId" to jobId)))
    }

    fun leaveJob() {
        joinedJobId = null
    }

    fun disconnect() {
        joinedJobId = null
        hasConnectedBefore = false
        authRetries = 0
        generation++
        disposeSocket()
    }

    private fun disposeSocket() {
        val socket = socket ?: return
        this.socket = null

        try {
            socket.disconnect()
            socket.close()
        } catch (exception: Exception) {
            Log.d(TAG, "dispose error (ignored): ${exception.message}")
        }
    }
}
