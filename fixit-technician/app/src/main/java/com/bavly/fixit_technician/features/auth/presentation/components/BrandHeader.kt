package com.bavly.fixit_technician.features.auth.presentation.components

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.composables.icons.lucide.Lucide
import com.composables.icons.lucide.Wrench

@Composable
fun BrandHeader(title: String, subtitle: String) {
    val colorScheme = MaterialTheme.colorScheme
    val shape = RoundedCornerShape(17.dp)

    Column {
        Box(
            modifier = Modifier
                .size(56.dp)
                .background(colorScheme.primaryContainer.copy(alpha = 0.55f), shape)
                .border(1.dp, colorScheme.primary.copy(alpha = 0.16f), shape),
            contentAlignment = Alignment.Center,
        ) {
            Icon(
                imageVector = Lucide.Wrench,
                contentDescription = null,
                tint = colorScheme.primary,
                modifier = Modifier.size(26.dp),
            )
        }

        Spacer(Modifier.height(24.dp))

        Text(
            text = title,
            style = MaterialTheme.typography.headlineMedium,
            fontWeight = FontWeight.Bold,
            color = colorScheme.onSurface,
        )

        Spacer(Modifier.height(6.dp))

        Text(
            text = subtitle,
            style = MaterialTheme.typography.bodyMedium,
            color = colorScheme.onSurfaceVariant,
        )
    }
}
