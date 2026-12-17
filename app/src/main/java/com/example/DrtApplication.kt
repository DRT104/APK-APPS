package com.example

import android.app.Application
import com.example.data.CinemaCatalogRepository
import com.example.data.OfflineDownloadStore
import com.example.data.PreferencesRepository
import com.example.download.LocalHlsServer

class DrtApplication : Application() {

    lateinit var preferencesRepository: PreferencesRepository
        private set
    lateinit var downloadStore: OfflineDownloadStore
        private set
    lateinit var localHlsServer: LocalHlsServer
        private set
    lateinit var catalogRepository: CinemaCatalogRepository
        private set

    override fun onCreate() {
        super.onCreate()
        preferencesRepository = PreferencesRepository(this)
        downloadStore = OfflineDownloadStore(this)
        localHlsServer = LocalHlsServer(downloadStore.downloadsRoot)
        catalogRepository = CinemaCatalogRepository()
    }

    override fun onTerminate() {
        localHlsServer.stop()
        super.onTerminate()
    }
}
