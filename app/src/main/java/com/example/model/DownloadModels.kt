package com.example.model

import kotlinx.serialization.Serializable

@Serializable
enum class DownloadStatus {
    QUEUED,
    DOWNLOADING,
    PAUSED,
    COMPLETED,
    FAILED,
    CANCELLED
}

@Serializable
enum class MediaKind {
    DIRECT_FILE,
    HLS_STREAM
}

@Serializable
data class DownloadItem(
    val id: String,
    val title: String,
    val seriesTitle: String = "",
    val episodeLabel: String = "",
    val sourceUrl: String,
    val selectedQualityUrl: String = sourceUrl,
    val selectedAudioUrl: String = "",
    val qualityLabel: String = "Auto",
    val audioLabel: String = "Default",
    val headers: Map<String, String> = emptyMap(),
    val mediaKind: MediaKind = MediaKind.DIRECT_FILE,
    val status: DownloadStatus = DownloadStatus.QUEUED,
    val downloadedBytes: Long = 0L,
    val totalBytes: Long = 0L,
    val downloadedSegments: Int = 0,
    val totalSegments: Int = 0,
    val localDirectory: String = "",
    val localMediaPath: String = "",
    val localManifestPath: String = "",
    val posterPath: String = "",
    val durationMs: Long = 0L,
    val lastPositionMs: Long = 0L,
    val introStartMs: Long = 0L,
    val introEndMs: Long = 0L,
    val errorMessage: String = "",
    val createdAt: Long = System.currentTimeMillis(),
    val updatedAt: Long = System.currentTimeMillis()
) {
    val progressFraction: Float
        get() = when {
            status == DownloadStatus.COMPLETED -> 1f
            totalSegments > 0 -> (downloadedSegments.toFloat() / totalSegments.toFloat()).coerceIn(0f, 1f)
            totalBytes > 0L -> (downloadedBytes.toFloat() / totalBytes.toFloat()).coerceIn(0f, 1f)
            else -> 0f
        }

    val isSeriesEpisode: Boolean
        get() = seriesTitle.isNotBlank()
}

@Serializable
data class HlsQualityChoice(
    val label: String,
    val bandwidth: Long,
    val resolution: String,
    val width: Int,
    val height: Int,
    val codecs: String,
    val url: String,
    val audioGroupId: String = ""
)

@Serializable
data class HlsAudioChoice(
    val groupId: String,
    val name: String,
    val language: String,
    val url: String,
    val isDefault: Boolean
)

@Serializable
data class HlsManifestParseResult(
    val sourceUrl: String,
    val isHls: Boolean,
    val isMaster: Boolean,
    val qualities: List<HlsQualityChoice> = emptyList(),
    val audios: List<HlsAudioChoice> = emptyList(),
    val directVariantUrl: String = "",
    val estimatedBytes: Long = 0L,
    val durationSeconds: Double = 0.0
)

data class UserPreferences(
    val portalUrl: String = DEFAULT_PORTAL_URL,
    val nightDimEnabled: Boolean = false,
    val nightDimIntensity: Float = 0.35f,
    val fastStartup: Boolean = false,
    val wifiOnlyDownloads: Boolean = false,
    val preferredQuality: String = "Auto",
    val preferredAudio: String = ""
) {
    companion object {
        const val DEFAULT_PORTAL_URL = "https://netmirror.app"
    }
}

data class EmbeddedPlayerState(
    val available: Boolean = false,
    val paused: Boolean = true,
    val ended: Boolean = false,
    val positionSeconds: Double = 0.0,
    val durationSeconds: Double = 0.0,
    val speed: Float = 1.0f,
    val fitMode: String = "fit",
    val audioTracks: List<TrackOption> = emptyList(),
    val subtitleTracks: List<TrackOption> = emptyList(),
    val downloadableUrl: String = ""
)

@Serializable
data class TrackOption(
    val index: Int,
    val label: String,
    val selected: Boolean
)
