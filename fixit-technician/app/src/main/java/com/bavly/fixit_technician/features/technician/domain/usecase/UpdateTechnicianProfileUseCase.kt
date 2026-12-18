package com.bavly.fixit_technician.features.technician.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.technician.domain.model.TechnicianProfile
import com.bavly.fixit_technician.features.technician.domain.repository.TechnicianRepository
import javax.inject.Inject

class UpdateTechnicianProfileUseCase @Inject constructor(
    private val technicianRepository: TechnicianRepository,
) {
    suspend operator fun invoke(
        categoryIds: List<String>,
        districtIds: List<String>,
    ): Result<TechnicianProfile> =
        technicianRepository.updateProfile(categoryIds, districtIds)
}
