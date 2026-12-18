package com.bavly.fixit_technician.features.catalog.di

import com.bavly.fixit_technician.features.catalog.data.remote.CatalogApi
import com.bavly.fixit_technician.features.catalog.data.repository.CatalogRepositoryImpl
import com.bavly.fixit_technician.features.catalog.domain.repository.CatalogRepository
import dagger.Binds
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import javax.inject.Singleton
import retrofit2.Retrofit

@Module
@InstallIn(SingletonComponent::class)
abstract class CatalogModule {

    @Binds
    @Singleton
    abstract fun bindCatalogRepository(impl: CatalogRepositoryImpl): CatalogRepository

    companion object {
        @Provides
        @Singleton
        fun provideCatalogApi(retrofit: Retrofit): CatalogApi =
            retrofit.create(CatalogApi::class.java)
    }
}
