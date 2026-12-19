package com.bavly.fixit_technician.core.utils

import java.time.OffsetDateTime
import java.time.format.DateTimeFormatter

private val dateFormatter = DateTimeFormatter.ofPattern("dd MMM yyyy")
private val dateTimeFormatter = DateTimeFormatter.ofPattern("dd MMM yyyy, HH:mm")

fun formatDate(date: OffsetDateTime?): String =
    date?.let { dateFormatter.format(it) } ?: ""

fun formatDateTime(date: OffsetDateTime?): String =
    date?.let { dateTimeFormatter.format(it) } ?: ""
