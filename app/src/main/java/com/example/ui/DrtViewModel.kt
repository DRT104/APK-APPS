package com.example.ui

import android.app.Application
import android.content.Context
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.webkit.CookieManager
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.example.DrtApplication
import com.example.download.HlsDownloadService
import com.example.download.HlsManifestParser
import com.example.model.CatalogCategory
import com.example.model.CinemaDetail
import com.example.model.CinemaSection
import com.example.model.CinemaTitle
import com.example.model.DownloadItem
import com.example.model.DownloadStatus
import com.example.model.HlsAudioChoice
import com.example.model.HlsManifestParseResult
import com.example.model.HlsQualityChoice
import com.example.model.MediaKind
import com.example.model.UserPreferences
import kotlinx.coroutines.Job
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharingStarted
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.stateIn
import kotlinx.coroutines.launch
import java.util.UUID

sealed interface HomeUiState {
    data object Loading : HomeUiState
    data class Success(
        val featured: CinemaTitle?,
        val sections: List<CinemaSection>,
        val isRefreshing: Boolean = false
    ) : HomeUiState
    data class Error(val message: String) : HomeUiState
}

sealed interface SearchUiState {
    data object Loading : SearchUiState
    data class Success(val items: List<CinemaTitle>) : SearchUiState
    data class Error(val message: String) : SearchUiState
}

sealed interface DetailUiState {
    data object Loading : DetailUiState
    data class Success(val detail: CinemaDetail) : DetailUiState
    data class Error(val message: String) : DetailUiState
}

sealed interface DownloadInspectionState {
    data object Hidden : DownloadInspectionState
    data class Loading(val url: String, val suggestedTitle: String) : DownloadInspectionState
    data class Ready(
        val url: String,
        val suggestedTitle: String,
        val suggestedSeries: String,
        val suggestedEpisode: String,
        val headers: Map<String, String>,
        val parseResult: HlsManifestParseResult
    ) : DownloadInspectionState
    data class Error(val url: String, val message: String) : DownloadInspectionState
}

class DrtViewModel(application: Application) : AndroidViewModel(application) {

    private val app = application as DrtApplication
    private val prefsRepo = app.preferencesRepository
    private val catalogRepo = app.catalogRepository
    val downloadStore = app.downloadStore
    val localHlsServer = app.localHlsServer

    val preferences: StateFlow<UserPreferences> = prefsRepo.preferences.stateIn(
        scope = viewModelScope,
        started = SharingStarted.WhileSubscribed(5_000),
        initialValue = UserPreferences()
    )

    val downloads: StateFlow<List<DownloadItem>> = downloadStore.items

    private val _isOnline = MutableStateFlow(checkConnectivity())
    val isOnline: StateFlow<Boolean> = _isOnline.asStateFlow()

    private val _homeState = MutableStateFlow<HomeUiState>(HomeUiState.Loading)
    val homeState: StateFlow<HomeUiState> = _homeState.asStateFlow()

    private val _searchQuery = MutableStateFlow("")
    val searchQuery: StateFlow<String> = _searchQuery.asStateFlow()

    private val _selectedCategory = MutableStateFlow(CatalogCategory.ALL)
    val selectedCategory: StateFlow<CatalogCategory> = _selectedCategory.asStateFlow()

    private val _searchState = MutableStateFlow<SearchUiState>(SearchUiState.Loading)
    val searchState: StateFlow<SearchUiState> = _searchState.asStateFlow()

    private val _detailState = MutableStateFlow<DetailUiState>(DetailUiState.Loading)
    val detailState: StateFlow<DetailUiState> = _detailState.asStateFlow()

    private val _inspectionState = MutableStateFlow<DownloadInspectionState>(DownloadInspectionState.Hidden)
    val inspectionState: StateFlow<DownloadInspectionState> = _inspectionState.asStateFlow()

    private val _statusBanner = MutableStateFlow<String?>(null)
    val statusBanner: StateFlow<String?> = _statusBanner.asStateFlow()

    private var searchJob: Job? = null

    init {
        loadHome(isRefresh = false)
        runSearch()
    }

    fun refreshConnectivity(): Boolean {
        val online = checkConnectivity()
        _isOnline.value = online
        if (online && _homeState.value is HomeUiState.Error) {
            loadHome(isRefresh = false)
        }
        return online
    }

    private fun checkConnectivity(): Boolean {
        val cm = app.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        val network = cm.activeNetwork ?: return false
        val caps = cm.getNetworkCapabilities(network) ?: return false
        return caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
    }

    fun loadHome(isRefresh: Boolean = false) {
        viewModelScope.launch {
            val current = _homeState.value
            if (isRefresh && current is HomeUiState.Success) {
                _homeState.value = current.copy(isRefreshing = true)
            } else if (current !is HomeUiState.Success) {
                _homeState.value = HomeUiState.Loading
            }

            val result = runCatching { catalogRepo.loadHomeSections() }
            _homeState.value = result.fold(
                onSuccess = { sections ->
                    if (sections.isEmpty()) {
                        HomeUiState.Error("No cinema titles could be loaded. Check your connection and retry.")
                    } else {
                        val featured = sections.firstOrNull()?.items?.firstOrNull()
                        HomeUiState.Success(
                            featured = featured,
                            sections = sections,
                            isRefreshing = false
                        )
                    }
                },
                onFailure = { err ->
                    HomeUiState.Error(err.message ?: "Unable to connect to cinema catalog")
                }
            )
        }
    }

    fun updateSearchQuery(query: String) {
        _searchQuery.value = query
        runSearch()
    }

    fun selectCategory(category: CatalogCategory) {
        _selectedCategory.value = category
        runSearch()
    }

    fun runSearch() {
        searchJob?.cancel()
        searchJob = viewModelScope.launch {
            _searchState.value = SearchUiState.Loading
            val q = _searchQuery.value
            val cat = _selectedCategory.value
            val result = runCatching { catalogRepo.searchCatalog(q, cat, rows = 28) }
            _searchState.value = result.fold(
                onSuccess = { SearchUiState.Success(it) },
                onFailure = { SearchUiState.Error(it.message ?: "Search failed") }
            )
        }
    }

    fun loadDetail(identifier: String) {
        viewModelScope.launch {
            _detailState.value = DetailUiState.Loading
            val result = runCatching { catalogRepo.loadTitleDetail(identifier) }
            _detailState.value = result.fold(
                onSuccess = { DetailUiState.Success(it) },
                onFailure = { DetailUiState.Error(it.message ?: "Failed to load details") }
            )
        }
    }

    fun quickPlayTitle(
        identifier: String,
        onStreamReady: (url: String, title: String) -> Unit
    ) {
        viewModelScope.launch {
            val detail = runCatching { catalogRepo.loadTitleDetail(identifier) }.getOrNull()
            val stream = detail?.primaryStreams?.firstOrNull() ?: detail?.episodes?.firstOrNull()
            if (detail != null && stream != null) {
                onStreamReady(stream.url, detail.title)
            } else {
                _statusBanner.value = "No playable MP4 stream found for this title"
            }
        }
    }

    fun quickDownloadTitle(identifier: String) {
        viewModelScope.launch {
            _inspectionState.value = DownloadInspectionState.Loading("", "Loading stream info...")
            val detail = runCatching { catalogRepo.loadTitleDetail(identifier) }.getOrNull()
            val stream = detail?.primaryStreams?.firstOrNull() ?: detail?.episodes?.firstOrNull()
            if (detail != null && stream != null) {
                openDownloadOptions(
                    url = stream.url,
                    suggestedTitle = detail.title,
                    suggestedSeries = if (detail.episodes.isNotEmpty()) detail.title else "",
                    suggestedEpisode = stream.episodeLabel
                )
            } else {
                _inspectionState.value = DownloadInspectionState.Error("", "No downloadable MP4/HLS stream found")
            }
        }
    }

    fun openDownloadOptions(
        url: String,
        suggestedTitle: String = "Video",
        suggestedSeries: String = "",
        suggestedEpisode: String = "",
        headers: Map<String, String> = emptyMap()
    ) {
        val trimmed = url.trim()
        if (trimmed.isEmpty()) return
        val cleanTitle = suggestedTitle.ifBlank { guessTitleFromUrl(trimmed) }
        _inspectionState.value = DownloadInspectionState.Loading(trimmed, cleanTitle)

        viewModelScope.launch {
            val mergedHeaders = headers.toMutableMap()
            runCatching {
                val cookies = CookieManager.getInstance().getCookie(trimmed)
                if (!cookies.isNullOrBlank() && !mergedHeaders.containsKey("Cookie")) {
                    mergedHeaders["Cookie"] = cookies
                }
            }
            val result = runCatching {
                HlsManifestParser.inspectMediaSource(trimmed, mergedHeaders)
            }
            _inspectionState.value = result.fold(
                onSuccess = { parsed ->
                    DownloadInspectionState.Ready(
                        url = trimmed,
                        suggestedTitle = cleanTitle,
                        suggestedSeries = suggestedSeries,
                        suggestedEpisode = suggestedEpisode,
                        headers = mergedHeaders,
                        parseResult = parsed
                    )
                },
                onFailure = { err ->
                    DownloadInspectionState.Error(
                        url = trimmed,
                        message = err.message ?: "Unable to inspect media link"
                    )
                }
            )
        }
    }

    fun dismissDownloadOptions() {
        _inspectionState.value = DownloadInspectionState.Hidden
    }

    fun startConfiguredDownload(
        sourceUrl: String,
        title: String,
        seriesTitle: String,
        episodeLabel: String,
        headers: Map<String, String>,
        parseResult: HlsManifestParseResult,
        selectedQuality: HlsQualityChoice?,
        selectedAudio: HlsAudioChoice?
    ) {
        val id = UUID.randomUUID().toString()
        val chosenUrl = when {
            selectedQuality != null -> selectedQuality.url
            parseResult.directVariantUrl.isNotBlank() -> parseResult.directVariantUrl
            else -> sourceUrl
        }
        val estimatedBytes = if (selectedQuality != null && parseResult.durationSeconds > 0.0) {
            HlsManifestParser.estimateBytes(selectedQuality.bandwidth, parseResult.durationSeconds)
        } else {
            parseResult.estimatedBytes
        }

        val item = DownloadItem(
            id = id,
            title = title.ifBlank { "Untitled Video" },
            seriesTitle = seriesTitle.trim(),
            episodeLabel = episodeLabel.trim(),
            sourceUrl = sourceUrl,
            selectedQualityUrl = chosenUrl,
            selectedAudioUrl = selectedAudio?.url ?: "",
            qualityLabel = selectedQuality?.label ?: if (parseResult.isHls) "Auto HLS" else "Source",
            audioLabel = selectedAudio?.name ?: "Default",
            headers = headers,
            mediaKind = if (parseResult.isHls) MediaKind.HLS_STREAM else MediaKind.DIRECT_FILE,
            status = DownloadStatus.QUEUED,
            totalBytes = estimatedBytes,
            durationMs = (parseResult.durationSeconds * 1000L).toLong()
        )
        downloadStore.upsert(item)
        HlsDownloadService.enqueue(app, id)
        _inspectionState.value = DownloadInspectionState.Hidden
        _statusBanner.value = "Downloading \"${item.title}\""

        viewModelScope.launch {
            if (selectedQuality != null) {
                prefsRepo.setPreferredQuality(selectedQuality.label)
            }
            if (selectedAudio != null) {
                prefsRepo.setPreferredAudio(selectedAudio.name)
            }
        }
    }

    fun pauseDownload(id: String) = HlsDownloadService.pause(app, id)
    fun resumeDownload(id: String) = HlsDownloadService.resume(app, id)
    fun cancelOrDeleteDownload(id: String) {
        val item = downloadStore.getItem(id)
        if (item?.status == DownloadStatus.DOWNLOADING || item?.status == DownloadStatus.QUEUED) {
            HlsDownloadService.cancel(app, id)
        } else {
            downloadStore.delete(id)
        }
    }

    fun deleteSeries(seriesTitle: String) {
        downloadStore.deleteSeries(seriesTitle)
    }

    fun updatePlaybackProgress(id: String, positionMs: Long, durationMs: Long) {
        downloadStore.updatePlaybackPosition(id, positionMs, durationMs)
    }

    fun clearBanner() {
        _statusBanner.value = null
    }

    fun setNightDimEnabled(enabled: Boolean) = viewModelScope.launch { prefsRepo.setNightDimEnabled(enabled) }
    fun setNightDimIntensity(intensity: Float) = viewModelScope.launch { prefsRepo.setNightDimIntensity(intensity) }
    fun setFastStartup(enabled: Boolean) = viewModelScope.launch { prefsRepo.setFastStartup(enabled) }
    fun setWifiOnly(enabled: Boolean) = viewModelScope.launch { prefsRepo.setWifiOnlyDownloads(enabled) }
    fun setPreferredQuality(q: String) = viewModelScope.launch { prefsRepo.setPreferredQuality(q) }

    fun clearCaches() {
        downloadStore.clearThumbnailCache()
        catalogRepo.clearCache()
        _statusBanner.value = "Thumbnail and catalog cache cleared"
    }

    private fun guessTitleFromUrl(url: String): String {
        val segment = url.substringBefore("?").substringAfterLast("/", "Video")
            .substringBeforeLast(".")
            .replace('-', ' ')
            .replace('_', ' ')
            .trim()
        return segment.takeIf { it.length in 2..60 } ?: "Cinema Video"
    }
}
