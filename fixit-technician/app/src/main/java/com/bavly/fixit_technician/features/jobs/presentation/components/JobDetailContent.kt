package com.bavly.fixit_technician.features.jobs.presentation.components

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.bavly.fixit_technician.R
import com.bavly.fixit_technician.core.components.AppButton
import com.bavly.fixit_technician.core.utils.formatDate
import com.bavly.fixit_technician.features.jobs.domain.model.Job
import com.bavly.fixit_technician.features.jobs.presentation.utils.jobNextActionLabelRes
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.MessageCircle

@Composable
fun JobDetailContent(
    job: Job,
    isAccepting: Boolean,
    isUpdatingStatus: Boolean,
    onAccept: () -> Unit,
    onUpdateStatus: () -> Unit,
    onChat: () -> Unit,
    modifier: Modifier = Modifier,
) {
    val colorScheme = MaterialTheme.colorScheme
    val textTheme = MaterialTheme.typography

    Column(
        modifier = modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(24.dp),
    ) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            JobStatusChip(status = job.status)
            Spacer(Modifier.weight(1f))
            Text(
                text = formatDate(job.createdAt),
                style = textTheme.labelMedium,
                color = colorScheme.onSurfaceVariant,
            )
        }

        Spacer(Modifier.height(16.dp))

        Text(
            text = job.categoryName ?: "",
            style = textTheme.headlineSmall,
            fontWeight = FontWeight.Bold,
        )

        Spacer(Modifier.height(6.dp))

        Text(
            text = job.description,
            style = textTheme.bodyLarge,
            color = colorScheme.onSurfaceVariant,
        )

        if (job.photos.isNotEmpty()) {
            Spacer(Modifier.height(20.dp))
            JobPhotoStrip(job.photos)
        }

        Spacer(Modifier.height(20.dp))
        JobInfoCard(job)

        if (job.customerName != null && job.customerPhone != null) {
            Spacer(Modifier.height(20.dp))
            CustomerCard(name = job.customerName!!, phone = job.customerPhone!!)
        }

        if (job.hasChat) {
            Spacer(Modifier.height(20.dp))
            OutlinedButton(
                onClick = onChat,
                modifier = Modifier.fillMaxWidth(),
            ) {
                Icon(Lucide.MessageCircle, contentDescription = null, modifier = Modifier.size(18.dp))
                Spacer(Modifier.width(8.dp))
                Text(stringResource(R.string.chat))
            }
        }

        if (job.statusHistory.isNotEmpty()) {
            Spacer(Modifier.height(20.dp))
            Text(
                text = stringResource(R.string.timeline_label),
                style = textTheme.titleSmall,
                fontWeight = FontWeight.Bold,
                color = colorScheme.onSurfaceVariant,
            )
            Spacer(Modifier.height(12.dp))
            JobTimeline(job.statusHistory)
        }

        if (job.isPending) {
            Spacer(Modifier.height(24.dp))
            AppButton(
                text = stringResource(R.string.accept_job),
                onClick = onAccept,
                isLoading = isAccepting,
            )
        } else {
            val nextStatus = job.nextStatusAction

            if (nextStatus != null) {
                Spacer(Modifier.height(24.dp))
                AppButton(
                    text = stringResource(jobNextActionLabelRes(nextStatus)),
                    onClick = onUpdateStatus,
                    isLoading = isUpdatingStatus,
                )
            }
        }
    }
}
