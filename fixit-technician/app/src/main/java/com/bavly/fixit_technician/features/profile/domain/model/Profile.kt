package com.bavly.fixit_technician.features.profile.domain.model

import com.bavly.fixit_technician.features.technician.domain.model.TechnicianProfile

data class Profile(
    val id: String,
    val name: String,
    val phone: String,
    val role: String,
    val technicianProfile: TechnicianProfile?,
)
