package com.bavly.fixit_technician.features.jobs.data.dto

import com.bavly.fixit_technician.features.jobs.domain.model.JobPhoto

data class JobPhotoDto(
    val id: String,
    val url: String,
) {
    fun toDomain(): JobPhoto = JobPhoto(id = id, url = url)
}
