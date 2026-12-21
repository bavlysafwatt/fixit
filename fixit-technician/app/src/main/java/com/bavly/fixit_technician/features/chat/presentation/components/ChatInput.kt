package com.bavly.fixit_technician.features.chat.presentation.components

import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.OutlinedTextFieldDefaults
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import com.bavly.fixit_technician.R
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.Send

@Composable
fun ChatInput(
    onSend: (String) -> Unit,
    enabled: Boolean,
    isSending: Boolean,
) {
    var text by rememberSaveable { mutableStateOf("") }
    val colorScheme = MaterialTheme.colorScheme
    val radius = RoundedCornerShape(24.dp)

    fun submit() {
        val trimmed = text.trim()
        if (trimmed.isEmpty() || !enabled || isSending) return
        onSend(trimmed)
        text = ""
    }

    Row(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp, vertical = 10.dp),
        verticalAlignment = Alignment.Bottom,
    ) {
        OutlinedTextField(
            value = text,
            onValueChange = { text = it },
            modifier = Modifier.weight(1f),
            enabled = enabled,
            placeholder = { Text(stringResource(R.string.message_hint)) },
            maxLines = 4,
            shape = radius,
            colors = OutlinedTextFieldDefaults.colors(
                focusedContainerColor = colorScheme.surfaceContainerHighest.copy(alpha = 0.45f),
                unfocusedContainerColor = colorScheme.surfaceContainerHighest.copy(alpha = 0.45f),
                focusedBorderColor = colorScheme.primary,
                unfocusedBorderColor = colorScheme.outlineVariant.copy(alpha = 0.35f),
            ),
        )

        Spacer(Modifier.width(8.dp))

        IconButton(
            onClick = { submit() },
            enabled = enabled && !isSending,
        ) {
            Icon(
                imageVector = Lucide.Send,
                contentDescription = stringResource(R.string.send),
                tint = colorScheme.primary,
            )
        }
    }
}
