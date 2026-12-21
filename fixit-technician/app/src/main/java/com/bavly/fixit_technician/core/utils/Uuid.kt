package com.bavly.fixit_technician.core.utils

import java.util.UUID

/** Idempotency key for job and message creation. */
fun generateUuid(): String = UUID.randomUUID().toString()
