package com.bavly.fixit_technician.features.profile.data.remote

import com.bavly.fixit_technician.core.data.dto.BaseResponse
import com.bavly.fixit_technician.features.profile.data.dto.MeDataDto
import com.bavly.fixit_technician.features.profile.data.dto.UpdateNameRequest
import retrofit2.http.Body
import retrofit2.http.GET
import retrofit2.http.PATCH

interface ProfileApi {
    @GET("api/v1/me")
    suspend fun getMe(): BaseResponse<MeDataDto>

    @PATCH("api/v1/me")
    suspend fun updateName(@Body request: UpdateNameRequest): BaseResponse<MeDataDto>
}
