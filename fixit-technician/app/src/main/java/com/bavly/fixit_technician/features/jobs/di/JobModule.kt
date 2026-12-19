package com.bavly.fixit_technician.features.jobs.di

import com.bavly.fixit_technician.features.jobs.data.remote.JobApi
import com.bavly.fixit_technician.features.jobs.data.repository.JobRepositoryImpl
import com.bavly.fixit_technician.features.jobs.domain.repository.JobRepository
import dagger.Binds
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import javax.inject.Singleton
import retrofit2.Retrofit

@Module
@InstallIn(SingletonComponent::class)
abstract class JobModule {

    @Binds
    @Singleton
    abstract fun bindJobRepository(impl: JobRepositoryImpl): JobRepository

    companion object {
        @Provides
        @Singleton
        fun provideJobApi(retrofit: Retrofit): JobApi = retrofit.create(JobApi::class.java)
    }
}
