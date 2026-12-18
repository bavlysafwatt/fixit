package com.bavly.fixit_technician.features.technician.data.dto

import com.bavly.fixit_technician.features.technician.domain.model.TechnicianProfile

data class TechnicianProfileDto(
    val categoryIds: List<String> = emptyList(),
    val districtIds: List<String> = emptyList(),
    val isAvailable: Boolean = false,
) {
    fun toDomain(): TechnicianProfile = TechnicianProfile(
        categoryIds = categoryIds,
        districtIds = districtIds,
        isAvailable = isAvailable,
    )
}

data class TechnicianProfileDataDto(
    val technicianProfile: TechnicianProfileDto,
)
