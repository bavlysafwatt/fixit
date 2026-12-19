package com.bavly.fixit_technician.features.jobs.data.dto

/** GET /jobs/available returns {data: [jobs], hasMore}. */
data class JobsListResponseDto(
    val data: List<JobDto>?,
    val hasMore: Boolean = false,
)
