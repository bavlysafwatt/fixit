package com.bavly.fixit_technician.features.auth.domain.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.auth.domain.model.User

interface AuthRepository {
    suspend fun login(phone: String, password: String): Result<User>

    suspend fun register(name: String, phone: String, password: String): Result<User>

    suspend fun logout(): Result<Unit>
}
