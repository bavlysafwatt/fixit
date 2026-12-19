package com.bavly.fixit_technician.core.network

import com.bavly.fixit_technician.core.data.dto.ErrorResponse
import com.bavly.fixit_technician.core.domain.Result
import com.google.gson.Gson
import java.io.IOException
import retrofit2.HttpException

private val gson = Gson()

suspend fun <T> safeApiCall(block: suspend () -> T): Result<T> {
    return try {
        Result.Success(block())
    } catch (exception: AppError) {
        // Already a mapped app error - keep it as is.
        Result.Error(exception)
    } catch (exception: HttpException) {
        val code = exception.errorCode()

        when (exception.code()) {
            401 -> Result.Error(AppError.Unauthorized())
            404 -> Result.Error(AppError.Server(404, "Not found", code))
            409 -> Result.Error(AppError.Server(409, "Conflict", code))
            429 -> Result.Error(AppError.Server(429, "Too many requests", code))
            in 500..599 -> Result.Error(AppError.Server(exception.code(), "Server error", code))
            else -> Result.Error(AppError.Server(exception.code(), exception.message(), code))
        }
    } catch (exception: IOException) {
        Result.Error(AppError.Network())
    } catch (exception: Exception) {
        Result.Error(AppError.Unknown(exception.message ?: "Unexpected error"))
    }
}

/** Reads the backend error code, e.g. JOB_UNAVAILABLE, from the error body. */
private fun HttpException.errorCode(): String? {
    return try {
        val body = response()?.errorBody()?.string() ?: return null
        gson.fromJson(body, ErrorResponse::class.java)?.error?.code
    } catch (_: Exception) {
        null
    }
}
