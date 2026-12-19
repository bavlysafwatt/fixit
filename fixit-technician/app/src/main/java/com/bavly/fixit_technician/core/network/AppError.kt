package com.bavly.fixit_technician.core.network

sealed class AppError(message: String) : Exception(message) {
    class Network(message: String = "No internet connection") : AppError(message)

    class Server(
        val statusCode: Int,
        message: String,
        val code: String? = null,
    ) : AppError(message)

    class Unauthorized(message: String = "Session expired, please sign in again") :
        AppError(message)

    class Unknown(message: String = "Something went wrong") : AppError(message)
}
