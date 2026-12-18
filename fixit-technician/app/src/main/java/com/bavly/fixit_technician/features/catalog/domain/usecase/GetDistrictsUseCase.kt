package com.bavly.fixit_technician.features.catalog.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.catalog.domain.model.District
import com.bavly.fixit_technician.features.catalog.domain.repository.CatalogRepository
import javax.inject.Inject

class GetDistrictsUseCase @Inject constructor(
    private val catalogRepository: CatalogRepository,
) {
    suspend operator fun invoke(cityId: String): Result<List<District>> =
        catalogRepository.getDistricts(cityId)
}
