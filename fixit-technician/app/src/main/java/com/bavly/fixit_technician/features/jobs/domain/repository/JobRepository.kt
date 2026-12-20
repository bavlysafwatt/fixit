package com.bavly.fixit_technician.features.jobs.domain.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.jobs.domain.model.Job
import com.bavly.fixit_technician.features.jobs.domain.model.JobsPage

interface JobRepository {
    suspend fun getAvailableJobs(page: Int, limit: Int): Result<JobsPage>

    suspend fun getMyJobs(page: Int, limit: Int, status: String?): Result<JobsPage>

    suspend fun getJobById(jobId: String): Result<Job>

    suspend fun acceptJob(jobId: String): Result<Job>

    suspend fun updateStatus(jobId: String, status: String): Result<Job>
}
