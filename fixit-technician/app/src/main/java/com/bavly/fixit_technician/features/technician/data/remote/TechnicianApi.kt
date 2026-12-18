package com.bavly.fixit_technician.features.technician.data.remote

import com.bavly.fixit_technician.core.data.dto.BaseResponse
import com.bavly.fixit_technician.features.technician.data.dto.AvailabilityRequest
import com.bavly.fixit_technician.features.technician.data.dto.TechnicianProfileDataDto
import com.bavly.fixit_technician.features.technician.data.dto.TechnicianProfileRequest
import retrofit2.http.Body
import retrofit2.http.PATCH
import retrofit2.http.PUT

interface TechnicianApi {
    @PUT("api/v1/technicians/me")
    suspend fun updateProfile(
        @Body request: TechnicianProfileRequest,
    ): BaseResponse<TechnicianProfileDataDto>

    @PATCH("api/v1/technicians/me/availability")
    suspend fun updateAvailability(
        @Body request: AvailabilityRequest,
    ): BaseResponse<TechnicianProfileDataDto>
}
