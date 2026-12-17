package com.example.data

import android.content.Context
import com.example.model.DownloadItem
import com.example.model.DownloadStatus
import com.example.model.MediaKind
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.Json
import java.io.File

class OfflineDownloadStore(private val context: Context) {

    private val json = Json {
        ignoreUnknownKeys = true
        prettyPrint = true
        encodeDefaults = true
    }

    private val lock = Any()
    private val storeFile: File = File(context.filesDir, "offline_downloads.json")
    val downloadsRoot: File = File(context.filesDir, "downloads").apply { mkdirs() }
    val thumbnailsRoot: File = File(context.cacheDir, "offline_thumbs").apply { mkdirs() }

    private val _items = MutableStateFlow<List<DownloadItem>>(emptyList())
    val items: StateFlow<List<DownloadItem>> = _items.asStateFlow()

    init {
        loadFromDisk()
    }

    private fun loadFromDisk() {
        synchronized(lock) {
            if (!storeFile.exists()) {
                _items.value = emptyList()
                return
            }
            val parsed = runCatching {
                json.decodeFromString<List<DownloadItem>>(storeFile.readText())
            }.getOrDefault(emptyList())

            // Any item left in DOWNLOADING when process died becomes PAUSED so user can resume cleanly
            val normalized = parsed.map { item ->
                if (item.status == DownloadStatus.DOWNLOADING || item.status == DownloadStatus.QUEUED) {
                    item.copy(status = DownloadStatus.PAUSED)
                } else {
                    item
                }
            }
            _items.value = normalized.sortedByDescending { it.createdAt }
        }
    }

    private fun persistLocked(list: List<DownloadItem>) {
        val temp = File(context.filesDir, "offline_downloads.json.tmp")
        temp.writeText(json.encodeToString(list))
        if (!temp.renameTo(storeFile)) {
            temp.copyTo(storeFile, overwrite = true)
            temp.delete()
        }
        _items.value = list.sortedByDescending { it.createdAt }
    }

    fun getItem(id: String): DownloadItem? = _items.value.firstOrNull { it.id == id }

    fun upsert(item: DownloadItem) {
        synchronized(lock) {
            val current = _items.value.toMutableList()
            val idx = current.indexOfFirst { it.id == item.id }
            val updated = item.copy(updatedAt = System.currentTimeMillis())
            if (idx >= 0) {
                current[idx] = updated
            } else {
                current.add(0, updated)
            }
            persistLocked(current)
        }
    }

    fun update(id: String, transform: (DownloadItem) -> DownloadItem) {
        synchronized(lock) {
            val current = _items.value.toMutableList()
            val idx = current.indexOfFirst { it.id == id }
            if (idx >= 0) {
                current[idx] = transform(current[idx]).copy(updatedAt = System.currentTimeMillis())
                persistLocked(current)
            }
        }
    }

    fun delete(id: String) {
        synchronized(lock) {
            val existing = _items.value.firstOrNull { it.id == id }
            if (existing != null) {
                if (existing.localDirectory.isNotBlank()) {
                    File(existing.localDirectory).deleteRecursively()
                }
                if (existing.posterPath.isNotBlank()) {
                    File(existing.posterPath).delete()
                }
            }
            val next = _items.value.filterNot { it.id == id }
            persistLocked(next)
        }
    }

    fun deleteSeries(seriesTitle: String) {
        synchronized(lock) {
            val matching = _items.value.filter { it.seriesTitle.equals(seriesTitle, ignoreCase = true) }
            matching.forEach { item ->
                if (item.localDirectory.isNotBlank()) {
                    File(item.localDirectory).deleteRecursively()
                }
                if (item.posterPath.isNotBlank()) {
                    File(item.posterPath).delete()
                }
            }
            val next = _items.value.filterNot { it.seriesTitle.equals(seriesTitle, ignoreCase = true) }
            persistLocked(next)
        }
    }

    fun updatePlaybackPosition(id: String, positionMs: Long, durationMs: Long) {
        update(id) { item ->
            item.copy(
                lastPositionMs = positionMs.coerceAtLeast(0L),
                durationMs = if (durationMs > 0L) durationMs else item.durationMs
            )
        }
    }

    fun verifyIntegrity(item: DownloadItem): Boolean {
        if (item.status != DownloadStatus.COMPLETED) return false
        return when (item.mediaKind) {
            MediaKind.DIRECT_FILE -> {
                val f = File(item.localMediaPath)
                f.exists() && f.length() > 0L
            }
            MediaKind.HLS_STREAM -> {
                val manifest = File(item.localManifestPath)
                manifest.exists() && manifest.length() > 0L
            }
        }
    }

    fun totalStorageUsedBytes(): Long {
        return calculateDirSize(downloadsRoot)
    }

    fun clearThumbnailCache() {
        thumbnailsRoot.listFiles()?.forEach { it.deleteRecursively() }
    }

    private fun calculateDirSize(dir: File): Long {
        if (!dir.exists()) return 0L
        var sum = 0L
        dir.walkTopDown().forEach { f ->
            if (f.isFile) sum += f.length()
        }
        return sum
    }
}
