package com.bavly.fixit_technician.features.auth.presentation.login

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.features.auth.presentation.components.AuthLayout
import com.bavly.fixit_technician.features.auth.presentation.components.BrandHeader

@Composable
fun LoginScreen(onRegisterClick: () -> Unit) {
    val colorScheme = MaterialTheme.colorScheme

    AuthLayout {
        BrandHeader(
            title = stringResource(R.string.welcome_back),
            subtitle = stringResource(R.string.login_subtitle),
        )

        Spacer(Modifier.height(32.dp))

        Text(
            text = stringResource(R.string.phase_placeholder),
            style = MaterialTheme.typography.bodyMedium,
            color = colorScheme.onSurfaceVariant,
        )

        Spacer(Modifier.height(16.dp))

        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.Center,
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(
                text = stringResource(R.string.no_account),
                style = MaterialTheme.typography.bodyMedium,
                color = colorScheme.onSurfaceVariant,
            )
            TextButton(onClick = onRegisterClick) {
                Text(stringResource(R.string.create_account))
            }
        }
    }
}
