package com.bavly.fixit_technician.core.network

import com.bavly.fixit_technician.core.domain.Result
import java.io.IOException
import retrofit2.HttpException

suspend fun <T> safeApiCall(block: suspend () -> T): Result<T> {
    return try {
        Result.Success(block())
    } catch (exception: AppError) {
        // Already a mapped app error - keep it as is.
        Result.Error(exception)
    } catch (exception: HttpException) {
        when (exception.code()) {
            401 -> Result.Error(AppError.Unauthorized())
            404 -> Result.Error(AppError.Server(404, "Not found"))
            409 -> Result.Error(AppError.Server(409, "Conflict"))
            429 -> Result.Error(AppError.Server(429, "Too many requests"))
            in 500..599 -> Result.Error(AppError.Server(exception.code(), "Server error"))
            else -> Result.Error(AppError.Server(exception.code(), exception.message()))
        }
    } catch (exception: IOException) {
        Result.Error(AppError.Network())
    } catch (exception: Exception) {
        Result.Error(AppError.Unknown(exception.message ?: "Unexpected error"))
    }
}
