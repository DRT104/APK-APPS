package com.example.download

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.graphics.Bitmap
import android.media.MediaMetadataRetriever
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.os.Build
import android.os.IBinder
import androidx.core.app.NotificationCompat
import com.example.DrtApplication
import com.example.MainActivity
import com.example.R
import com.example.model.DownloadItem
import com.example.model.DownloadStatus
import com.example.model.MediaKind
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.launch
import java.io.File
import java.io.FileOutputStream
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.ConcurrentHashMap

class HlsDownloadService : Service() {

    private val serviceScope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private val activeJobs = ConcurrentHashMap<String, Job>()
    private val cancelledIds = ConcurrentHashMap.newKeySet<String>()
    private val pausedIds = ConcurrentHashMap.newKeySet<String>()

    private val store by lazy { (application as DrtApplication).downloadStore }
    private val prefsRepo by lazy { (application as DrtApplication).preferencesRepository }
    private val notificationManager by lazy {
        getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
    }

    override fun onCreate() {
        super.onCreate()
        createChannel()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val action = intent?.action
        val downloadId = intent?.getStringExtra(EXTRA_DOWNLOAD_ID)

        if (downloadId != null) {
            when (action) {
                CMD_START -> {
                    pausedIds.remove(downloadId)
                    cancelledIds.remove(downloadId)
                    startForegroundNotice(store.getItem(downloadId)?.title ?: "Preparing download...")
                    launchDownload(downloadId)
                }
                CMD_PAUSE -> {
                    pausedIds.add(downloadId)
                    activeJobs[downloadId]?.cancel()
                    store.update(downloadId) { it.copy(status = DownloadStatus.PAUSED) }
                    refreshForegroundOrStop()
                }
                CMD_CANCEL -> {
                    cancelledIds.add(downloadId)
                    activeJobs[downloadId]?.cancel()
                    store.delete(downloadId)
                    refreshForegroundOrStop()
                }
            }
        }
        return START_NOT_STICKY
    }

    private fun launchDownload(downloadId: String) {
        if (activeJobs.containsKey(downloadId)) return
        val job = serviceScope.launch {
            try {
                val item = store.getItem(downloadId) ?: return@launch
                val prefs = prefsRepo.preferences.first()
                if (prefs.wifiOnlyDownloads && !isOnWifi()) {
                    store.update(downloadId) {
                        it.copy(
                            status = DownloadStatus.PAUSED,
                            errorMessage = "Waiting for Wi-Fi (Wi-Fi Only enabled)"
                        )
                    }
                    return@launch
                }

                store.update(downloadId) {
                    it.copy(status = DownloadStatus.DOWNLOADING, errorMessage = "")
                }

                val targetDir = File(store.downloadsRoot, item.id).apply { mkdirs() }
                store.update(downloadId) { it.copy(localDirectory = targetDir.absolutePath) }

                when (item.mediaKind) {
                    MediaKind.DIRECT_FILE -> downloadDirectFile(item, targetDir)
                    MediaKind.HLS_STREAM -> downloadHlsStream(item, targetDir)
                }
            } catch (e: Exception) {
                if (cancelledIds.contains(downloadId)) {
                    store.delete(downloadId)
                } else if (pausedIds.contains(downloadId)) {
                    store.update(downloadId) { it.copy(status = DownloadStatus.PAUSED) }
                } else {
                    store.update(downloadId) {
                        it.copy(
                            status = DownloadStatus.FAILED,
                            errorMessage = e.message ?: "Download failed"
                        )
                    }
                }
            } finally {
                activeJobs.remove(downloadId)
                refreshForegroundOrStop()
            }
        }
        activeJobs[downloadId] = job
    }

    private fun downloadDirectFile(item: DownloadItem, targetDir: File) {
        val ext = item.selectedQualityUrl.substringBefore("?").substringAfterLast(".", "mp4")
            .takeIf { it.length in 2..4 } ?: "mp4"
        val outFile = File(targetDir, "media.$ext")
        val existingBytes = if (outFile.exists()) outFile.length() else 0L

        val conn = (URL(item.selectedQualityUrl).openConnection() as HttpURLConnection).apply {
            connectTimeout = 15_000
            readTimeout = 25_000
            instanceFollowRedirects = true
            item.headers.forEach { (k, v) -> setRequestProperty(k, v) }
            if (existingBytes > 0L) {
                setRequestProperty("Range", "bytes=$existingBytes-")
            }
        }

        val responseCode = conn.responseCode
        val append = responseCode == HttpURLConnection.HTTP_PARTIAL
        val startingBytes = if (append) existingBytes else 0L
        val contentLength = conn.contentLengthLong
        val totalBytes = when {
            append && contentLength > 0L -> startingBytes + contentLength
            contentLength > 0L -> contentLength
            else -> item.totalBytes
        }

        store.update(item.id) {
            it.copy(
                totalBytes = totalBytes,
                downloadedBytes = startingBytes,
                localMediaPath = outFile.absolutePath
            )
        }

        conn.inputStream.use { input ->
            FileOutputStream(outFile, append).use { output ->
                val buf = ByteArray(32 * 1024)
                var downloaded = startingBytes
                var lastNoticeMs = 0L
                while (true) {
                    if (cancelledIds.contains(item.id) || pausedIds.contains(item.id)) {
                        return
                    }
                    val read = input.read(buf)
                    if (read <= 0) break
                    output.write(buf, 0, read)
                    downloaded += read
                    val now = System.currentTimeMillis()
                    if (now - lastNoticeMs > 500L) {
                        lastNoticeMs = now
                        store.update(item.id) {
                            it.copy(downloadedBytes = downloaded, totalBytes = totalBytes)
                        }
                        val pct = if (totalBytes > 0L) ((downloaded * 100) / totalBytes).toInt() else -1
                        updateProgressNotice(item.id, item.title, pct, HlsManifestParser.formatBytes(downloaded))
                    }
                }
            }
        }

        val finalSize = outFile.length()
        val durationMs = extractDurationMs(outFile)
        val posterPath = extractPosterFrame(outFile, File(store.thumbnailsRoot, "${item.id}.jpg"))
        store.update(item.id) {
            it.copy(
                status = DownloadStatus.COMPLETED,
                downloadedBytes = finalSize,
                totalBytes = if (totalBytes > 0L) totalBytes else finalSize,
                localMediaPath = outFile.absolutePath,
                posterPath = posterPath,
                durationMs = durationMs
            )
        }
    }

    private suspend fun downloadHlsStream(item: DownloadItem, targetDir: File) {
        val playlistUrl = item.selectedQualityUrl.ifBlank { item.sourceUrl }
        val mediaPlaylist = HlsManifestParser.fetchAndParseMediaPlaylist(playlistUrl, item.headers)
        if (mediaPlaylist.segments.isEmpty()) {
            throw IllegalStateException("No playable segments found in HLS playlist")
        }

        val totalSegments = mediaPlaylist.segments.size
        var totalDownloadedBytes = 0L

        val keyFiles = mutableMapOf<String, String>()
        val manifestLines = mutableListOf(
            "#EXTM3U",
            "#EXT-X-VERSION:3",
            "#EXT-X-TARGETDURATION:12",
            "#EXT-X-MEDIA-SEQUENCE:0"
        )

        // Download optional initialization segment (fMP4)
        mediaPlaylist.initSegmentUrl?.let { initUrl ->
            val initFile = File(targetDir, "init.mp4")
            if (!initFile.exists() || initFile.length() == 0L) {
                totalDownloadedBytes += downloadBinaryWithRetry(initUrl, initFile, item.headers)
            } else {
                totalDownloadedBytes += initFile.length()
            }
            manifestLines.add("#EXT-X-MAP:URI=\"init.mp4\"")
        }

        mediaPlaylist.segments.forEachIndexed { index, seg ->
            if (cancelledIds.contains(item.id) || pausedIds.contains(item.id)) return

            if (seg.keyUrl != null && !keyFiles.containsKey(seg.keyUrl)) {
                val keyName = "key_${keyFiles.size}.key"
                val keyFile = File(targetDir, keyName)
                if (!keyFile.exists() || keyFile.length() == 0L) {
                    downloadBinaryWithRetry(seg.keyUrl, keyFile, item.headers)
                }
                keyFiles[seg.keyUrl] = keyName
                val ivPart = seg.keyIv?.let { ",IV=$it" } ?: ""
                manifestLines.add("#EXT-X-KEY:METHOD=${seg.keyMethod ?: "AES-128"},URI=\"$keyName\"$ivPart")
            }

            val ext = seg.url.substringBefore("?").substringAfterLast(".", "ts")
                .takeIf { it.length in 2..4 } ?: "ts"
            val segName = "seg_%05d.%s".format(index, ext)
            val segFile = File(targetDir, segName)

            val segSize = if (segFile.exists() && segFile.length() > 0L) {
                segFile.length()
            } else {
                downloadBinaryWithRetry(seg.url, segFile, item.headers)
            }
            totalDownloadedBytes += segSize

            manifestLines.add("#EXTINF:${seg.durationSeconds},")
            manifestLines.add(segName)

            store.update(item.id) {
                it.copy(
                    downloadedSegments = index + 1,
                    totalSegments = totalSegments,
                    downloadedBytes = totalDownloadedBytes
                )
            }
            val pct = ((index + 1) * 100) / totalSegments
            updateProgressNotice(
                item.id,
                item.title,
                pct,
                "${index + 1}/$totalSegments segments • ${HlsManifestParser.formatBytes(totalDownloadedBytes)}"
            )
        }

        manifestLines.add("#EXT-X-ENDLIST")
        val localManifest = File(targetDir, "index.m3u8")
        localManifest.writeText(manifestLines.joinToString("\n"))

        val firstSeg = targetDir.listFiles()?.firstOrNull { it.name.startsWith("seg_") }
        val posterPath = if (firstSeg != null) {
            extractPosterFrame(firstSeg, File(store.thumbnailsRoot, "${item.id}.jpg"))
        } else {
            ""
        }

        store.update(item.id) {
            it.copy(
                status = DownloadStatus.COMPLETED,
                downloadedSegments = totalSegments,
                totalSegments = totalSegments,
                downloadedBytes = totalDownloadedBytes,
                totalBytes = totalDownloadedBytes,
                localManifestPath = localManifest.absolutePath,
                durationMs = (mediaPlaylist.totalDurationSeconds * 1000L).toLong(),
                posterPath = posterPath
            )
        }
    }

    private fun downloadBinaryWithRetry(
        url: String,
        dest: File,
        headers: Map<String, String>,
        maxAttempts: Int = 3
    ): Long {
        var lastErr: Exception? = null
        repeat(maxAttempts) {
            try {
                val temp = File(dest.parentFile, "${dest.name}.part")
                val conn = (URL(url).openConnection() as HttpURLConnection).apply {
                    connectTimeout = 15_000
                    readTimeout = 20_000
                    instanceFollowRedirects = true
                    headers.forEach { (k, v) -> setRequestProperty(k, v) }
                }
                conn.inputStream.use { input ->
                    FileOutputStream(temp).use { output ->
                        val buf = ByteArray(16 * 1024)
                        while (true) {
                            val read = input.read(buf)
                            if (read <= 0) break
                            output.write(buf, 0, read)
                        }
                    }
                }
                if (!temp.renameTo(dest)) {
                    temp.copyTo(dest, overwrite = true)
                    temp.delete()
                }
                return dest.length()
            } catch (e: Exception) {
                lastErr = e
            }
        }
        throw lastErr ?: IllegalStateException("Failed to download segment $url")
    }

    private fun extractDurationMs(file: File): Long {
        val retriever = MediaMetadataRetriever()
        return try {
            retriever.setDataSource(file.absolutePath)
            retriever.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION)?.toLongOrNull() ?: 0L
        } catch (_: Exception) {
            0L
        } finally {
            runCatching { retriever.release() }
        }
    }

    private fun extractPosterFrame(mediaFile: File, destImage: File): String {
        val retriever = MediaMetadataRetriever()
        return try {
            retriever.setDataSource(mediaFile.absolutePath)
            val bmp: Bitmap? = retriever.getFrameAtTime(2_000_000L, MediaMetadataRetriever.OPTION_CLOSEST_SYNC)
                ?: retriever.frameAtTime
            if (bmp != null) {
                FileOutputStream(destImage).use { out ->
                    bmp.compress(Bitmap.CompressFormat.JPEG, 82, out)
                }
                bmp.recycle()
                destImage.absolutePath
            } else {
                ""
            }
        } catch (_: Exception) {
            ""
        } finally {
            runCatching { retriever.release() }
        }
    }

    private fun isOnWifi(): Boolean {
        val cm = getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
        val network = cm.activeNetwork ?: return false
        val caps = cm.getNetworkCapabilities(network) ?: return false
        return caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) ||
            caps.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET)
    }

    private fun createChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                getString(R.string.download_channel_name),
                NotificationManager.IMPORTANCE_LOW
            ).apply {
                description = getString(R.string.download_channel_desc)
            }
            notificationManager.createNotificationChannel(channel)
        }
    }

    private fun startForegroundNotice(title: String) {
        val notification = buildNotification(id = null, title = title, progress = -1, detail = "Starting...")
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(
                NOTIFICATION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC
            )
        } else {
            startForeground(NOTIFICATION_ID, notification)
        }
    }

    private fun updateProgressNotice(id: String, title: String, progress: Int, detail: String) {
        notificationManager.notify(
            NOTIFICATION_ID,
            buildNotification(id = id, title = title, progress = progress, detail = detail)
        )
    }

    private fun buildNotification(id: String?, title: String, progress: Int, detail: String): Notification {
        val openIntent = PendingIntent.getActivity(
            this,
            0,
            Intent(this, MainActivity::class.java).apply {
                action = MainActivity.ACTION_OPEN_OFFLINE
                flags = Intent.FLAG_ACTIVITY_SINGLE_TOP
            },
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val builder = NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.stat_sys_download)
            .setContentTitle(title)
            .setContentText(detail)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setContentIntent(openIntent)
            .setProgress(100, progress.coerceIn(0, 100), progress < 0)

        if (id != null) {
            val pausePi = PendingIntent.getBroadcast(
                this,
                id.hashCode(),
                Intent(this, TransferActionsReceiver::class.java).apply {
                    action = TransferActionsReceiver.ACTION_PAUSE
                    putExtra(EXTRA_DOWNLOAD_ID, id)
                },
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            val cancelPi = PendingIntent.getBroadcast(
                this,
                id.hashCode() + 1,
                Intent(this, TransferActionsReceiver::class.java).apply {
                    action = TransferActionsReceiver.ACTION_CANCEL
                    putExtra(EXTRA_DOWNLOAD_ID, id)
                },
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            builder.addAction(android.R.drawable.ic_media_pause, "Pause", pausePi)
            builder.addAction(android.R.drawable.ic_delete, "Cancel", cancelPi)
        }
        return builder.build()
    }

    private fun refreshForegroundOrStop() {
        if (activeJobs.isEmpty()) {
            stopForeground(STOP_FOREGROUND_REMOVE)
            stopSelf()
        }
    }

    override fun onDestroy() {
        serviceScope.cancel()
        super.onDestroy()
    }

    companion object {
        const val CHANNEL_ID = "drt_downloads"
        const val NOTIFICATION_ID = 4042
        const val EXTRA_DOWNLOAD_ID = "download_id"
        private const val CMD_START = "com.example.download.CMD_START"
        private const val CMD_PAUSE = "com.example.download.CMD_PAUSE"
        private const val CMD_CANCEL = "com.example.download.CMD_CANCEL"

        fun enqueue(context: Context, downloadId: String) {
            val intent = Intent(context, HlsDownloadService::class.java).apply {
                action = CMD_START
                putExtra(EXTRA_DOWNLOAD_ID, downloadId)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
        }

        fun pause(context: Context, downloadId: String) {
            val intent = Intent(context, HlsDownloadService::class.java).apply {
                action = CMD_PAUSE
                putExtra(EXTRA_DOWNLOAD_ID, downloadId)
            }
            context.startService(intent)
        }

        fun resume(context: Context, downloadId: String) = enqueue(context, downloadId)

        fun cancel(context: Context, downloadId: String) {
            val intent = Intent(context, HlsDownloadService::class.java).apply {
                action = CMD_CANCEL
                putExtra(EXTRA_DOWNLOAD_ID, downloadId)
            }
            context.startService(intent)
        }
    }
}
