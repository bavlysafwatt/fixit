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
    val photos: List<JobPhotoDto> = emptyList(),
    val status: String,
    val statusHistory: List<JobStatusEntryDto> = emptyList(),
    val review: JobReviewDto?,
    val customer: JobCustomerDto?,
    val createdAt: String?,
) {
    fun toDomain(): Job = Job(
        id = id,
        categoryName = category?.name,
        districtName = district?.name,
        addressDetails = addressDetails,
        description = description,
        preferredTime = preferredTime?.let { OffsetDateTime.parse(it) },
        photos = photos.map { it.toDomain() },
        status = status,
        statusHistory = statusHistory.map { it.toDomain() },
        reviewRating = review?.rating,
        reviewComment = review?.comment,
        customerName = customer?.name,
        customerPhone = customer?.phone,
        createdAt = createdAt?.let { OffsetDateTime.parse(it) },
    )
}
