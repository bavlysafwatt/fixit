package com.bavly.fixit_technician.features.profile.presentation

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import androidx.hilt.lifecycle.viewmodel.compose.hiltViewModel
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.components.ErrorState
import com.bavly.fixit_technician.core.localization.LanguageViewModel
import com.bavly.fixit_technician.core.network.AppError
import com.bavly.fixit_technician.core.network.messageRes
import com.bavly.fixit_technician.features.profile.presentation.components.EditNameDialog
import com.bavly.fixit_technician.features.profile.presentation.components.ProfileCard
import com.bavly.fixit_technician.features.profile.presentation.components.ProfileHeaderCard
import com.bavly.fixit_technician.features.profile.presentation.components.SettingsRow
import com.composables.icons.lucide.ChevronLeft
import com.composables.icons.lucide.ChevronRight
import com.composables.icons.lucide.CircleCheck
import com.composables.icons.lucide.Languages
import com.composables.icons.lucide.LogOut
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.Wrench

@Composable
fun ProfileScreen(
    onLoggedOut: () -> Unit,
    onSetupClick: () -> Unit,
    viewModel: ProfileViewModel = hiltViewModel(),
    languageViewModel: LanguageViewModel = hiltViewModel(),
) {
    val uiState by viewModel.uiState.collectAsStateWithLifecycle()
    val languageCode by languageViewModel.languageCode.collectAsStateWithLifecycle()
    val snackbarHostState = remember { SnackbarHostState() }
    val context = LocalContext.current
    val isRtl = LocalLayoutDirection.current == LayoutDirection.Rtl
    var showEditName by rememberSaveable { mutableStateOf(false) }

    LaunchedEffect(Unit) {
        viewModel.messages.collect { messageRes ->
            snackbarHostState.showSnackbar(context.getString(messageRes))
        }
    }

    LaunchedEffect(Unit) {
        viewModel.loggedOut.collect { onLoggedOut() }
    }

    Scaffold(
        contentWindowInsets = WindowInsets(0),
        snackbarHost = { SnackbarHost(snackbarHostState) },
    ) { padding ->
        when {
            uiState.isLoading -> Box(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(padding),
                contentAlignment = Alignment.Center,
            ) {
                CircularProgressIndicator()
            }

            uiState.profile == null -> ErrorState(
                message = stringResource((uiState.error ?: AppError.Unknown()).messageRes()),
                onRetry = viewModel::loadProfile,
                modifier = Modifier.padding(padding),
            )

            else -> {
                val profile = uiState.profile!!

                Column(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(padding)
                        .verticalScroll(rememberScrollState())
                        .padding(24.dp),
                ) {
                    Text(
                        text = stringResource(R.string.profile),
                        style = MaterialTheme.typography.headlineSmall,
                        fontWeight = FontWeight.Bold,
                    )

                    Spacer(Modifier.height(24.dp))

                    ProfileHeaderCard(
                        profile = profile,
                        onEditName = { showEditName = true },
                    )

                    Spacer(Modifier.height(20.dp))

                    ProfileCard {
                        SettingsRow(
                            icon = Lucide.Languages,
                            title = stringResource(R.string.language),
                            trailing = { Text(stringResource(R.string.switch_language)) },
                            onClick = { languageViewModel.toggle(languageCode) },
                        )
                        HorizontalDivider(modifier = Modifier.padding(start = 52.dp))
                        SettingsRow(
                            icon = Lucide.Wrench,
                            title = stringResource(R.string.technician_setup),
                            trailing = {
                                Icon(
                                    imageVector = if (isRtl) Lucide.ChevronLeft else Lucide.ChevronRight,
                                    contentDescription = null,
                                )
                            },
                            onClick = onSetupClick,
                        )
                        HorizontalDivider(modifier = Modifier.padding(start = 52.dp))
                        SettingsRow(
                            icon = Lucide.CircleCheck,
                            title = stringResource(R.string.availability),
                            trailing = {
                                Switch(
                                    checked = profile.technicianProfile?.isAvailable == true,
                                    onCheckedChange = viewModel::toggleAvailability,
                                    enabled = profile.technicianProfile?.isComplete == true &&
                                        !uiState.isUpdatingAvailability,
                                )
                            },
                        )
                    }

                    Spacer(Modifier.height(20.dp))

                    ProfileCard {
                        SettingsRow(
                            icon = Lucide.LogOut,
                            title = stringResource(R.string.logout),
                            isDestructive = true,
                            onClick = viewModel::logout,
                        )
                    }
                }
            }
        }
    }

    if (showEditName && uiState.profile != null) {
        EditNameDialog(
            currentName = uiState.profile!!.name,
            onDismiss = { showEditName = false },
            onSave = { name ->
                showEditName = false
                viewModel.updateName(name)
            },
        )
    }
}
