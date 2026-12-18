package com.bavly.fixit_technician.features.auth.data.dto

import com.bavly.fixit_technician.features.auth.domain.model.User

data class UserDto(
    val id: String,
    val name: String,
    val phone: String,
    val role: String,
) {
    fun toDomain(): User = User(id = id, name = name, phone = phone, role = role)
}
