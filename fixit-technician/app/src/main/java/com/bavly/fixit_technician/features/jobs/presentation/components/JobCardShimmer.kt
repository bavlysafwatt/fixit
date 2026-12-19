package com.bavly.fixit_technician.features.jobs.presentation.components

import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.unit.dp

/** Skeleton of a job card, used while the jobs list is loading. */
@Composable
fun JobCardShimmer(modifier: Modifier = Modifier) {
    val colorScheme = MaterialTheme.colorScheme

    val transition = rememberInfiniteTransition(label = "shimmer")
    val offset by transition.animateFloat(
        initialValue = 0f,
        targetValue = 1000f,
        animationSpec = infiniteRepeatable(
            animation = tween(durationMillis = 1200, easing = LinearEasing),
            repeatMode = RepeatMode.Restart,
        ),
        label = "shimmerOffset",
    )

    val brush = Brush.linearGradient(
        colors = listOf(
            colorScheme.surfaceContainerHighest,
            colorScheme.surfaceContainerLow,
            colorScheme.surfaceContainerHighest,
        ),
        start = Offset(offset - 300f, offset - 300f),
        end = Offset(offset, offset),
    )

    Column(
        modifier = modifier
            .fillMaxWidth()
            .background(colorScheme.surfaceContainerHighest, RoundedCornerShape(20.dp))
            .padding(16.dp),
    ) {
        Row {
            ShimmerBlock(brush, width = 44.dp, height = 44.dp, radius = 14.dp)
            Spacer(Modifier.width(12.dp))
            Column(modifier = Modifier.weight(1f)) {
                ShimmerBlock(brush, width = 140.dp, height = 14.dp, radius = 6.dp)
                Spacer(Modifier.height(6.dp))
                ShimmerBlock(brush, width = 90.dp, height = 10.dp, radius = 6.dp)
            }
            ShimmerBlock(brush, width = 64.dp, height = 22.dp, radius = 20.dp)
        }

        Spacer(Modifier.height(14.dp))
        ShimmerBlock(brush, width = Double.MAX_VALUE.dp, height = 12.dp, radius = 6.dp)
        Spacer(Modifier.height(6.dp))
        ShimmerBlock(brush, width = 200.dp, height = 12.dp, radius = 6.dp)
        Spacer(Modifier.height(12.dp))

        Row {
            ShimmerBlock(brush, width = 80.dp, height = 10.dp, radius = 6.dp)
            Spacer(Modifier.weight(1f))
            ShimmerBlock(brush, width = 24.dp, height = 10.dp, radius = 6.dp)
        }
    }
}

@Composable
private fun ShimmerBlock(
    brush: Brush,
    width: androidx.compose.ui.unit.Dp,
    height: androidx.compose.ui.unit.Dp,
    radius: androidx.compose.ui.unit.Dp,
) {
    Box(
        modifier = Modifier
            .size(width = width, height = height)
            .background(brush, RoundedCornerShape(radius)),
    )
}
