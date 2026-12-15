package com.bavly.fixit_technician.core.navigation

import androidx.compose.runtime.Composable
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.bavly.fixit_technician.features.splash.presentation.SplashScreen

@Composable
fun RootNavHost(navController: NavHostController = rememberNavController()) {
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
            AuthNavHost()
        }

        composable<Route.MainGraph> {
            MainNavHost()
        }
    }
}
