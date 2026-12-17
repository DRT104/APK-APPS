package com.example.ui.components

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.CheckCircle
import androidx.compose.material.icons.rounded.Download
import androidx.compose.material.icons.rounded.ErrorOutline
import androidx.compose.material.icons.rounded.HighQuality
import androidx.compose.material.icons.rounded.MusicNote
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilterChip
import androidx.compose.material3.FilterChipDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.rememberModalBottomSheetState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import com.example.R
import com.example.download.HlsManifestParser
import com.example.model.DownloadStatus
import com.example.model.HlsAudioChoice
import com.example.model.HlsManifestParseResult
import com.example.model.HlsQualityChoice
import com.example.ui.DownloadInspectionState
import com.example.ui.theme.CinemaPalette
import java.util.Locale

@Composable
fun NightDimOverlay(
    enabled: Boolean,
    intensity: Float,
    modifier: Modifier = Modifier
) {
    if (enabled && intensity > 0.01f) {
        Box(
            modifier = modifier
                .fillMaxSize()
                .background(Color.Black.copy(alpha = intensity.coerceIn(0.05f, 0.85f)))
        )
    }
}

@Composable
fun SideLevelBar(
    visible: Boolean,
    icon: ImageVector,
    label: String,
    level: Float,
    modifier: Modifier = Modifier
) {
    AnimatedVisibility(
        visible = visible,
        enter = fadeIn(),
        exit = fadeOut(),
        modifier = modifier
    ) {
        Surface(
            color = CinemaPalette.Surface.copy(alpha = 0.92f),
            shape = RoundedCornerShape(24.dp),
            tonalElevation = 6.dp,
            modifier = Modifier
                .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(24.dp))
                .padding(horizontal = 12.dp, vertical = 14.dp)
        ) {
            Column(
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.spacedBy(8.dp),
                modifier = Modifier.width(44.dp)
            ) {
                Icon(
                    imageVector = icon,
                    contentDescription = label,
                    tint = CinemaPalette.Accent,
                    modifier = Modifier.size(20.dp)
                )
                Box(
                    modifier = Modifier
                        .width(6.dp)
                        .height(110.dp)
                        .clip(RoundedCornerShape(3.dp))
                        .background(CinemaPalette.Raised),
                    contentAlignment = Alignment.BottomCenter
                ) {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .fillMaxHeight(level.coerceIn(0f, 1f))
                            .clip(RoundedCornerShape(3.dp))
                            .background(CinemaPalette.Accent)
                    )
                }
                Text(
                    text = "${(level.coerceIn(0f, 1f) * 100).toInt()}%",
                    style = MaterialTheme.typography.labelSmall,
                    color = CinemaPalette.Ink
                )
            }
        }
    }
}

@Composable
fun TransferRing(
    progress: Float,
    status: DownloadStatus,
    size: Dp = 44.dp,
    modifier: Modifier = Modifier
) {
    val ringColor = when (status) {
        DownloadStatus.COMPLETED -> CinemaPalette.Done
        DownloadStatus.FAILED, DownloadStatus.CANCELLED -> CinemaPalette.Error
        DownloadStatus.PAUSED -> CinemaPalette.Warning
        else -> CinemaPalette.Accent
    }

    Box(
        contentAlignment = Alignment.Center,
        modifier = modifier.size(size)
    ) {
        Canvas(modifier = Modifier.fillMaxSize()) {
            val stroke = 3.5.dp.toPx()
            drawArc(
                color = CinemaPalette.CardBorder,
                startAngle = 0f,
                sweepAngle = 360f,
                useCenter = false,
                style = Stroke(width = stroke, cap = StrokeCap.Round)
            )
            drawArc(
                color = ringColor,
                startAngle = -90f,
                sweepAngle = 360f * progress.coerceIn(0f, 1f),
                useCenter = false,
                style = Stroke(width = stroke, cap = StrokeCap.Round)
            )
        }
        when (status) {
            DownloadStatus.COMPLETED -> Icon(
                imageVector = Icons.Rounded.CheckCircle,
                contentDescription = null,
                tint = CinemaPalette.Done,
                modifier = Modifier.size(20.dp)
            )
            DownloadStatus.PAUSED -> Icon(
                imageVector = Icons.Rounded.Pause,
                contentDescription = null,
                tint = CinemaPalette.Warning,
                modifier = Modifier.size(18.dp)
            )
            DownloadStatus.FAILED -> Icon(
                imageVector = Icons.Rounded.ErrorOutline,
                contentDescription = null,
                tint = CinemaPalette.Error,
                modifier = Modifier.size(18.dp)
            )
            else -> Text(
                text = "${(progress * 100).toInt()}%",
                style = MaterialTheme.typography.labelSmall,
                color = CinemaPalette.Ink
            )
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class, ExperimentalLayoutApi::class)
@Composable
fun DownloadOptionsSheet(
    state: DownloadInspectionState,
    preferredQuality: String,
    onDismiss: () -> Unit,
    onConfirm: (
        sourceUrl: String,
        title: String,
        seriesTitle: String,
        episodeLabel: String,
        headers: Map<String, String>,
        parseResult: HlsManifestParseResult,
        selectedQuality: HlsQualityChoice?,
        selectedAudio: HlsAudioChoice?
    ) -> Unit
) {
    if (state is DownloadInspectionState.Hidden) return

    val sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true)
    ModalBottomSheet(
        onDismissRequest = onDismiss,
        sheetState = sheetState,
        containerColor = CinemaPalette.Surface,
        contentColor = CinemaPalette.Ink
    ) {
        when (state) {
            is DownloadInspectionState.Loading -> {
                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(24.dp),
                    horizontalAlignment = Alignment.CenterHorizontally,
                    verticalArrangement = Arrangement.spacedBy(14.dp)
                ) {
                    CircularProgressIndicator(color = CinemaPalette.Accent)
                    Text(
                        text = "Inspecting stream manifest...",
                        style = MaterialTheme.typography.titleMedium
                    )
                    Text(
                        text = state.suggestedTitle,
                        style = MaterialTheme.typography.bodyMedium,
                        color = CinemaPalette.Muted,
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis
                    )
                }
            }

            is DownloadInspectionState.Error -> {
                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(24.dp),
                    verticalArrangement = Arrangement.spacedBy(12.dp)
                ) {
                    Text(
                        text = "Unable to Prepare Download",
                        style = MaterialTheme.typography.titleLarge,
                        color = CinemaPalette.Error
                    )
                    Text(
                        text = state.message,
                        style = MaterialTheme.typography.bodyMedium,
                        color = CinemaPalette.Muted
                    )
                    OutlinedButton(
                        onClick = onDismiss,
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Text(stringResource(R.string.download_cancel))
                    }
                }
            }

            is DownloadInspectionState.Ready -> {
                val parsed = state.parseResult
                var title by remember(state.url) { mutableStateOf(state.suggestedTitle) }
                var seriesTitle by remember(state.url) { mutableStateOf(state.suggestedSeries) }
                var episodeLabel by remember(state.url) { mutableStateOf(state.suggestedEpisode) }

                var selectedQuality by remember(state.url) {
                    mutableStateOf(
                        parsed.qualities.firstOrNull {
                            it.label.contains(preferredQuality, ignoreCase = true)
                        } ?: parsed.qualities.firstOrNull()
                    )
                }
                var selectedAudio by remember(state.url) {
                    mutableStateOf(
                        parsed.audios.firstOrNull { it.isDefault } ?: parsed.audios.firstOrNull()
                    )
                }

                val estBytes = remember(selectedQuality, parsed) {
                    if (selectedQuality != null && parsed.durationSeconds > 0.0) {
                        HlsManifestParser.estimateBytes(selectedQuality!!.bandwidth, parsed.durationSeconds)
                    } else {
                        parsed.estimatedBytes
                    }
                }

                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .verticalScroll(rememberScrollState())
                        .padding(horizontal = 20.dp)
                        .padding(bottom = 28.dp),
                    verticalArrangement = Arrangement.spacedBy(14.dp)
                ) {
                    Row(
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(10.dp)
                    ) {
                        Icon(
                            imageVector = Icons.Rounded.Download,
                            contentDescription = null,
                            tint = CinemaPalette.Accent
                        )
                        Text(
                            text = stringResource(R.string.download_options_title),
                            style = MaterialTheme.typography.headlineSmall
                        )
                    }

                    OutlinedTextField(
                        value = title,
                        onValueChange = { title = it },
                        label = { Text(stringResource(R.string.download_title_label)) },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )

                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.spacedBy(10.dp)
                    ) {
                        OutlinedTextField(
                            value = seriesTitle,
                            onValueChange = { seriesTitle = it },
                            label = { Text(stringResource(R.string.download_series_label)) },
                            singleLine = true,
                            modifier = Modifier.weight(1.3f)
                        )
                        OutlinedTextField(
                            value = episodeLabel,
                            onValueChange = { episodeLabel = it },
                            label = { Text(stringResource(R.string.download_episode_label)) },
                            placeholder = { Text("S1E1") },
                            singleLine = true,
                            modifier = Modifier.weight(0.8f)
                        )
                    }

                    if (parsed.qualities.isNotEmpty()) {
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(6.dp)
                        ) {
                            Icon(
                                imageVector = Icons.Rounded.HighQuality,
                                contentDescription = null,
                                tint = CinemaPalette.Accent,
                                modifier = Modifier.size(18.dp)
                            )
                            Text(
                                text = stringResource(R.string.download_quality_label),
                                style = MaterialTheme.typography.titleSmall
                            )
                        }

                        FlowRow(
                            horizontalArrangement = Arrangement.spacedBy(8.dp),
                            verticalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            parsed.qualities.forEach { quality ->
                                val selected = selectedQuality == quality
                                FilterChip(
                                    selected = selected,
                                    onClick = { selectedQuality = quality },
                                    label = { Text(quality.label) },
                                    colors = FilterChipDefaults.filterChipColors(
                                        selectedContainerColor = CinemaPalette.AccentContainer,
                                        selectedLabelColor = CinemaPalette.Accent
                                    )
                                )
                            }
                        }
                    }

                    if (parsed.audios.isNotEmpty()) {
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(6.dp)
                        ) {
                            Icon(
                                imageVector = Icons.Rounded.MusicNote,
                                contentDescription = null,
                                tint = CinemaPalette.Accent,
                                modifier = Modifier.size(18.dp)
                            )
                            Text(
                                text = stringResource(R.string.download_audio_label),
                                style = MaterialTheme.typography.titleSmall
                            )
                        }

                        FlowRow(
                            horizontalArrangement = Arrangement.spacedBy(8.dp),
                            verticalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            parsed.audios.forEach { audio ->
                                val selected = selectedAudio == audio
                                FilterChip(
                                    selected = selected,
                                    onClick = { selectedAudio = audio },
                                    label = { Text(audio.name) },
                                    colors = FilterChipDefaults.filterChipColors(
                                        selectedContainerColor = CinemaPalette.AccentContainer,
                                        selectedLabelColor = CinemaPalette.Accent
                                    )
                                )
                            }
                        }
                    }

                    Surface(
                        color = CinemaPalette.Raised,
                        shape = RoundedCornerShape(12.dp),
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Row(
                            modifier = Modifier.padding(14.dp),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Text(
                                text = if (parsed.isHls) "HLS Offline Package" else "Direct Video File",
                                style = MaterialTheme.typography.bodyMedium,
                                color = CinemaPalette.Muted
                            )
                            Text(
                                text = stringResource(
                                    R.string.download_estimated_size,
                                    HlsManifestParser.formatBytes(estBytes)
                                ),
                                style = MaterialTheme.typography.labelMedium,
                                color = CinemaPalette.Accent,
                                fontWeight = FontWeight.SemiBold
                            )
                        }
                    }

                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.spacedBy(12.dp)
                    ) {
                        OutlinedButton(
                            onClick = onDismiss,
                            modifier = Modifier.weight(1f)
                        ) {
                            Text(stringResource(R.string.download_cancel))
                        }
                        Button(
                            onClick = {
                                onConfirm(
                                    state.url,
                                    title,
                                    seriesTitle,
                                    episodeLabel,
                                    state.headers,
                                    parsed,
                                    selectedQuality,
                                    selectedAudio
                                )
                            },
                            colors = ButtonDefaults.buttonColors(
                                containerColor = CinemaPalette.Accent,
                                contentColor = CinemaPalette.OnAccent
                            ),
                            modifier = Modifier.weight(1.4f)
                        ) {
                            Text(stringResource(R.string.download_start))
                        }
                    }
                }
            }

            DownloadInspectionState.Hidden -> Unit
        }
    }
}

fun formatTimeSeconds(seconds: Double): String {
    val total = seconds.toLong().coerceAtLeast(0L)
    val hrs = total / 3600
    val mins = (total % 3600) / 60
    val secs = total % 60
    return if (hrs > 0) {
        String.format(Locale.US, "%d:%02d:%02d", hrs, mins, secs)
    } else {
        String.format(Locale.US, "%02d:%02d", mins, secs)
    }
}

fun formatTimeMs(ms: Long): String = formatTimeSeconds(ms / 1000.0)
