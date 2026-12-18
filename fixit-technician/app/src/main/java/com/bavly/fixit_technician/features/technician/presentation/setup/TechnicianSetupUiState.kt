package com.bavly.fixit_technician.features.technician.presentation.setup

import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.features.catalog.domain.model.Category
import com.bavly.fixit_technician.features.catalog.domain.model.City
import com.bavly.fixit_technician.features.catalog.domain.model.District

data class TechnicianSetupUiState(
    val isLoading: Boolean = true,
    val categories: List<Category> = emptyList(),
    val districtsByCity: Map<City, List<District>> = emptyMap(),
    val selectedCategoryIds: Set<String> = emptySet(),
    val selectedDistrictIds: Set<String> = emptySet(),
    val isSaving: Boolean = false,
    val isSaved: Boolean = false,
    val error: AppError? = null,
)
