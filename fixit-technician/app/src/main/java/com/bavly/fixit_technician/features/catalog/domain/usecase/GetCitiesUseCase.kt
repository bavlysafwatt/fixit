package com.bavly.fixit_technician.features.catalog.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.catalog.domain.model.City
import com.bavly.fixit_technician.features.catalog.domain.repository.CatalogRepository
import javax.inject.Inject

class GetCitiesUseCase @Inject constructor(
    private val catalogRepository: CatalogRepository,
) {
    suspend operator fun invoke(): Result<List<City>> = catalogRepository.getCities()
}
