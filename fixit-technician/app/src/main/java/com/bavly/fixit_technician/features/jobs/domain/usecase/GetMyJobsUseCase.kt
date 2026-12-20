package com.bavly.fixit_technician.features.jobs.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.jobs.domain.model.JobsPage
import com.bavly.fixit_technician.features.jobs.domain.repository.JobRepository
import javax.inject.Inject

class GetMyJobsUseCase @Inject constructor(
    private val jobRepository: JobRepository,
) {
    suspend operator fun invoke(
        page: Int,
        limit: Int,
        status: String?,
    ): Result<JobsPage> = jobRepository.getMyJobs(page, limit, status)
}
