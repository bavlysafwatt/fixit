package com.bavly.fixit_technician.features.catalog.domain.usecase

import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.features.catalog.domain.model.Category
import com.bavly.fixit_technician.features.catalog.domain.repository.CatalogRepository
import javax.inject.Inject

class GetCategoriesUseCase @Inject constructor(
    private val catalogRepository: CatalogRepository,
) {
    suspend operator fun invoke(): Result<List<Category>> = catalogRepository.getCategories()
}
