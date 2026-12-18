package com.bavly.fixit_technician.features.technician.di

import com.bavly.fixit_technician.features.technician.data.remote.TechnicianApi
import com.bavly.fixit_technician.features.technician.data.repository.TechnicianRepositoryImpl
import com.bavly.fixit_technician.features.technician.domain.repository.TechnicianRepository
import dagger.Binds
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import javax.inject.Singleton
import retrofit2.Retrofit

@Module
@InstallIn(SingletonComponent::class)
abstract class TechnicianModule {

    @Binds
    @Singleton
    abstract fun bindTechnicianRepository(impl: TechnicianRepositoryImpl): TechnicianRepository

    companion object {
        @Provides
        @Singleton
        fun provideTechnicianApi(retrofit: Retrofit): TechnicianApi =
            retrofit.create(TechnicianApi::class.java)
    }
}
