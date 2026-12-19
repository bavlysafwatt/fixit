package com.bavly.fixit_technician.features.jobs.data.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.core.network.safeApiCall
import com.bavly.fixit_technician.features.jobs.data.remote.JobApi
import com.bavly.fixit_technician.features.jobs.domain.model.AvailableJobsPage
import com.bavly.fixit_technician.features.jobs.domain.model.Job
import com.bavly.fixit_technician.features.jobs.domain.repository.JobRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class JobRepositoryImpl @Inject constructor(
    private val jobApi: JobApi,
) : JobRepository {

    override suspend fun getAvailableJobs(page: Int, limit: Int): Result<AvailableJobsPage> =
        safeApiCall {
            val response = jobApi.getAvailableJobs(page, limit)
            AvailableJobsPage(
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
}
