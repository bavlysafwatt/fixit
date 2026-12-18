package com.bavly.fixit_technician.features.splash.presentation

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Icon
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.hilt.lifecycle.viewmodel.compose.hiltViewModel
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.bavly.fixit_technician.R
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.Wrench

@Composable
fun SplashScreen(
    onNavigateToLogin: () -> Unit,
    onNavigateToHome: () -> Unit,
    viewModel: SplashViewModel = hiltViewModel(),
) {
    val uiState by viewModel.uiState.collectAsStateWithLifecycle()

    LaunchedEffect(uiState.destination) {
        when (uiState.destination) {
            SplashDestination.Login -> onNavigateToLogin()
            SplashDestination.Home -> onNavigateToHome()
            null -> Unit
        }
    }

    SplashContent()
}

@Composable
private fun SplashContent() {
    val colorScheme = MaterialTheme.colorScheme
    val markShape = RoundedCornerShape(34.dp)

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(colorScheme.surface)
            .background(
                Brush.verticalGradient(
                    listOf(
                        colorScheme.primaryContainer.copy(alpha = 0.35f),
                        colorScheme.surface,
                    ),
                ),
            ),
    ) {
        Column(
            modifier = Modifier.align(Alignment.Center),
            horizontalAlignment = Alignment.CenterHorizontally,
        ) {
            Box(
                modifier = Modifier
                    .size(112.dp)
                    .background(colorScheme.primaryContainer.copy(alpha = 0.55f), markShape)
                    .border(1.dp, colorScheme.primary.copy(alpha = 0.16f), markShape),
                contentAlignment = Alignment.Center,
            ) {
                Icon(
                    imageVector = Lucide.Wrench,
                    contentDescription = null,
                    modifier = Modifier.size(52.dp),
                    tint = colorScheme.primary,
                )
            }

            Spacer(Modifier.height(28.dp))

            Row {
                Text(
                    text = "FixIt",
                    color = colorScheme.onSurface,
                    style = MaterialTheme.typography.headlineLarge,
                    fontWeight = FontWeight.Bold,
                )
                Text(
                    text = ".",
                    style = MaterialTheme.typography.headlineLarge,
                    fontWeight = FontWeight.Bold,
                    color = colorScheme.primary,
                )
            }

            Spacer(Modifier.height(8.dp))

            Text(
                text = stringResource(R.string.splash_tagline),
                style = MaterialTheme.typography.bodyMedium,
                color = colorScheme.onSurfaceVariant,
            )
        }

        LinearProgressIndicator(
            modifier = Modifier
                .align(Alignment.BottomCenter)
                .padding(horizontal = 48.dp, vertical = 40.dp)
                .fillMaxWidth()
                .height(4.dp)
                .clip(RoundedCornerShape(10.dp)),
        )
    }
}
