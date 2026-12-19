package com.bavly.fixit_technician.features.jobs.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.jobs.domain.model.AvailableJobsPage
import com.bavly.fixit_technician.features.jobs.domain.repository.JobRepository
import javax.inject.Inject

class GetAvailableJobsUseCase @Inject constructor(
    private val jobRepository: JobRepository,
) {
    suspend operator fun invoke(page: Int, limit: Int): Result<AvailableJobsPage> =
        jobRepository.getAvailableJobs(page, limit)
}
