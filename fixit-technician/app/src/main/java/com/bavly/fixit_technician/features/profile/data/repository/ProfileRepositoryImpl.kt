package com.bavly.fixit_technician.features.profile.data.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.core.network.safeApiCall
import com.bavly.fixit_technician.features.profile.data.dto.UpdateNameRequest
import com.bavly.fixit_technician.features.profile.data.remote.ProfileApi
import com.bavly.fixit_technician.features.profile.domain.model.Profile
import com.bavly.fixit_technician.features.profile.domain.repository.ProfileRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class ProfileRepositoryImpl @Inject constructor(
    private val profileApi: ProfileApi,
) : ProfileRepository {

    override suspend fun getMe(): Result<Profile> = safeApiCall {
        profileApi.getMe().data?.user?.toDomain() ?: throw AppError.Unknown()
    }

    override suspend fun updateName(name: String): Result<Profile> = safeApiCall {
        profileApi.updateName(UpdateNameRequest(name))
            .data?.user?.toDomain() ?: throw AppError.Unknown()
    }
}
