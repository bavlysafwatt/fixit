package com.bavly.fixit_technician.features.jobs.presentation.components

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.IntrinsicSize
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.bavly.fixit_technician.core.utils.formatDateTime
import com.bavly.fixit_technician.features.jobs.domain.model.JobStatusEntry
import com.bavly.fixit_technician.features.jobs.presentation.utils.jobStatusLabel

@Composable
fun JobTimeline(entries: List<JobStatusEntry>) {
    val colorScheme = MaterialTheme.colorScheme
    val sorted = entries.sortedBy { it.changedAt }

    Column {
        sorted.forEachIndexed { index, entry ->
            Row(modifier = Modifier.height(IntrinsicSize.Min)) {
                Column(horizontalAlignment = Alignment.CenterHorizontally) {
                    Box(
                        modifier = Modifier
                            .padding(top = 3.dp)
                            .size(12.dp)
                            .background(
                                color = if (index == sorted.lastIndex) {
                                    colorScheme.primary
                                } else {
                                    colorScheme.outlineVariant
                                },
                                shape = CircleShape,
                            ),
                    )

                    if (index < sorted.lastIndex) {
                        Box(
                            modifier = Modifier
                                .width(2.dp)
                                .fillMaxHeight()
                                .padding(vertical = 2.dp)
                                .background(colorScheme.outlineVariant.copy(alpha = 0.6f)),
                        )
                    }
                }

                Spacer(Modifier.width(12.dp))

                Column(modifier = Modifier.padding(bottom = 16.dp)) {
                    Text(
                        text = jobStatusLabel(entry.status),
                        style = MaterialTheme.typography.bodyMedium,
                        fontWeight = FontWeight.SemiBold,
                    )
                    if (entry.changedAt != null) {
                        Text(
                            text = formatDateTime(entry.changedAt),
                            style = MaterialTheme.typography.labelSmall,
                            color = colorScheme.onSurfaceVariant,
                        )
                    }
                }
            }
        }
    }
}
