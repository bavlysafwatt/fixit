package com.bavly.fixit_technician.features.technician.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.technician.domain.model.TechnicianProfile
import com.bavly.fixit_technician.features.technician.domain.repository.TechnicianRepository
import javax.inject.Inject

class UpdateAvailabilityUseCase @Inject constructor(
    private val technicianRepository: TechnicianRepository,
) {
    suspend operator fun invoke(isAvailable: Boolean): Result<TechnicianProfile> =
        technicianRepository.updateAvailability(isAvailable)
}
