package com.bavly.fixit_technician.features.catalog.data.dto

import com.bavly.fixit_technician.features.catalog.domain.model.Category

data class CategoriesDataDto(
    val categories: List<CategoryDto> = emptyList(),
) {
    fun toDomain(): List<Category> = categories.map { it.toDomain() }
}
