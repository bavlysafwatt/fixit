package com.bavly.fixit_technician.features.catalog.domain.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.catalog.domain.model.Category
import com.bavly.fixit_technician.features.catalog.domain.model.City
import com.bavly.fixit_technician.features.catalog.domain.model.District

interface CatalogRepository {
    suspend fun getCities(): Result<List<City>>

    suspend fun getCategories(): Result<List<Category>>

    suspend fun getDistricts(cityId: String): Result<List<District>>
}
