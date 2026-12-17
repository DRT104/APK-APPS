package com.example.ui.screens

import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.ArrowBack
import androidx.compose.material.icons.rounded.Add
import androidx.compose.material.icons.rounded.DeleteOutline
import androidx.compose.material.icons.rounded.DownloadForOffline
import androidx.compose.material.icons.rounded.ExpandLess
import androidx.compose.material.icons.rounded.ExpandMore
import androidx.compose.material.icons.rounded.Folder
import androidx.compose.material.icons.rounded.Movie
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.rounded.Refresh
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.CenterAlignedTopAppBar
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FloatingActionButton
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.PrimaryTabRow
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Surface
import androidx.compose.material3.Tab
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateMapOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import coil.compose.rememberAsyncImagePainter
import com.example.R
import com.example.download.HlsManifestParser
import com.example.model.DownloadItem
import com.example.model.DownloadStatus
import com.example.ui.components.TransferRing
import com.example.ui.components.formatTimeMs
import com.example.ui.theme.CinemaPalette
import java.io.File

private enum class OfflineTab(val labelRes: Int) {
    ALL(R.string.offline_tab_all),
    MOVIES(R.string.offline_tab_movies),
    SERIES(R.string.offline_tab_series),
    ACTIVE(R.string.offline_tab_active)
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun OfflineLibraryScreen(
    downloads: List<DownloadItem>,
    totalStorageBytes: Long,
    onBack: (() -> Unit)? = null,
    onPlayItem: (DownloadItem) -> Unit,
    onPauseItem: (String) -> Unit,
    onResumeItem: (String) -> Unit,
    onDeleteItem: (String) -> Unit,
    onDeleteSeries: (String) -> Unit,
    onAddStreamUrl: (url: String, title: String) -> Unit
) {
    var selectedTabIndex by remember { mutableIntStateOf(0) }
    val tabs = OfflineTab.entries
    val selectedTab = tabs[selectedTabIndex]

    val expandedSeries = remember { mutableStateMapOf<String, Boolean>() }
    var addDialogOpen by remember { mutableStateOf(false) }
    var urlInput by remember { mutableStateOf("") }
    var titleInput by remember { mutableStateOf("") }
    var confirmDeleteSeries by remember { mutableStateOf<String?>(null) }

    val filtered = remember(downloads, selectedTab) {
        when (selectedTab) {
            OfflineTab.ALL -> downloads
            OfflineTab.MOVIES -> downloads.filter { !it.isSeriesEpisode }
            OfflineTab.SERIES -> downloads.filter { it.isSeriesEpisode }
            OfflineTab.ACTIVE -> downloads.filter {
                it.status == DownloadStatus.DOWNLOADING ||
                    it.status == DownloadStatus.QUEUED ||
                    it.status == DownloadStatus.PAUSED ||
                    it.status == DownloadStatus.FAILED
            }
        }
    }

    val moviesList = remember(filtered) { filtered.filter { !it.isSeriesEpisode } }
    val seriesGroups = remember(filtered) {
        filtered.filter { it.isSeriesEpisode }.groupBy { it.seriesTitle }
    }

    Scaffold(
        containerColor = CinemaPalette.Bg,
        topBar = {
            CenterAlignedTopAppBar(
                title = {
                    Column(horizontalAlignment = Alignment.CenterHorizontally) {
                        Text(
                            text = stringResource(R.string.offline_title),
                            style = MaterialTheme.typography.titleLarge
                        )
                        Text(
                            text = "${downloads.size} items • ${HlsManifestParser.formatBytes(totalStorageBytes)} used",
                            style = MaterialTheme.typography.labelSmall,
                            color = CinemaPalette.Muted
                        )
                    }
                },
                navigationIcon = {
                    if (onBack != null) {
                        IconButton(
                            onClick = onBack,
                            modifier = Modifier.testTag("offline_back_button")
                        ) {
                            Icon(
                                imageVector = Icons.AutoMirrored.Rounded.ArrowBack,
                                contentDescription = stringResource(R.string.cd_back),
                                tint = CinemaPalette.Ink
                            )
                        }
                    }
                },
                colors = TopAppBarDefaults.centerAlignedTopAppBarColors(
                    containerColor = CinemaPalette.Surface,
                    titleContentColor = CinemaPalette.Ink
                )
            )
        },
        floatingActionButton = {
            FloatingActionButton(
                onClick = { addDialogOpen = true },
                containerColor = CinemaPalette.Accent,
                contentColor = CinemaPalette.OnAccent,
                modifier = Modifier.testTag("offline_add_url_fab")
            ) {
                Icon(
                    imageVector = Icons.Rounded.Add,
                    contentDescription = stringResource(R.string.offline_add_url)
                )
            }
        }
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
        ) {
            PrimaryTabRow(
                selectedTabIndex = selectedTabIndex,
                containerColor = CinemaPalette.Surface,
                contentColor = CinemaPalette.Accent
            ) {
                tabs.forEachIndexed { index, tab ->
                    Tab(
                        selected = selectedTabIndex == index,
                        onClick = { selectedTabIndex = index },
                        text = { Text(stringResource(tab.labelRes)) }
                    )
                }
            }

            if (filtered.isEmpty()) {
                Box(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(24.dp),
                    contentAlignment = Alignment.Center
                ) {
                    Column(
                        horizontalAlignment = Alignment.CenterHorizontally,
                        verticalArrangement = Arrangement.spacedBy(12.dp),
                        modifier = Modifier.widthIn(max = 420.dp)
                    ) {
                        Icon(
                            imageVector = Icons.Rounded.DownloadForOffline,
                            contentDescription = null,
                            tint = CinemaPalette.Accent,
                            modifier = Modifier.size(56.dp)
                        )
                        Text(
                            text = stringResource(R.string.offline_empty_title),
                            style = MaterialTheme.typography.titleLarge,
                            textAlign = TextAlign.Center
                        )
                        Text(
                            text = stringResource(R.string.offline_empty_subtitle),
                            style = MaterialTheme.typography.bodyMedium,
                            color = CinemaPalette.Muted,
                            textAlign = TextAlign.Center
                        )
                    }
                }
            } else {
                LazyColumn(
                    contentPadding = PaddingValues(16.dp),
                    verticalArrangement = Arrangement.spacedBy(12.dp),
                    modifier = Modifier
                        .fillMaxSize()
                        .widthIn(max = 720.dp)
                        .align(Alignment.CenterHorizontally)
                ) {
                    seriesGroups.forEach { (seriesName, episodes) ->
                        val isExpanded = expandedSeries[seriesName] ?: true
                        item(key = "series_$seriesName") {
                            SeriesGroupHeader(
                                seriesName = seriesName,
                                episodeCount = episodes.size,
                                expanded = isExpanded,
                                onToggleExpand = { expandedSeries[seriesName] = !isExpanded },
                                onDeleteSeries = { confirmDeleteSeries = seriesName }
                            )
                        }
                        if (isExpanded) {
                            items(episodes, key = { it.id }) { ep ->
                                DownloadRowCard(
                                    item = ep,
                                    onPlay = { onPlayItem(ep) },
                                    onPause = { onPauseItem(ep.id) },
                                    onResume = { onResumeItem(ep.id) },
                                    onDelete = { onDeleteItem(ep.id) }
                                )
                            }
                        }
                    }

                    items(moviesList, key = { it.id }) { item ->
                        DownloadRowCard(
                            item = item,
                            onPlay = { onPlayItem(item) },
                            onPause = { onPauseItem(item.id) },
                            onResume = { onResumeItem(item.id) },
                            onDelete = { onDeleteItem(item.id) }
                        )
                    }
                }
            }
        }
    }

    if (addDialogOpen) {
        AlertDialog(
            onDismissRequest = { addDialogOpen = false },
            containerColor = CinemaPalette.Surface,
            titleContentColor = CinemaPalette.Ink,
            title = { Text(stringResource(R.string.offline_add_url)) },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    OutlinedTextField(
                        value = titleInput,
                        onValueChange = { titleInput = it },
                        label = { Text("Title (optional)") },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    OutlinedTextField(
                        value = urlInput,
                        onValueChange = { urlInput = it },
                        label = { Text("Direct .mp4/.webm or .m3u8 URL") },
                        placeholder = { Text("https://...") },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                }
            },
            confirmButton = {
                Button(
                    onClick = {
                        val u = urlInput.trim()
                        if (u.startsWith("http://") || u.startsWith("https://")) {
                            onAddStreamUrl(u, titleInput.trim())
                            urlInput = ""
                            titleInput = ""
                            addDialogOpen = false
                        }
                    },
                    colors = ButtonDefaults.buttonColors(
                        containerColor = CinemaPalette.Accent,
                        contentColor = CinemaPalette.OnAccent
                    )
                ) {
                    Text("Inspect")
                }
            },
            dismissButton = {
                TextButton(onClick = { addDialogOpen = false }) {
                    Text("Cancel")
                }
            }
        )
    }

    confirmDeleteSeries?.let { seriesToDelete ->
        AlertDialog(
            onDismissRequest = { confirmDeleteSeries = null },
            containerColor = CinemaPalette.Surface,
            title = { Text("Remove Series?") },
            text = { Text("Delete all downloaded episodes for \"$seriesToDelete\"?") },
            confirmButton = {
                TextButton(
                    onClick = {
                        onDeleteSeries(seriesToDelete)
                        confirmDeleteSeries = null
                    }
                ) {
                    Text("Delete", color = CinemaPalette.Error)
                }
            },
            dismissButton = {
                TextButton(onClick = { confirmDeleteSeries = null }) {
                    Text("Cancel")
                }
            }
        )
    }
}

@Composable
private fun SeriesGroupHeader(
    seriesName: String,
    episodeCount: Int,
    expanded: Boolean,
    onToggleExpand: () -> Unit,
    onDeleteSeries: () -> Unit
) {
    Surface(
        color = CinemaPalette.Raised,
        shape = RoundedCornerShape(14.dp),
        modifier = Modifier
            .fillMaxWidth()
            .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(14.dp))
            .clickable { onToggleExpand() }
    ) {
        Row(
            modifier = Modifier.padding(horizontal = 14.dp, vertical = 10.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Icon(
                imageVector = Icons.Rounded.Folder,
                contentDescription = null,
                tint = CinemaPalette.Accent
            )
            Spacer(modifier = Modifier.width(10.dp))
            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = seriesName,
                    style = MaterialTheme.typography.titleMedium,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )
                Text(
                    text = "$episodeCount episode(s)",
                    style = MaterialTheme.typography.bodySmall,
                    color = CinemaPalette.Muted
                )
            }
            IconButton(onClick = onDeleteSeries) {
                Icon(
                    imageVector = Icons.Rounded.DeleteOutline,
                    contentDescription = stringResource(R.string.cd_delete_download),
                    tint = CinemaPalette.Muted
                )
            }
            Icon(
                imageVector = if (expanded) Icons.Rounded.ExpandLess else Icons.Rounded.ExpandMore,
                contentDescription = null,
                tint = CinemaPalette.Ink
            )
        }
    }
}

@Composable
private fun DownloadRowCard(
    item: DownloadItem,
    onPlay: () -> Unit,
    onPause: () -> Unit,
    onResume: () -> Unit,
    onDelete: () -> Unit
) {
    val isPlayable = item.status == DownloadStatus.COMPLETED

    Surface(
        color = CinemaPalette.Surface,
        shape = RoundedCornerShape(16.dp),
        modifier = Modifier
            .fillMaxWidth()
            .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(16.dp))
            .clickable(enabled = isPlayable) { onPlay() }
            .testTag("download_item_card_${item.id}")
    ) {
        Row(
            modifier = Modifier.padding(12.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            // Poster / Frame thumbnail
            Box(
                modifier = Modifier
                    .width(96.dp)
                    .height(62.dp)
                    .clip(RoundedCornerShape(10.dp))
                    .background(CinemaPalette.Raised),
                contentAlignment = Alignment.Center
            ) {
                if (item.posterPath.isNotBlank() && File(item.posterPath).exists()) {
                    Image(
                        painter = rememberAsyncImagePainter(File(item.posterPath)),
                        contentDescription = item.title,
                        contentScale = ContentScale.Crop,
                        modifier = Modifier.fillMaxSize()
                    )
                } else {
                    Icon(
                        imageVector = Icons.Rounded.Movie,
                        contentDescription = null,
                        tint = CinemaPalette.Muted
                    )
                }

                if (isPlayable) {
                    Box(
                        modifier = Modifier
                            .size(30.dp)
                            .clip(RoundedCornerShape(15.dp))
                            .background(CinemaPalette.Bg.copy(alpha = 0.78f)),
                        contentAlignment = Alignment.Center
                    ) {
                        Icon(
                            imageVector = Icons.Rounded.PlayArrow,
                            contentDescription = stringResource(R.string.cd_play_pause),
                            tint = CinemaPalette.Accent,
                            modifier = Modifier.size(20.dp)
                        )
                    }
                }
            }

            Column(
                modifier = Modifier.weight(1f),
                verticalArrangement = Arrangement.spacedBy(4.dp)
            ) {
                val displayTitle = if (item.episodeLabel.isNotBlank()) {
                    "${item.episodeLabel} • ${item.title}"
                } else {
                    item.title
                }
                Text(
                    text = displayTitle,
                    style = MaterialTheme.typography.titleSmall,
                    color = CinemaPalette.Ink,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )

                val metaParts = buildList {
                    add(item.qualityLabel)
                    if (item.totalBytes > 0L) add(HlsManifestParser.formatBytes(item.totalBytes))
                    else if (item.downloadedBytes > 0L) add(HlsManifestParser.formatBytes(item.downloadedBytes))
                    if (item.durationMs > 0L) add(formatTimeMs(item.durationMs))
                }
                Text(
                    text = metaParts.joinToString(" • "),
                    style = MaterialTheme.typography.bodySmall,
                    color = CinemaPalette.Muted,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis
                )

                if (item.status == DownloadStatus.DOWNLOADING || item.status == DownloadStatus.QUEUED) {
                    LinearProgressIndicator(
                        progress = { item.progressFraction },
                        color = CinemaPalette.Accent,
                        trackColor = CinemaPalette.Raised,
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(4.dp)
                            .clip(RoundedCornerShape(2.dp))
                    )
                } else if (item.status == DownloadStatus.COMPLETED && item.lastPositionMs > 0L && item.durationMs > 0L) {
                    LinearProgressIndicator(
                        progress = { (item.lastPositionMs.toFloat() / item.durationMs.toFloat()).coerceIn(0f, 1f) },
                        color = CinemaPalette.Done,
                        trackColor = CinemaPalette.Raised,
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(3.dp)
                            .clip(RoundedCornerShape(2.dp))
                    )
                } else if (item.status == DownloadStatus.FAILED && item.errorMessage.isNotBlank()) {
                    Text(
                        text = item.errorMessage,
                        style = MaterialTheme.typography.labelSmall,
                        color = CinemaPalette.Error,
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis
                    )
                }
            }

            TransferRing(
                progress = item.progressFraction,
                status = item.status,
                size = 38.dp
            )

            Row {
                when (item.status) {
                    DownloadStatus.DOWNLOADING, DownloadStatus.QUEUED -> {
                        IconButton(onClick = onPause) {
                            Icon(
                                imageVector = Icons.Rounded.Pause,
                                contentDescription = stringResource(R.string.cd_pause_download),
                                tint = CinemaPalette.Warning
                            )
                        }
                    }
                    DownloadStatus.PAUSED -> {
                        IconButton(onClick = onResume) {
                            Icon(
                                imageVector = Icons.Rounded.PlayArrow,
                                contentDescription = stringResource(R.string.cd_resume_download),
                                tint = CinemaPalette.Accent
                            )
                        }
                    }
                    DownloadStatus.FAILED -> {
                        IconButton(onClick = onResume) {
                            Icon(
                                imageVector = Icons.Rounded.Refresh,
                                contentDescription = stringResource(R.string.cd_retry_download),
                                tint = CinemaPalette.Accent
                            )
                        }
                    }
                    else -> Unit
                }

                IconButton(onClick = onDelete) {
                    Icon(
                        imageVector = Icons.Rounded.DeleteOutline,
                        contentDescription = stringResource(R.string.cd_delete_download),
                        tint = CinemaPalette.Muted
                    )
                }
            }
        }
    }
}
