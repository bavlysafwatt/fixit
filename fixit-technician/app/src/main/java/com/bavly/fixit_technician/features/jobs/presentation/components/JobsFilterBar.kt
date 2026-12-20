package com.bavly.fixit_technician.features.jobs.presentation.components

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.FilterChip
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.features.jobs.presentation.utils.jobStatusLabel

@Composable
fun JobsFilterBar(
    selected: String?,
    onSelected: (String?) -> Unit,
    modifier: Modifier = Modifier,
) {
    val statuses = listOf<String?>(
        null,
        "ACCEPTED",
        "ON_THE_WAY",
        "IN_PROGRESS",
        "COMPLETED",
        "CANCELLED",
    )

    LazyRow(
        modifier = modifier.fillMaxWidth(),
        contentPadding = PaddingValues(horizontal = 24.dp, vertical = 4.dp),
        horizontalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        items(statuses) { status ->
            FilterChip(
                selected = selected == status,
                onClick = { onSelected(status) },
                label = {
                    Text(
                        if (status == null) {
                            stringResource(R.string.all_jobs)
                        } else {
                            jobStatusLabel(status)
                        },
                    )
                },
            )
        }
    }
}
