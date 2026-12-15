package com.bavly.fixit_technician.features.jobs.presentation.available

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.components.EmptyState
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.Wrench

@Composable
fun AvailableJobsScreen() {
    Box(modifier = Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
        EmptyState(
            icon = Lucide.Wrench,
            title = stringResource(R.string.available_jobs),
            message = stringResource(R.string.no_jobs_hint),
        )
    }
}
