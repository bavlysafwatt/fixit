package com.bavly.fixit_technician.features.jobs.data.dto

import com.bavly.fixit_technician.features.jobs.domain.model.JobStatusEntry
import java.time.OffsetDateTime

data class JobStatusEntryDto(
    val status: String,
    val changedAt: String?,
) {
    fun toDomain(): JobStatusEntry = JobStatusEntry(
        status = status,
        changedAt = changedAt?.let { OffsetDateTime.parse(it) },
    )
}
