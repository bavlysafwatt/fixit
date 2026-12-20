package com.bavly.fixit_technician.features.jobs.presentation.utils

import androidx.annotation.StringRes
import com.bavly.fixit_technician.R

/** Button label for the next status a technician can move a job to. */
@StringRes
fun jobNextActionLabelRes(nextStatus: String): Int = when (nextStatus) {
    "ON_THE_WAY" -> R.string.start_route
    "IN_PROGRESS" -> R.string.start_work
    "COMPLETED" -> R.string.complete_job
    else -> R.string.retry
}
