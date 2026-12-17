package com.example.download

import com.example.model.HlsAudioChoice
import com.example.model.HlsManifestParseResult
import com.example.model.HlsQualityChoice
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.net.HttpURLConnection
import java.net.URI
import java.net.URL
import java.util.Locale
import kotlin.math.ln
import kotlin.math.pow

object HlsManifestParser {

    data class MediaSegment(
        val url: String,
        val durationSeconds: Double,
        val keyUrl: String? = null,
        val keyMethod: String? = null,
        val keyIv: String? = null
    )

    data class MediaPlaylist(
        val segments: List<MediaSegment>,
        val initSegmentUrl: String? = null,
        val totalDurationSeconds: Double = 0.0
    )

    suspend fun inspectMediaSource(
        url: String,
        headers: Map<String, String> = emptyMap()
    ): HlsManifestParseResult = withContext(Dispatchers.IO) {
        val isLikelyHls = url.contains(".m3u8", ignoreCase = true) ||
            url.contains("m3u8", ignoreCase = true)

        if (!isLikelyHls && isSupportedDirectUrl(url)) {
            val contentLen = probeContentLength(url, headers)
            return@withContext HlsManifestParseResult(
                sourceUrl = url,
                isHls = false,
                isMaster = false,
                estimatedBytes = contentLen
            )
        }

        val text = fetchText(url, headers)
        if (text != null && text.contains("#EXTM3U")) {
            return@withContext parsePlaylistText(url, text, headers)
        }

        val fallbackLen = probeContentLength(url, headers)
        HlsManifestParseResult(
            sourceUrl = url,
            isHls = false,
            isMaster = false,
            estimatedBytes = fallbackLen
        )
    }

    suspend fun fetchAndParseMediaPlaylist(
        playlistUrl: String,
        headers: Map<String, String> = emptyMap()
    ): MediaPlaylist = withContext(Dispatchers.IO) {
        val text = fetchText(playlistUrl, headers) ?: return@withContext MediaPlaylist(emptyList())
        parseMediaSegments(playlistUrl, text)
    }

    fun isSupportedDirectUrl(url: String): Boolean {
        val clean = url.substringBefore('?').substringBefore('#').lowercase(Locale.US)
        return clean.endsWith(".mp4") || clean.endsWith(".webm") || clean.endsWith(".mkv") || clean.endsWith(".m4v")
    }

    private fun parsePlaylistText(
        baseUrl: String,
        text: String,
        headers: Map<String, String>
    ): HlsManifestParseResult {
        val lines = text.lines().map { it.trim() }.filter { it.isNotEmpty() }
        val isMaster = lines.any { it.startsWith("#EXT-X-STREAM-INF") }

        if (!isMaster) {
            val media = parseMediaSegments(baseUrl, text)
            val est = estimateBytes(bandwidth = 2_200_000L, durationSec = media.totalDurationSeconds)
            return HlsManifestParseResult(
                sourceUrl = baseUrl,
                isHls = true,
                isMaster = false,
                directVariantUrl = baseUrl,
                estimatedBytes = est,
                durationSeconds = media.totalDurationSeconds
            )
        }

        val audios = mutableListOf<HlsAudioChoice>()
        val qualities = mutableListOf<HlsQualityChoice>()

        var i = 0
        while (i < lines.size) {
            val line = lines[i]
            if (line.startsWith("#EXT-X-MEDIA:")) {
                val attrs = parseAttributes(line.substringAfter(":"))
                if (attrs["TYPE"] == "AUDIO") {
                    val uri = attrs["URI"]?.let { resolveUrl(baseUrl, it) } ?: ""
                    audios.add(
                        HlsAudioChoice(
                            groupId = attrs["GROUP-ID"] ?: "",
                            name = attrs["NAME"] ?: attrs["LANGUAGE"] ?: "Audio ${audios.size + 1}",
                            language = attrs["LANGUAGE"] ?: "",
                            url = uri,
                            isDefault = attrs["DEFAULT"] == "YES"
                        )
                    )
                }
            } else if (line.startsWith("#EXT-X-STREAM-INF:")) {
                val attrs = parseAttributes(line.substringAfter(":"))
                val nextUri = lines.getOrNull(i + 1)
                if (nextUri != null && !nextUri.startsWith("#")) {
                    val bandwidth = attrs["BANDWIDTH"]?.toLongOrNull() ?: 0L
                    val resolution = attrs["RESOLUTION"] ?: ""
                    val parts = resolution.split("x")
                    val w = parts.getOrNull(0)?.toIntOrNull() ?: 0
                    val h = parts.getOrNull(1)?.toIntOrNull() ?: 0
                    val label = buildQualityLabel(h, bandwidth)
                    qualities.add(
                        HlsQualityChoice(
                            label = label,
                            bandwidth = bandwidth,
                            resolution = resolution,
                            width = w,
                            height = h,
                            codecs = attrs["CODECS"] ?: "",
                            url = resolveUrl(baseUrl, nextUri),
                            audioGroupId = attrs["AUDIO"] ?: ""
                        )
                    )
                    i++
                }
            }
            i++
        }

        val sortedQualities = qualities.sortedByDescending { it.height.takeIf { h -> h > 0 } ?: (it.bandwidth / 1000).toInt() }
        var durationSec = 0.0
        var estBytes = 0L
        val firstVariant = sortedQualities.firstOrNull()
        if (firstVariant != null) {
            val subText = fetchText(firstVariant.url, headers)
            if (subText != null) {
                val media = parseMediaSegments(firstVariant.url, subText)
                durationSec = media.totalDurationSeconds
                estBytes = estimateBytes(firstVariant.bandwidth, durationSec)
            }
        }

        return HlsManifestParseResult(
            sourceUrl = baseUrl,
            isHls = true,
            isMaster = true,
            qualities = sortedQualities,
            audios = audios,
            estimatedBytes = estBytes,
            durationSeconds = durationSec
        )
    }

    fun parseMediaSegments(baseUrl: String, text: String): MediaPlaylist {
        val lines = text.lines().map { it.trim() }.filter { it.isNotEmpty() }
        val segments = mutableListOf<MediaSegment>()
        var currentKeyUrl: String? = null
        var currentKeyMethod: String? = null
        var currentKeyIv: String? = null
        var initSegmentUrl: String? = null
        var pendingDuration = 0.0
        var totalDuration = 0.0

        for (line in lines) {
            when {
                line.startsWith("#EXT-X-MAP:") -> {
                    val attrs = parseAttributes(line.substringAfter(":"))
                    attrs["URI"]?.let { initSegmentUrl = resolveUrl(baseUrl, it) }
                }
                line.startsWith("#EXT-X-KEY:") -> {
                    val attrs = parseAttributes(line.substringAfter(":"))
                    currentKeyMethod = attrs["METHOD"]
                    currentKeyIv = attrs["IV"]
                    currentKeyUrl = attrs["URI"]?.let { resolveUrl(baseUrl, it) }
                }
                line.startsWith("#EXTINF:") -> {
                    pendingDuration = line.substringAfter(":").substringBefore(",").toDoubleOrNull() ?: 4.0
                }
                !line.startsWith("#") -> {
                    val segUrl = resolveUrl(baseUrl, line)
                    segments.add(
                        MediaSegment(
                            url = segUrl,
                            durationSeconds = if (pendingDuration > 0) pendingDuration else 4.0,
                            keyUrl = currentKeyUrl,
                            keyMethod = currentKeyMethod,
                            keyIv = currentKeyIv
                        )
                    )
                    totalDuration += if (pendingDuration > 0) pendingDuration else 4.0
                    pendingDuration = 0.0
                }
            }
        }
        return MediaPlaylist(
            segments = segments,
            initSegmentUrl = initSegmentUrl,
            totalDurationSeconds = totalDuration
        )
    }

    fun estimateBytes(bandwidth: Long, durationSec: Double): Long {
        if (bandwidth <= 0L || durationSec <= 0.0) return 0L
        return ((bandwidth / 8.0) * durationSec).toLong()
    }

    fun formatBytes(bytes: Long): String {
        if (bytes <= 0L) return "Unknown size"
        val units = arrayOf("B", "KB", "MB", "GB", "TB")
        val exp = (ln(bytes.toDouble()) / ln(1024.0)).toInt().coerceIn(0, units.lastIndex)
        val value = bytes / 1024.0.pow(exp.toDouble())
        return String.format(Locale.US, "%.1f %s", value, units[exp])
    }

    private fun buildQualityLabel(height: Int, bandwidth: Long): String {
        val resPart = when {
            height >= 2160 -> "4K (2160p)"
            height > 0 -> "${height}p"
            else -> "Stream"
        }
        val mbps = bandwidth / 1_000_000.0
        return if (mbps >= 0.2) {
            String.format(Locale.US, "%s • %.1f Mbps", resPart, mbps)
        } else {
            resPart
        }
    }

    private fun parseAttributes(raw: String): Map<String, String> {
        val map = mutableMapOf<String, String>()
        val regex = Regex("""([A-Z0-9-]+)=("([^"]*)"|[^,]*)""")
        for (match in regex.findAll(raw)) {
            val key = match.groupValues[1]
            val quoted = match.groupValues[3]
            val rawVal = match.groupValues[2]
            map[key] = if (rawVal.startsWith("\"")) quoted else rawVal
        }
        return map
    }

    fun resolveUrl(baseUrl: String, relative: String): String {
        return runCatching {
            URI(baseUrl).resolve(relative).toString()
        }.getOrElse { relative }
    }

    private fun fetchText(url: String, headers: Map<String, String>): String? {
        return runCatching {
            val conn = (URL(url).openConnection() as HttpURLConnection).apply {
                connectTimeout = 10_000
                readTimeout = 12_000
                instanceFollowRedirects = true
                headers.forEach { (k, v) -> setRequestProperty(k, v) }
            }
            conn.inputStream.bufferedReader().use { it.readText() }
        }.getOrNull()
    }

    fun probeContentLength(url: String, headers: Map<String, String>): Long {
        return runCatching {
            val conn = (URL(url).openConnection() as HttpURLConnection).apply {
                requestMethod = "HEAD"
                connectTimeout = 8_000
                readTimeout = 8_000
                instanceFollowRedirects = true
                headers.forEach { (k, v) -> setRequestProperty(k, v) }
            }
            val len = conn.contentLengthLong
            conn.disconnect()
            if (len > 0L) len else 0L
        }.getOrDefault(0L)
    }
}
