package com.bavly.fixit_technician.features.jobs.data.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.core.network.safeApiCall
import com.bavly.fixit_technician.features.jobs.data.dto.StatusUpdateRequest
import com.bavly.fixit_technician.features.jobs.data.remote.JobApi
import com.bavly.fixit_technician.features.jobs.domain.model.Job
import com.bavly.fixit_technician.features.jobs.domain.model.JobsPage
import com.bavly.fixit_technician.features.jobs.domain.repository.JobRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class JobRepositoryImpl @Inject constructor(
    private val jobApi: JobApi,
) : JobRepository {

    override suspend fun getAvailableJobs(page: Int, limit: Int): Result<JobsPage> =
        safeApiCall {
            val response = jobApi.getAvailableJobs(page, limit)
            JobsPage(
                jobs = response.data?.map { it.toDomain() } ?: emptyList(),
                hasMore = response.hasMore,
            )
        }

    override suspend fun getMyJobs(
        page: Int,
        limit: Int,
        status: String?,
    ): Result<JobsPage> = safeApiCall {
        val response = jobApi.getMyJobs(page, limit, status)
        JobsPage(
            jobs = response.data?.map { it.toDomain() } ?: emptyList(),
            hasMore = response.hasMore,
        )
    }

    override suspend fun getJobById(jobId: String): Result<Job> = safeApiCall {
        jobApi.getJobById(jobId).data?.job?.toDomain() ?: throw AppError.Unknown()
    }

    override suspend fun acceptJob(jobId: String): Result<Job> = safeApiCall {
        jobApi.acceptJob(jobId).data?.job?.toDomain() ?: throw AppError.Unknown()
    }

    override suspend fun updateStatus(jobId: String, status: String): Result<Job> = safeApiCall {
        jobApi.updateStatus(jobId, StatusUpdateRequest(status))
            .data?.job?.toDomain() ?: throw AppError.Unknown()
    }
}
