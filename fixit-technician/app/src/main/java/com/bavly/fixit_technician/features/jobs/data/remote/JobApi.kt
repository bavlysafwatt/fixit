package com.bavly.fixit_technician.features.jobs.data.remote

import com.bavly.fixit_technician.core.data.dto.BaseResponse
import com.bavly.fixit_technician.features.jobs.data.dto.JobDataDto
import com.bavly.fixit_technician.features.jobs.data.dto.JobsListResponseDto
import com.bavly.fixit_technician.features.jobs.data.dto.StatusUpdateRequest
import retrofit2.http.Body
import retrofit2.http.GET
import retrofit2.http.PATCH
import retrofit2.http.POST
import retrofit2.http.Path
import retrofit2.http.Query

interface JobApi {
    @GET("api/v1/jobs/available")
    suspend fun getAvailableJobs(
        @Query("page") page: Int,
        @Query("limit") limit: Int,
    ): JobsListResponseDto

    @GET("api/v1/jobs/mine")
    suspend fun getMyJobs(
        @Query("page") page: Int,
        @Query("limit") limit: Int,
        @Query("status") status: String?,
    ): JobsListResponseDto

    @GET("api/v1/jobs/{id}")
    suspend fun getJobById(@Path("id") jobId: String): BaseResponse<JobDataDto>

    @POST("api/v1/jobs/{id}/accept")
    suspend fun acceptJob(@Path("id") jobId: String): BaseResponse<JobDataDto>

    @PATCH("api/v1/jobs/{id}/status")
    suspend fun updateStatus(
        @Path("id") jobId: String,
        @Body request: StatusUpdateRequest,
    ): BaseResponse<JobDataDto>
}
