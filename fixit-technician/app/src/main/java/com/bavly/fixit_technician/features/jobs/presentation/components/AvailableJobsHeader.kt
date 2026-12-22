package com.bavly.fixit_technician.features.jobs.presentation.components

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.bavly.fixit_technician.R
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.RefreshCw
import com.composables.icons.lucide.UserRound

@Composable
fun AvailableJobsHeader(
    onProfileClick: () -> Unit,
    onRefresh: () -> Unit,
) {
    val colorScheme = MaterialTheme.colorScheme
    val textTheme = MaterialTheme.typography

    Row(verticalAlignment = Alignment.CenterVertically) {
        Column(modifier = Modifier.weight(1f)) {
            Text(
                text = stringResource(R.string.welcome_back),
                style = textTheme.headlineSmall,
                fontWeight = FontWeight.Bold,
            )
            Spacer(Modifier.height(4.dp))
            Text(
                text = stringResource(R.string.available_jobs_subtitle),
                style = textTheme.bodyMedium,
                color = colorScheme.onSurfaceVariant,
            )
        }

        Spacer(Modifier.width(12.dp))

        IconButton(onClick = onRefresh) {
            Icon(
                imageVector = Lucide.RefreshCw,
                contentDescription = stringResource(R.string.refresh),
                tint = colorScheme.onSurfaceVariant,
            )
        }

        Surface(
            onClick = onProfileClick,
            shape = CircleShape,
            color = colorScheme.primaryContainer,
            modifier = Modifier.size(40.dp),
        ) {
            Box(contentAlignment = Alignment.Center) {
                Icon(
                    imageVector = Lucide.UserRound,
                    contentDescription = stringResource(R.string.profile),
                    tint = colorScheme.onPrimaryContainer,
                    modifier = Modifier.size(22.dp),
                )
            }
        }
    }
}
