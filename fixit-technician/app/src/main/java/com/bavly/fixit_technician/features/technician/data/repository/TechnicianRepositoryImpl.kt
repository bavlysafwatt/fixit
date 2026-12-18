package com.bavly.fixit_technician.features.technician.data.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.core.network.safeApiCall
import com.bavly.fixit_technician.features.technician.data.dto.AvailabilityRequest
import com.bavly.fixit_technician.features.technician.data.dto.TechnicianProfileRequest
import com.bavly.fixit_technician.features.technician.data.remote.TechnicianApi
import com.bavly.fixit_technician.features.technician.domain.model.TechnicianProfile
import com.bavly.fixit_technician.features.technician.domain.repository.TechnicianRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class TechnicianRepositoryImpl @Inject constructor(
    private val technicianApi: TechnicianApi,
) : TechnicianRepository {

    override suspend fun updateProfile(
        categoryIds: List<String>,
        districtIds: List<String>,
    ): Result<TechnicianProfile> = safeApiCall {
        technicianApi.updateProfile(TechnicianProfileRequest(categoryIds, districtIds))
            .data?.technicianProfile?.toDomain() ?: throw AppError.Unknown()
    }

    override suspend fun updateAvailability(
        isAvailable: Boolean,
    ): Result<TechnicianProfile> = safeApiCall {
        technicianApi.updateAvailability(AvailabilityRequest(isAvailable))
            .data?.technicianProfile?.toDomain() ?: throw AppError.Unknown()
    }
}
