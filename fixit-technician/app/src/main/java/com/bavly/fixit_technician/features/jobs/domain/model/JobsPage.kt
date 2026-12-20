package com.bavly.fixit_technician.features.jobs.domain.model

data class JobsPage(
    val jobs: List<Job>,
    val hasMore: Boolean,
)
