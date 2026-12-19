package com.bavly.fixit_technician.features.jobs.presentation.utils

import androidx.compose.runtime.Composable
import androidx.compose.ui.res.stringResource
import com.bavly.fixit_technician.R

@Composable
fun jobStatusLabel(status: String): String = when (status) {
    "PENDING" -> stringResource(R.string.status_pending)
    "ACCEPTED" -> stringResource(R.string.status_accepted)
    "ON_THE_WAY" -> stringResource(R.string.status_on_the_way)
    "IN_PROGRESS" -> stringResource(R.string.status_in_progress)
    "COMPLETED" -> stringResource(R.string.status_completed)
    "CANCELLED" -> stringResource(R.string.status_cancelled)
    else -> status
}
