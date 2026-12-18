package com.bavly.fixit_technician.features.profile.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.profile.domain.model.Profile
import com.bavly.fixit_technician.features.profile.domain.repository.ProfileRepository
import javax.inject.Inject

class GetMeUseCase @Inject constructor(
    private val profileRepository: ProfileRepository,
) {
    suspend operator fun invoke(): Result<Profile> = profileRepository.getMe()
}
