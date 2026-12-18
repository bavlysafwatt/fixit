package com.bavly.fixit_technician.features.catalog.data.dto

import com.bavly.fixit_technician.features.catalog.domain.model.District

data class DistrictDto(
    val id: String,
    val cityId: String,
    val name: String,
) {
    fun toDomain(): District = District(id = id, cityId = cityId, name = name)
}
