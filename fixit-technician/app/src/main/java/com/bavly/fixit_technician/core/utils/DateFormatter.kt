package com.bavly.fixit_technician.core.utils

import java.time.OffsetDateTime
import java.time.ZoneId
import java.time.format.DateTimeFormatter
import java.time.format.FormatStyle
import java.util.Locale

// Formats use the locale set by the language switch and the device time zone,
// so dates read correctly in both English and Arabic.

fun formatDate(date: OffsetDateTime?): String {
    if (date == null) return ""

    return DateTimeFormatter.ofLocalizedDate(FormatStyle.MEDIUM)
        .withLocale(Locale.getDefault())
        .format(date.atZoneSameInstant(ZoneId.systemDefault()))
}

fun formatDateTime(date: OffsetDateTime?): String {
    if (date == null) return ""

    return DateTimeFormatter.ofLocalizedDateTime(FormatStyle.MEDIUM, FormatStyle.SHORT)
        .withLocale(Locale.getDefault())
        .format(date.atZoneSameInstant(ZoneId.systemDefault()))
}
