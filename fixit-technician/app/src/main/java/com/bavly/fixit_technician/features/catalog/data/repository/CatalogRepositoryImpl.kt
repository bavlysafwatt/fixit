package com.bavly.fixit_technician.features.catalog.data.repository

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.core.network.safeApiCall
import com.bavly.fixit_technician.features.catalog.data.remote.CatalogApi
import com.bavly.fixit_technician.features.catalog.domain.model.Category
import com.bavly.fixit_technician.features.catalog.domain.model.City
import com.bavly.fixit_technician.features.catalog.domain.model.District
import com.bavly.fixit_technician.features.catalog.domain.repository.CatalogRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class CatalogRepositoryImpl @Inject constructor(
    private val catalogApi: CatalogApi,
) : CatalogRepository {

    override suspend fun getCities(): Result<List<City>> = safeApiCall {
        catalogApi.getCities().data?.toDomain() ?: throw AppError.Unknown()
    }

    override suspend fun getCategories(): Result<List<Category>> = safeApiCall {
        catalogApi.getCategories().data?.toDomain() ?: throw AppError.Unknown()
    }

    override suspend fun getDistricts(cityId: String): Result<List<District>> = safeApiCall {
        catalogApi.getDistricts(cityId).data?.toDomain() ?: throw AppError.Unknown()
    }
}
