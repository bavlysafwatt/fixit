package com.bavly.fixit_technician.features.profile.domain.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.profile.domain.model.Profile

interface ProfileRepository {
    suspend fun getMe(): Result<Profile>

    suspend fun updateName(name: String): Result<Profile>
}
