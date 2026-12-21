package com.bavly.fixit_technician.features.jobs.data.dto

import com.bavly.fixit_technician.features.jobs.domain.model.Job
import java.time.OffsetDateTime

data class JobDto(
    val id: String,
    val category: NamedRefDto?,
    val district: NamedRefDto?,
    val addressDetails: String?,
    val description: String,
    val preferredTime: String?,
    val photos: List<JobPhotoDto>?,
    val status: String,
    val statusHistory: List<JobStatusEntryDto>?,
    val review: JobReviewDto?,
    val customer: JobCustomerDto?,
    val technician: NamedRefDto?,
    val createdAt: String?,
) {
    fun toDomain(): Job = Job(
        id = id,
        categoryName = category?.name,
        districtName = district?.name,
        addressDetails = addressDetails,
        description = description,
        preferredTime = preferredTime?.let { OffsetDateTime.parse(it) },
        photos = photos?.map { it.toDomain() } ?: emptyList(),
        status = status,
        statusHistory = statusHistory?.map { it.toDomain() } ?: emptyList(),
        reviewRating = review?.rating,
        reviewComment = review?.comment,
        customerName = customer?.name,
        customerPhone = customer?.phone,
        technicianId = technician?.id,
        createdAt = createdAt?.let { OffsetDateTime.parse(it) },
    )
}
