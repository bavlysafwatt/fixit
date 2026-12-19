package com.bavly.fixit_technician.features.jobs.domain.model

data class AvailableJobsPage(
    val jobs: List<Job>,
    val hasMore: Boolean,
)
