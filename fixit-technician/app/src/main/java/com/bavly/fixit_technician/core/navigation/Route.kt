package com.bavly.fixit_technician.core.navigation

import kotlinx.serialization.Serializable

sealed interface Route {
    @Serializable
    data object Splash : Route

    @Serializable
    data object AuthGraph : Route

    @Serializable
    data object Login : Route

    @Serializable
    data object Register : Route

    @Serializable
    data object MainGraph : Route

    @Serializable
    data object AvailableJobs : Route

    @Serializable
    data object MyJobs : Route

    @Serializable
    data object Profile : Route

    @Serializable
    data object TechnicianSetup : Route

    @Serializable
    data class JobDetail(val jobId: String) : Route

    @Serializable
    data class Chat(val jobId: String) : Route
}
