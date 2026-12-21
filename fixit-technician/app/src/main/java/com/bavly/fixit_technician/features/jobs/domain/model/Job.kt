package com.bavly.fixit_technician.features.jobs.domain.model

import java.time.OffsetDateTime

data class Job(
    val id: String,
    val categoryName: String?,
    val districtName: String?,
    val addressDetails: String?,
    val description: String,
    val preferredTime: OffsetDateTime?,
    val photos: List<JobPhoto>,
    val status: String,
    val statusHistory: List<JobStatusEntry>,
    val reviewRating: Int?,
    val reviewComment: String?,
    val customerName: String?,
    val customerPhone: String?,
    val technicianId: String?,
    val createdAt: OffsetDateTime?,
) {
    val isPending: Boolean
        get() = status == "PENDING"

    val canChat: Boolean
        get() = status in setOf("ACCEPTED", "ON_THE_WAY", "IN_PROGRESS")

    val hasChat: Boolean
        get() = status != "PENDING"

    /** The next status the technician can move this job to, or null. */
    val nextStatusAction: String?
        get() = when (status) {
            "ACCEPTED" -> "ON_THE_WAY"
            "ON_THE_WAY" -> "IN_PROGRESS"
            "IN_PROGRESS" -> "COMPLETED"
            else -> null
        }
}
