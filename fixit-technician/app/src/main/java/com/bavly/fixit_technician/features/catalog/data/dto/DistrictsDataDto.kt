package com.bavly.fixit_technician.features.catalog.data.dto

import com.bavly.fixit_technician.features.catalog.domain.model.District

data class DistrictsDataDto(
    val districts: List<DistrictDto> = emptyList(),
) {
    fun toDomain(): List<District> = districts.map { it.toDomain() }
}
