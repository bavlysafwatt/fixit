package com.bavly.fixit_technician.features.jobs.domain.model

import java.time.OffsetDateTime

data class JobStatusEntry(
    val status: String,
    val changedAt: OffsetDateTime?,
)
