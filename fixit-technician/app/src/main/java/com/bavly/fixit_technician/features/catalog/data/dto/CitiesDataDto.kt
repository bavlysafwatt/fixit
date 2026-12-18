package com.bavly.fixit_technician.features.catalog.data.dto

import com.bavly.fixit_technician.features.catalog.domain.model.City

data class CitiesDataDto(
    val cities: List<CityDto> = emptyList(),
) {
    fun toDomain(): List<City> = cities.map { it.toDomain() }
}
