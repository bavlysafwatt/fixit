package com.bavly.fixit_technician.features.technician.domain.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.technician.domain.model.TechnicianProfile

interface TechnicianRepository {
    suspend fun updateProfile(
        categoryIds: List<String>,
        districtIds: List<String>,
    ): Result<TechnicianProfile>

    suspend fun updateAvailability(isAvailable: Boolean): Result<TechnicianProfile>
}
