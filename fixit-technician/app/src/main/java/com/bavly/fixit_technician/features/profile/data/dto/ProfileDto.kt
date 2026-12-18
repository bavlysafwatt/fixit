package com.bavly.fixit_technician.features.profile.data.dto

import com.bavly.fixit_technician.features.profile.domain.model.Profile
import com.bavly.fixit_technician.features.technician.data.dto.TechnicianProfileDto

data class ProfileDto(
    val id: String,
    val name: String,
    val phone: String,
    val role: String,
    val technicianProfile: TechnicianProfileDto? = null,
) {
    fun toDomain(): Profile = Profile(
        id = id,
        name = name,
        phone = phone,
        role = role,
        technicianProfile = technicianProfile?.toDomain(),
    )
}

data class MeDataDto(
    val user: ProfileDto,
)
