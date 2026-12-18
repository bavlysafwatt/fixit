package com.bavly.fixit_technician.features.catalog.data.dto

import com.bavly.fixit_technician.features.catalog.domain.model.Category

data class CategoryDto(
    val id: String,
    val name: String,
) {
    fun toDomain(): Category = Category(id = id, name = name)
}
