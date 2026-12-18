package com.bavly.fixit_technician.features.profile.presentation

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import androidx.hilt.lifecycle.viewmodel.compose.hiltViewModel
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.localization.LanguageViewModel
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
    viewModel: LanguageViewModel = hiltViewModel(),
    profileViewModel: ProfileViewModel = hiltViewModel(),
) {
    val languageCode by viewModel.languageCode.collectAsStateWithLifecycle()
    val isRtl = LocalLayoutDirection.current == LayoutDirection.Rtl

    LaunchedEffect(Unit) {
        profileViewModel.loggedOut.collect { onLoggedOut() }
    }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .navigationBarsPadding()
            .padding(24.dp),
    ) {
        Text(
            text = stringResource(R.string.profile),
            style = MaterialTheme.typography.headlineSmall,
            fontWeight = FontWeight.Bold,
        )

        Spacer(Modifier.height(24.dp))

        ProfileCard {
            SettingsRow(
                icon = Lucide.Languages,
                title = stringResource(R.string.language),
                trailing = { Text(stringResource(R.string.switch_language)) },
                onClick = { viewModel.toggle(languageCode) },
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
            )
            HorizontalDivider(modifier = Modifier.padding(start = 52.dp))
            SettingsRow(
                icon = Lucide.CircleCheck,
                title = stringResource(R.string.availability),
                trailing = {
                    Switch(checked = false, onCheckedChange = null, enabled = false)
                },
            )
        }

        Spacer(Modifier.height(20.dp))

        ProfileCard {
            SettingsRow(
                icon = Lucide.LogOut,
                title = stringResource(R.string.logout),
                isDestructive = true,
                onClick = profileViewModel::logout,
            )
        }
    }
}

@Composable
private fun ProfileCard(content: @Composable ColumnScope.() -> Unit) {
    Card(
        modifier = Modifier.fillMaxWidth(),
        shape = RoundedCornerShape(20.dp),
        colors = CardDefaults.cardColors(
            containerColor = MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.35f),
        ),
    ) {
        Column(content = content)
    }
}
