package com.bavly.fixit_technician.features.auth.presentation.register

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.dp
import androidx.hilt.navigation.compose.hiltViewModel
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.components.AppButton
import com.bavly.fixit_technician.core.components.AppTextField
import com.bavly.fixit_technician.core.network.messageRes
import com.bavly.fixit_technician.features.auth.presentation.components.AuthLayout
import com.bavly.fixit_technician.features.auth.presentation.components.BrandHeader
import com.composables.icons.lucide.Lock
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.Phone
import com.composables.icons.lucide.UserRound

@Composable
fun RegisterScreen(
    onBack: () -> Unit,
    onRegistered: () -> Unit,
    viewModel: RegisterViewModel = hiltViewModel(),
) {
    val uiState by viewModel.uiState.collectAsStateWithLifecycle()
    val colorScheme = MaterialTheme.colorScheme

    LaunchedEffect(uiState.isRegistered) {
        if (uiState.isRegistered) {
            onRegistered()
        }
    }

    AuthLayout(onBack = onBack) {
        BrandHeader(
            title = stringResource(R.string.register_title),
            subtitle = stringResource(R.string.register_subtitle),
        )

        Spacer(Modifier.height(24.dp))

        AppTextField(
            value = uiState.name,
            onValueChange = viewModel::onNameChange,
            label = stringResource(R.string.name_label),
            leadingIcon = Lucide.UserRound,
            isError = uiState.nameError != null,
            supportingText = uiState.nameError?.let { stringResource(it) },
        )

        Spacer(Modifier.height(16.dp))

        AppTextField(
            value = uiState.phone,
            onValueChange = viewModel::onPhoneChange,
            label = stringResource(R.string.phone_label),
            hint = stringResource(R.string.phone_hint),
            leadingIcon = Lucide.Phone,
            keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Phone),
            isError = uiState.phoneError != null,
            supportingText = uiState.phoneError?.let { stringResource(it) },
        )

        Spacer(Modifier.height(16.dp))

        AppTextField(
            value = uiState.password,
            onValueChange = viewModel::onPasswordChange,
            label = stringResource(R.string.password_label),
            leadingIcon = Lucide.Lock,
            isPassword = true,
            isError = uiState.passwordError != null,
            supportingText = uiState.passwordError?.let { stringResource(it) },
        )

        uiState.error?.let { error ->
            Spacer(Modifier.height(8.dp))
            Text(
                text = stringResource(error.messageRes()),
                style = MaterialTheme.typography.bodySmall,
                color = colorScheme.error,
            )
        }

        Spacer(Modifier.height(24.dp))

        AppButton(
            text = stringResource(R.string.register),
            onClick = viewModel::register,
            isLoading = uiState.isLoading,
        )

        Spacer(Modifier.height(16.dp))

        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.Center,
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(
                text = stringResource(R.string.have_account),
                style = MaterialTheme.typography.bodyMedium,
                color = colorScheme.onSurfaceVariant,
            )
            TextButton(onClick = onBack) {
                Text(stringResource(R.string.login))
            }
        }
    }
}
