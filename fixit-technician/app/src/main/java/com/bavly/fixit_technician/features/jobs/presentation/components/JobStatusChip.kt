package com.bavly.fixit_technician.features.jobs.presentation.components

import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.bavly.fixit_technician.features.jobs.presentation.utils.jobStatusLabel

@Composable
fun JobStatusChip(status: String) {
    val colorScheme = MaterialTheme.colorScheme

    val (background, foreground) = when (status) {
        "PENDING" -> colorScheme.tertiaryContainer to colorScheme.onTertiaryContainer
        "ACCEPTED", "ON_THE_WAY", "IN_PROGRESS" ->
            colorScheme.primaryContainer to colorScheme.onPrimaryContainer
        "COMPLETED" -> colorScheme.secondaryContainer to colorScheme.onSecondaryContainer
        "CANCELLED" -> colorScheme.errorContainer to colorScheme.onErrorContainer
        else -> colorScheme.surfaceContainerHighest to colorScheme.onSurfaceVariant
    }

    Surface(
        color = background,
        shape = RoundedCornerShape(50),
    ) {
        Text(
            text = jobStatusLabel(status),
            modifier = Modifier.padding(horizontal = 10.dp, vertical = 4.dp),
            style = MaterialTheme.typography.labelSmall,
            fontWeight = FontWeight.SemiBold,
            color = foreground,
        )
    }
}
