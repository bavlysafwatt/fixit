package com.bavly.fixit_technician.features.splash.presentation

data class SplashUiState(
    val destination: SplashDestination? = null,
)

enum class SplashDestination { Login, Home }
