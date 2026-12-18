package com.bavly.fixit_technician.features.technician.domain.model

data class TechnicianProfile(
    val categoryIds: List<String> = emptyList(),
    val districtIds: List<String> = emptyList(),
    val isAvailable: Boolean = false,
) {
    val isComplete: Boolean
        get() = categoryIds.isNotEmpty() && districtIds.isNotEmpty()
}
