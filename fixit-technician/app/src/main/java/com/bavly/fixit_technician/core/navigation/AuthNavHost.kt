package com.bavly.fixit_technician.core.navigation

import androidx.compose.runtime.Composable
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import com.bavly.fixit_technician.features.auth.presentation.login.LoginScreen
import com.bavly.fixit_technician.features.auth.presentation.register.RegisterScreen

@Composable
fun AuthNavHost(
    onAuthenticated: () -> Unit,
    navController: NavHostController = rememberNavController(),
) {
    NavHost(navController = navController, startDestination = Route.Login) {
        composable<Route.Login> {
            LoginScreen(
                onRegisterClick = { navController.navigate(Route.Register) },
                onLoggedIn = onAuthenticated,
            )
        }

        composable<Route.Register> {
            RegisterScreen(
                onBack = { navController.popBackStack() },
                onRegistered = onAuthenticated,
            )
        }
    }
}
