package com.bavly.fixit_technician.features.technician.presentation.setup

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.domain.Result
import com.bavly.fixit_technician.core.network.messageRes
import com.bavly.fixit_technician.features.catalog.domain.model.City
import com.bavly.fixit_technician.features.catalog.domain.model.District
import com.bavly.fixit_technician.features.catalog.domain.usecase.GetCategoriesUseCase
import com.bavly.fixit_technician.features.catalog.domain.usecase.GetCitiesUseCase
import com.bavly.fixit_technician.features.catalog.domain.usecase.GetDistrictsUseCase
import com.bavly.fixit_technician.features.profile.domain.usecase.GetMeUseCase
import com.bavly.fixit_technician.features.technician.domain.usecase.UpdateTechnicianProfileUseCase
import dagger.hilt.android.lifecycle.HiltViewModel
import javax.inject.Inject
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharedFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asSharedFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.update
import kotlinx.coroutines.launch

@HiltViewModel
class TechnicianSetupViewModel @Inject constructor(
    private val getCitiesUseCase: GetCitiesUseCase,
    private val getCategoriesUseCase: GetCategoriesUseCase,
    private val getDistrictsUseCase: GetDistrictsUseCase,
    private val getMeUseCase: GetMeUseCase,
    private val updateTechnicianProfileUseCase: UpdateTechnicianProfileUseCase,
) : ViewModel() {

    private val _uiState = MutableStateFlow(TechnicianSetupUiState())
    val uiState: StateFlow<TechnicianSetupUiState> = _uiState.asStateFlow()

    private val _messages = MutableSharedFlow<Int>(extraBufferCapacity = 1)
    val messages: SharedFlow<Int> = _messages.asSharedFlow()

    init {
        load()
    }

    fun load() {
        viewModelScope.launch {
            _uiState.update { it.copy(isLoading = true, error = null) }

            val categories = when (val result = getCategoriesUseCase()) {
                is Result.Success -> result.data
                is Result.Error -> {
                    _uiState.update { it.copy(isLoading = false, error = result.error) }
                    return@launch
                }
            }

            val cities = when (val result = getCitiesUseCase()) {
                is Result.Success -> result.data
                is Result.Error -> {
                    _uiState.update { it.copy(isLoading = false, error = result.error) }
                    return@launch
                }
            }

            val districtsByCity = mutableMapOf<City, List<District>>()
            for (city in cities) {
                when (val result = getDistrictsUseCase(city.id)) {
                    is Result.Success -> districtsByCity[city] = result.data
                    is Result.Error -> {
                        _uiState.update { it.copy(isLoading = false, error = result.error) }
                        return@launch
                    }
                }
            }

            val technicianProfile = (getMeUseCase() as? Result.Success)?.data?.technicianProfile

            _uiState.update {
                it.copy(
                    isLoading = false,
                    categories = categories,
                    districtsByCity = districtsByCity,
                    selectedCategoryIds = technicianProfile?.categoryIds?.toSet() ?: emptySet(),
                    selectedDistrictIds = technicianProfile?.districtIds?.toSet() ?: emptySet(),
                )
            }
        }
    }

    fun toggleCategory(categoryId: String) {
        _uiState.update {
            it.copy(selectedCategoryIds = it.selectedCategoryIds.toggle(categoryId))
        }
    }

    fun toggleDistrict(districtId: String) {
        _uiState.update {
            it.copy(selectedDistrictIds = it.selectedDistrictIds.toggle(districtId))
        }
    }

    fun save() {
        val state = _uiState.value

        if (state.selectedCategoryIds.isEmpty()) {
            _messages.tryEmit(R.string.select_at_least_one_category)
            return
        }

        if (state.selectedDistrictIds.isEmpty()) {
            _messages.tryEmit(R.string.select_at_least_one_district)
            return
        }

        viewModelScope.launch {
            _uiState.update { it.copy(isSaving = true, error = null) }

            when (
                val result = updateTechnicianProfileUseCase(
                    state.selectedCategoryIds.toList(),
                    state.selectedDistrictIds.toList(),
                )
            ) {
                is Result.Success -> _uiState.update {
                    it.copy(isSaving = false, isSaved = true)
                }
                is Result.Error -> {
                    _uiState.update { it.copy(isSaving = false, error = result.error) }
                    _messages.emit(result.error.messageRes())
                }
            }
        }
    }
}

private fun Set<String>.toggle(value: String): Set<String> =
    if (contains(value)) this - value else this + value
