package com.bavly.fixit_technician.features.chat.data.remote

import com.bavly.fixit_technician.core.data.dto.BaseResponse
import com.bavly.fixit_technician.features.chat.data.dto.MessageDataDto
import com.bavly.fixit_technician.features.chat.data.dto.MessagesResponseDto
import com.bavly.fixit_technician.features.chat.data.dto.SendMessageRequest
import retrofit2.http.Body
import retrofit2.http.GET
import retrofit2.http.POST
import retrofit2.http.Path
import retrofit2.http.Query

interface ChatApi {
    @GET("api/v1/jobs/{id}/messages")
    suspend fun getMessages(
        @Path("id") jobId: String,
        @Query("before") before: String?,
        @Query("limit") limit: Int,
    ): MessagesResponseDto

    @POST("api/v1/jobs/{id}/messages")
    suspend fun sendMessage(
        @Path("id") jobId: String,
        @Body request: SendMessageRequest,
    ): BaseResponse<MessageDataDto>
}
