package com.bavly.fixit_technician.features.auth.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.auth.domain.model.User
import com.bavly.fixit_technician.features.auth.domain.repository.AuthRepository
import javax.inject.Inject

class RegisterUseCase @Inject constructor(
    private val authRepository: AuthRepository,
) {
    suspend operator fun invoke(
        name: String,
        phone: String,
        password: String,
    ): Result<User> = authRepository.register(name, phone, password)
}
