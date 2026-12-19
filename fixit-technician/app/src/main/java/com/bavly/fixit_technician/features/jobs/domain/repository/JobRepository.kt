package com.bavly.fixit_technician.features.jobs.domain.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.jobs.domain.model.AvailableJobsPage
import com.bavly.fixit_technician.features.jobs.domain.model.Job

interface JobRepository {
    suspend fun getAvailableJobs(page: Int, limit: Int): Result<AvailableJobsPage>

    suspend fun getJobById(jobId: String): Result<Job>

    suspend fun acceptJob(jobId: String): Result<Job>
}
