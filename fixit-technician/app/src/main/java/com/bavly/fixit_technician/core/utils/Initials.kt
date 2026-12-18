package com.bavly.fixit_technician.core.utils

/** Returns up to two uppercase initials from a name (e.g. "Bavly Safwat" -> "BS"). */
fun initialsOf(name: String): String {
    return name.trim()
        .split(Regex("\\s+"))
        .take(2)
        .map { if (it.isEmpty()) "" else it.first().toString() }
        .joinToString("")
        .uppercase()
}
