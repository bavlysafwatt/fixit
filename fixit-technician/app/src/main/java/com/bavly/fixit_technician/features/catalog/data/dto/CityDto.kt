package com.bavly.fixit_technician.features.catalog.data.dto

import com.bavly.fixit_technician.features.catalog.domain.model.City

data class CityDto(
    val id: String,
    val name: String,
) {
    fun toDomain(): City = City(id = id, name = name)
}
