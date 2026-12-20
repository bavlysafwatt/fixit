package com.bavly.fixit_technician.features.jobs.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.jobs.domain.model.Job
import com.bavly.fixit_technician.features.jobs.domain.repository.JobRepository
import javax.inject.Inject

class UpdateJobStatusUseCase @Inject constructor(
    private val jobRepository: JobRepository,
) {
    suspend operator fun invoke(jobId: String, status: String): Result<Job> =
        jobRepository.updateStatus(jobId, status)
}
