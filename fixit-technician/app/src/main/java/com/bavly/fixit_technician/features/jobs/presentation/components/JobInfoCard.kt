package com.bavly.fixit_technician.features.jobs.presentation.components

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.utils.formatDateTime
import com.bavly.fixit_technician.features.jobs.domain.model.Job
import com.composables.icons.lucide.CalendarClock
import com.composables.icons.lucide.House
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.MapPin

@Composable
fun JobInfoCard(job: Job) {
    val colorScheme = MaterialTheme.colorScheme

    Card(
        modifier = Modifier.fillMaxWidth(),
        shape = RoundedCornerShape(20.dp),
        colors = CardDefaults.cardColors(
            containerColor = colorScheme.surfaceContainerHighest.copy(alpha = 0.35f),
        ),
    ) {
        Column(modifier = Modifier.padding(16.dp)) {
            InfoRow(
                icon = Lucide.MapPin,
                label = stringResource(R.string.district_label),
                value = job.districtName ?: "-",
            )

            if (job.addressDetails != null) {
                Spacer(Modifier.height(12.dp))
                InfoRow(
                    icon = Lucide.House,
                    label = stringResource(R.string.address_label),
                    value = job.addressDetails!!,
                )
            }

            if (job.preferredTime != null) {
                Spacer(Modifier.height(12.dp))
                InfoRow(
                    icon = Lucide.CalendarClock,
                    label = stringResource(R.string.preferred_time_label),
                    value = formatDateTime(job.preferredTime),
                )
            }
        }
    }
}

@Composable
private fun InfoRow(icon: ImageVector, label: String, value: String) {
    val colorScheme = MaterialTheme.colorScheme

    Row {
        Icon(
            imageVector = icon,
            contentDescription = null,
            modifier = Modifier.size(18.dp),
            tint = colorScheme.onSurfaceVariant,
        )
        Spacer(Modifier.width(10.dp))
        Column {
            Text(
                text = label,
                style = MaterialTheme.typography.labelSmall,
                color = colorScheme.onSurfaceVariant,
            )
            Text(text = value, style = MaterialTheme.typography.bodyMedium)
        }
    }
}
