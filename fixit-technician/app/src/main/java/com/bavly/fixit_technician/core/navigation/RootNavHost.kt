package com.bavly.fixit_technician.core.navigation

import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.bavly.fixit_technician.features.splash.presentation.SplashScreen

@Composable
fun RootNavHost(navController: NavHostController = rememberNavController()) {
    val sessionViewModel: SessionViewModel = hiltViewModel()

    LaunchedEffect(Unit) {
        sessionViewModel.sessionExpired.collect {
            navController.navigate(Route.AuthGraph) {
                popUpTo(0) { inclusive = true }
                launchSingleTop = true
            }
        }
    }

    NavHost(navController = navController, startDestination = Route.Splash) {
        composable<Route.Splash> {
            SplashScreen(
                onNavigateToLogin = {
                    navController.navigate(Route.AuthGraph) {
                        popUpTo<Route.Splash> { inclusive = true }
                    }
                },
                onNavigateToHome = {
                    navController.navigate(Route.MainGraph) {
                        popUpTo<Route.Splash> { inclusive = true }
                    }
                },
            )
        }

        composable<Route.AuthGraph> {
            AuthNavHost(
                onAuthenticated = {
                    navController.navigate(Route.MainGraph) {
                        popUpTo<Route.AuthGraph> { inclusive = true }
                    }
                },
            )
        }

        composable<Route.MainGraph> {
            MainNavHost(
                onLoggedOut = {
                    navController.navigate(Route.AuthGraph) {
                        popUpTo<Route.MainGraph> { inclusive = true }
                    }
                },
            )
        }
    }
}
