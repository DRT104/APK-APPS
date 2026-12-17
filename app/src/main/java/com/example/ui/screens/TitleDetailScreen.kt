package com.example.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.ArrowBack
import androidx.compose.material.icons.rounded.Download
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.FilterChip
import androidx.compose.material3.FilterChipDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import coil.compose.AsyncImage
import com.example.R
import com.example.download.HlsManifestParser
import com.example.model.CinemaDetail
import com.example.model.CinemaVideoFile
import com.example.ui.DetailUiState
import com.example.ui.components.formatTimeSeconds
import com.example.ui.theme.CinemaPalette

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun TitleDetailScreen(
    identifier: String,
    state: DetailUiState,
    onLoadDetail: (String) -> Unit,
    onBack: () -> Unit,
    onPlayStream: (url: String, title: String, episodeList: List<CinemaVideoFile>, episodeIndex: Int) -> Unit,
    onDownloadStream: (url: String, title: String, seriesTitle: String, episodeLabel: String) -> Unit
) {
    LaunchedEffect(identifier) {
        onLoadDetail(identifier)
    }

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(CinemaPalette.Bg)
    ) {
        when (state) {
            is DetailUiState.Loading -> {
                Box(
                    modifier = Modifier.fillMaxSize(),
                    contentAlignment = Alignment.Center
                ) {
                    CircularProgressIndicator(color = CinemaPalette.Accent)
                }
                IconButton(
                    onClick = onBack,
                    modifier = Modifier
                        .statusBarsPadding()
                        .padding(12.dp)
                        .background(CinemaPalette.Surface.copy(alpha = 0.8f), CircleShape)
                ) {
                    Icon(
                        imageVector = Icons.AutoMirrored.Rounded.ArrowBack,
                        contentDescription = stringResource(R.string.cd_back),
                        tint = CinemaPalette.Ink
                    )
                }
            }

            is DetailUiState.Error -> {
                Column(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(24.dp),
                    horizontalAlignment = Alignment.CenterHorizontally,
                    verticalArrangement = Arrangement.Center
                ) {
                    Text(state.message, color = CinemaPalette.Muted)
                    Spacer(Modifier.height(12.dp))
                    Button(onClick = { onLoadDetail(identifier) }) {
                        Text("Retry")
                    }
                    Spacer(Modifier.height(8.dp))
                    OutlinedButton(onClick = onBack) {
                        Text("Back")
                    }
                }
            }

            is DetailUiState.Success -> {
                val detail: CinemaDetail = state.detail
                var selectedVariant by remember(detail.identifier) {
                    mutableStateOf(detail.primaryStreams.firstOrNull())
                }

                LazyColumn(
                    contentPadding = PaddingValues(bottom = 32.dp),
                    modifier = Modifier
                        .fillMaxSize()
                        .navigationBarsPadding()
                ) {
                    item {
                        Box(
                            modifier = Modifier
                                .fillMaxWidth()
                                .height(320.dp)
                        ) {
                            AsyncImage(
                                model = detail.posterUrl,
                                contentDescription = detail.title,
                                contentScale = ContentScale.Crop,
                                modifier = Modifier.fillMaxSize()
                            )
                            Box(
                                modifier = Modifier
                                    .fillMaxSize()
                                    .background(
                                        Brush.verticalGradient(
                                            listOf(
                                                CinemaPalette.Bg.copy(alpha = 0.45f),
                                                CinemaPalette.Bg.copy(alpha = 0.25f),
                                                CinemaPalette.Bg
                                            )
                                        )
                                    )
                            )

                            IconButton(
                                onClick = onBack,
                                modifier = Modifier
                                    .statusBarsPadding()
                                    .padding(12.dp)
                                    .background(CinemaPalette.Bg.copy(alpha = 0.7f), CircleShape)
                                    .testTag("detail_back_button")
                            ) {
                                Icon(
                                    imageVector = Icons.AutoMirrored.Rounded.ArrowBack,
                                    contentDescription = stringResource(R.string.cd_back),
                                    tint = CinemaPalette.Ink
                                )
                            }

                            Column(
                                modifier = Modifier
                                    .align(Alignment.BottomStart)
                                    .padding(horizontal = 20.dp, vertical = 12.dp),
                                verticalArrangement = Arrangement.spacedBy(6.dp)
                            ) {
                                Text(
                                    text = detail.title,
                                    style = MaterialTheme.typography.headlineMedium,
                                    color = CinemaPalette.Ink
                                )
                                val metaLine = listOfNotNull(
                                    detail.year.takeIf { it.isNotBlank() },
                                    detail.runtimeLabel.takeIf { it.isNotBlank() },
                                    if (detail.episodes.isNotEmpty()) "${detail.episodes.size} Episodes" else null
                                ).joinToString(" • ")
                                if (metaLine.isNotBlank()) {
                                    Text(
                                        text = metaLine,
                                        style = MaterialTheme.typography.labelLarge,
                                        color = CinemaPalette.Accent
                                    )
                                }
                            }
                        }
                    }

                    item {
                        Column(
                            modifier = Modifier
                                .fillMaxWidth()
                                .widthIn(max = 720.dp)
                                .padding(horizontal = 20.dp),
                            verticalArrangement = Arrangement.spacedBy(16.dp)
                        ) {
                            if (detail.genres.isNotEmpty()) {
                                FlowRow(
                                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                                    verticalArrangement = Arrangement.spacedBy(8.dp)
                                ) {
                                    detail.genres.forEach { genre ->
                                        Surface(
                                            color = CinemaPalette.Raised,
                                            shape = RoundedCornerShape(8.dp)
                                        ) {
                                            Text(
                                                text = genre,
                                                style = MaterialTheme.typography.labelSmall,
                                                color = CinemaPalette.Muted,
                                                modifier = Modifier.padding(horizontal = 10.dp, vertical = 5.dp)
                                            )
                                        }
                                    }
                                }
                            }

                            Text(
                                text = detail.description,
                                style = MaterialTheme.typography.bodyLarge,
                                color = CinemaPalette.Muted
                            )

                            if (detail.episodes.isEmpty() && detail.primaryStreams.size > 1) {
                                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                                    Text(
                                        text = "Stream Quality",
                                        style = MaterialTheme.typography.titleSmall,
                                        color = CinemaPalette.Ink
                                    )
                                    FlowRow(
                                        horizontalArrangement = Arrangement.spacedBy(8.dp),
                                        verticalArrangement = Arrangement.spacedBy(8.dp)
                                    ) {
                                        detail.primaryStreams.forEach { stream ->
                                            val label = buildString {
                                                append(stream.qualityLabel)
                                                if (stream.sizeBytes > 0L) {
                                                    append(" (${HlsManifestParser.formatBytes(stream.sizeBytes)})")
                                                }
                                            }
                                            FilterChip(
                                                selected = selectedVariant == stream,
                                                onClick = { selectedVariant = stream },
                                                label = { Text(label) },
                                                colors = FilterChipDefaults.filterChipColors(
                                                    selectedContainerColor = CinemaPalette.AccentContainer,
                                                    selectedLabelColor = CinemaPalette.Accent
                                                )
                                            )
                                        }
                                    }
                                }
                            }

                            val activeStream = selectedVariant ?: detail.episodes.firstOrNull()
                            if (activeStream != null) {
                                Row(
                                    modifier = Modifier.fillMaxWidth(),
                                    horizontalArrangement = Arrangement.spacedBy(12.dp)
                                ) {
                                    Button(
                                        onClick = {
                                            if (detail.episodes.isNotEmpty()) {
                                                onPlayStream(
                                                    detail.episodes.first().url,
                                                    detail.episodes.first().displayTitle,
                                                    detail.episodes,
                                                    0
                                                )
                                            } else {
                                                onPlayStream(activeStream.url, detail.title, emptyList(), 0)
                                            }
                                        },
                                        colors = ButtonDefaults.buttonColors(
                                            containerColor = CinemaPalette.Accent,
                                            contentColor = CinemaPalette.OnAccent
                                        ),
                                        modifier = Modifier
                                            .weight(1.3f)
                                            .height(50.dp)
                                            .testTag("detail_play_button")
                                    ) {
                                        Icon(Icons.Rounded.PlayArrow, contentDescription = null)
                                        Spacer(Modifier.width(6.dp))
                                        Text(if (detail.episodes.isNotEmpty()) "Play Ep 1" else "Play Now")
                                    }

                                    OutlinedButton(
                                        onClick = {
                                            onDownloadStream(
                                                activeStream.url,
                                                if (detail.episodes.isNotEmpty()) activeStream.displayTitle else detail.title,
                                                if (detail.episodes.isNotEmpty()) detail.title else "",
                                                activeStream.episodeLabel
                                            )
                                        },
                                        modifier = Modifier
                                            .weight(1f)
                                            .height(50.dp)
                                            .testTag("detail_download_button")
                                    ) {
                                        Icon(
                                            Icons.Rounded.Download,
                                            contentDescription = null,
                                            tint = CinemaPalette.Accent
                                        )
                                        Spacer(Modifier.width(6.dp))
                                        Text("Save Offline", color = CinemaPalette.Ink)
                                    }
                                }
                            } else {
                                Text(
                                    text = "No playable MP4 streams available for this item.",
                                    style = MaterialTheme.typography.bodyMedium,
                                    color = CinemaPalette.Error
                                )
                            }

                            if (detail.episodes.isNotEmpty()) {
                                Text(
                                    text = "Episodes (${detail.episodes.size})",
                                    style = MaterialTheme.typography.titleLarge,
                                    color = CinemaPalette.Ink,
                                    modifier = Modifier.padding(top = 8.dp)
                                )
                            }
                        }
                    }

                    if (detail.episodes.isNotEmpty()) {
                        itemsIndexed(detail.episodes, key = { idx, ep -> "${ep.name}_$idx" }) { index, ep ->
                            Surface(
                                color = CinemaPalette.Surface,
                                shape = RoundedCornerShape(14.dp),
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .padding(horizontal = 20.dp, vertical = 5.dp)
                                    .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(14.dp))
                                    .clickable {
                                        onPlayStream(ep.url, ep.displayTitle, detail.episodes, index)
                                    }
                            ) {
                                Row(
                                    modifier = Modifier.padding(horizontal = 14.dp, vertical = 12.dp),
                                    verticalAlignment = Alignment.CenterVertically,
                                    horizontalArrangement = Arrangement.spacedBy(12.dp)
                                ) {
                                    Box(
                                        modifier = Modifier
                                            .size(36.dp)
                                            .clip(CircleShape)
                                            .background(CinemaPalette.AccentContainer),
                                        contentAlignment = Alignment.Center
                                    ) {
                                        Icon(
                                            imageVector = Icons.Rounded.PlayArrow,
                                            contentDescription = null,
                                            tint = CinemaPalette.Accent
                                        )
                                    }

                                    Column(modifier = Modifier.weight(1f)) {
                                        Text(
                                            text = ep.displayTitle,
                                            style = MaterialTheme.typography.titleSmall,
                                            color = CinemaPalette.Ink,
                                            maxLines = 1,
                                            overflow = TextOverflow.Ellipsis
                                        )
                                        val epMeta = listOfNotNull(
                                            ep.episodeLabel.takeIf { it.isNotBlank() },
                                            ep.qualityLabel,
                                            if (ep.durationSeconds > 0) formatTimeSeconds(ep.durationSeconds) else null,
                                            if (ep.sizeBytes > 0) HlsManifestParser.formatBytes(ep.sizeBytes) else null
                                        ).joinToString(" • ")
                                        Text(
                                            text = epMeta,
                                            style = MaterialTheme.typography.bodySmall,
                                            color = CinemaPalette.Muted
                                        )
                                    }

                                    IconButton(
                                        onClick = {
                                            onDownloadStream(
                                                ep.url,
                                                ep.displayTitle,
                                                detail.title,
                                                ep.episodeLabel.ifBlank { "Ep ${index + 1}" }
                                            )
                                        }
                                    ) {
                                        Icon(
                                            imageVector = Icons.Rounded.Download,
                                            contentDescription = stringResource(R.string.cd_download_stream),
                                            tint = CinemaPalette.Accent
                                        )
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
