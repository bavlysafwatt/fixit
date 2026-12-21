package com.bavly.fixit_technician.features.chat.presentation.components

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.bavly.fixit_technician.core.utils.formatDateTime
import com.bavly.fixit_technician.features.chat.domain.model.JobMessage

@Composable
fun MessageBubble(
    message: JobMessage,
    isMine: Boolean,
    modifier: Modifier = Modifier,
) {
    val colorScheme = MaterialTheme.colorScheme

    Row(
        modifier = modifier
            .fillMaxWidth()
            .padding(vertical = 4.dp),
        horizontalArrangement = if (isMine) {
            androidx.compose.foundation.layout.Arrangement.End
        } else {
            androidx.compose.foundation.layout.Arrangement.Start
        },
    ) {
        Surface(
            color = if (isMine) colorScheme.primary else colorScheme.surfaceContainerHighest,
            shape = RoundedCornerShape(
                topStart = 18.dp,
                topEnd = 18.dp,
                bottomStart = if (isMine) 18.dp else 4.dp,
                bottomEnd = if (isMine) 4.dp else 18.dp,
            ),
            modifier = Modifier.widthIn(max = 280.dp),
        ) {
            Column(
                modifier = Modifier.padding(horizontal = 14.dp, vertical = 10.dp),
                horizontalAlignment = if (isMine) Alignment.End else Alignment.Start,
            ) {
                Text(
                    text = message.text,
                    style = MaterialTheme.typography.bodyMedium,
                    color = if (isMine) colorScheme.onPrimary else colorScheme.onSurface,
                )
                if (message.createdAt != null) {
                    Text(
                        text = formatDateTime(message.createdAt),
                        style = MaterialTheme.typography.labelSmall,
                        color = (if (isMine) colorScheme.onPrimary else colorScheme.onSurfaceVariant)
                            .copy(alpha = 0.7f),
                    )
                }
            }
        }
    }
}
