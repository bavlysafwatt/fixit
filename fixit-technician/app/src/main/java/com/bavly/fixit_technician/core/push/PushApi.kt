package com.bavly.fixit_technician.core.push

import retrofit2.http.Body
import retrofit2.http.POST

interface PushApi {
    @POST("api/v1/auth/fcm-token")
    suspend fun setFcmToken(@Body request: FcmTokenRequest)
}
