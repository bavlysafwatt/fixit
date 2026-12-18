package com.bavly.fixit_technician.features.catalog.data.remote

import com.bavly.fixit_technician.core.data.dto.BaseResponse
import com.bavly.fixit_technician.features.catalog.data.dto.CategoriesDataDto
import com.bavly.fixit_technician.features.catalog.data.dto.CitiesDataDto
import com.bavly.fixit_technician.features.catalog.data.dto.DistrictsDataDto
import retrofit2.http.GET
import retrofit2.http.Path

interface CatalogApi {
    @GET("api/v1/cities")
    suspend fun getCities(): BaseResponse<CitiesDataDto>

    @GET("api/v1/categories")
    suspend fun getCategories(): BaseResponse<CategoriesDataDto>

    @GET("api/v1/cities/{cityId}/districts")
    suspend fun getDistricts(@Path("cityId") cityId: String): BaseResponse<DistrictsDataDto>
}
