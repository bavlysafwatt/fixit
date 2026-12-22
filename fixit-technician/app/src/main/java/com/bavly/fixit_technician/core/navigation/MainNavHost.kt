package com.bavly.fixit_technician.core.navigation

import androidx.annotation.StringRes
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.material3.Icon
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavDestination.Companion.hasRoute
import androidx.navigation.NavDestination.Companion.hierarchy
import androidx.navigation.NavGraph.Companion.findStartDestination
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.features.jobs.presentation.available.AvailableJobsScreen
import com.bavly.fixit_technician.features.jobs.presentation.detail.JobDetailScreen
import com.bavly.fixit_technician.features.jobs.presentation.myjobs.MyJobsScreen
import com.bavly.fixit_technician.features.chat.presentation.chat.ChatScreen
import com.bavly.fixit_technician.core.push.PushViewModel
import androidx.hilt.lifecycle.viewmodel.compose.hiltViewModel
import com.bavly.fixit_technician.features.profile.presentation.ProfileScreen
import com.bavly.fixit_technician.features.profile.presentation.ProfileViewModel
import com.bavly.fixit_technician.features.technician.presentation.setup.TechnicianSetupScreen
import com.composables.icons.lucide.House
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.UserRound
import com.composables.icons.lucide.Wrench

@Composable
fun MainNavHost(
    onLoggedOut: () -> Unit,
    navController: NavHostController = rememberNavController(),
) {
    val backStackEntry by navController.currentBackStackEntryAsState()
    val currentDestination = backStackEntry?.destination
    val pushViewModel: PushViewModel = hiltViewModel()

    LaunchedEffect(Unit) {
        pushViewModel.openedEvents.collect { event ->
            navController.navigate(Route.JobDetail(event.jobId))
        }
    }

    val hideBottomBar = currentDestination?.hasRoute<Route.TechnicianSetup>() == true ||
        currentDestination?.hasRoute<Route.JobDetail>() == true ||
        currentDestination?.hasRoute<Route.Chat>() == true

    Scaffold(
        bottomBar = {
            if (!hideBottomBar) {
                NavigationBar(modifier = Modifier.height(85.dp)) {
                    MainTab.entries.forEach { tab ->
                        val selected = currentDestination?.hierarchy?.any {
                            it.hasRoute(tab.route::class)
                        } == true

                        NavigationBarItem(
                            selected = selected,
                            onClick = {
                                navController.navigate(tab.route) {
                                    popUpTo(navController.graph.findStartDestination().id) {
                                        saveState = true
                                    }
                                    launchSingleTop = true
                                    restoreState = true
                                }
                            },
                            icon = { Icon(tab.icon, contentDescription = null, modifier = Modifier.size(20.dp)) },
                            label = { Text(stringResource(tab.labelRes), fontSize = 12.sp) },
                        )
                    }
                }
            }
        },
    ) { innerPadding ->
        NavHost(
            navController = navController,
            startDestination = Route.AvailableJobs,
            modifier = Modifier.padding(innerPadding),
        ) {
            composable<Route.AvailableJobs> {
                AvailableJobsScreen(
                    onJobClick = { jobId -> navController.navigate(Route.JobDetail(jobId)) },
                    onProfileClick = {
                        navController.navigate(Route.Profile) {
                            popUpTo(navController.graph.findStartDestination().id) { saveState = true }
                            launchSingleTop = true
                            restoreState = true
                        }
                    },
                )
            }
            composable<Route.MyJobs> {
                MyJobsScreen(
                    onJobClick = { jobId -> navController.navigate(Route.JobDetail(jobId)) },
                )
            }
            composable<Route.Profile> {
                ProfileScreen(
                    onLoggedOut = onLoggedOut,
                    onSetupClick = { navController.navigate(Route.TechnicianSetup) },
                )
            }
            composable<Route.TechnicianSetup> {
                TechnicianSetupScreen(
                    onBack = { navController.popBackStack() },
                    onSaved = {
                        navController.previousBackStackEntry?.savedStateHandle
                            ?.set(ProfileViewModel.SETUP_SAVED_KEY, true)
                        navController.popBackStack()
                    },
                )
            }
            composable<Route.JobDetail> {
                JobDetailScreen(
                    onBack = { navController.popBackStack() },
                    onChat = { jobId -> navController.navigate(Route.Chat(jobId)) },
                )
            }
            composable<Route.Chat> {
                ChatScreen(onBack = { navController.popBackStack() })
            }
        }
    }
}

enum class MainTab(
    val route: Route,
    @StringRes val labelRes: Int,
    val icon: ImageVector,
) {
    Available(Route.AvailableJobs, R.string.available_jobs, Lucide.Wrench),
    MyJobs(Route.MyJobs, R.string.my_jobs, Lucide.House),
    Profile(Route.Profile, R.string.profile, Lucide.UserRound),
}
