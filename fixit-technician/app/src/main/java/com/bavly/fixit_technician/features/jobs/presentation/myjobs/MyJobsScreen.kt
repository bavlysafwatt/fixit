package com.bavly.fixit_technician.features.jobs.presentation.myjobs

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.components.EmptyState
import com.composables.icons.lucide.House
import com.composables.icons.lucide.Lucide

@Composable
fun MyJobsScreen() {
    Box(modifier = Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
        EmptyState(
            icon = Lucide.House,
            title = stringResource(R.string.my_jobs),
            message = stringResource(R.string.no_jobs_hint),
        )
    }
}
