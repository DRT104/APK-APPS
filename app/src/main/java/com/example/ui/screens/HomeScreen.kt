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
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Download
import androidx.compose.material.icons.rounded.DownloadForOffline
import androidx.compose.material.icons.rounded.Movie
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.rounded.Refresh
import androidx.compose.material.icons.rounded.Search
import androidx.compose.material.icons.rounded.WifiOff
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.pulltorefresh.PullToRefreshBox
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import coil.compose.AsyncImage
import coil.compose.rememberAsyncImagePainter
import com.example.R
import com.example.model.CinemaSection
import com.example.model.CinemaTitle
import com.example.model.DownloadItem
import com.example.model.DownloadStatus
import com.example.ui.HomeUiState
import com.example.ui.theme.CinemaPalette
import java.io.File

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HomeScreen(
    state: HomeUiState,
    offlineItems: List<DownloadItem>,
    onRefresh: () -> Unit,
    onOpenSearch: () -> Unit,
    onOpenOffline: () -> Unit,
    onSelectTitle: (CinemaTitle) -> Unit,
    onQuickPlayFeatured: (CinemaTitle) -> Unit,
    onQuickDownloadFeatured: (CinemaTitle) -> Unit,
    onPlayOfflineItem: (DownloadItem) -> Unit
) {
    val completedOffline = offlineItems.filter { it.status == DownloadStatus.COMPLETED }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(CinemaPalette.Bg)
            .statusBarsPadding()
    ) {
        // Native Cinema Header Bar
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 16.dp, vertical = 10.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Image(
                painter = painterResource(id = R.drawable.drt_logo),
                contentDescription = stringResource(R.string.cd_drt_logo),
                modifier = Modifier.size(34.dp)
            )
            Spacer(modifier = Modifier.width(10.dp))
            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = "DRT CINEMA",
                    style = MaterialTheme.typography.titleLarge,
                    color = CinemaPalette.Ink,
                    fontWeight = FontWeight.Bold
                )
                Text(
                    text = "Stream & Save Offline",
                    style = MaterialTheme.typography.labelSmall,
                    color = CinemaPalette.Accent
                )
            }
            IconButton(
                onClick = onOpenSearch,
                modifier = Modifier.testTag("home_search_button")
            ) {
                Icon(
                    imageVector = Icons.Rounded.Search,
                    contentDescription = stringResource(R.string.cd_search),
                    tint = CinemaPalette.Ink
                )
            }
            IconButton(
                onClick = onRefresh,
                modifier = Modifier.testTag("home_refresh_button")
            ) {
                Icon(
                    imageVector = Icons.Rounded.Refresh,
                    contentDescription = stringResource(R.string.cd_reload),
                    tint = CinemaPalette.Ink
                )
            }
        }

        when (state) {
            is HomeUiState.Loading -> {
                Box(
                    modifier = Modifier.fillMaxSize(),
                    contentAlignment = Alignment.Center
                ) {
                    Column(
                        horizontalAlignment = Alignment.CenterHorizontally,
                        verticalArrangement = Arrangement.spacedBy(12.dp)
                    ) {
                        CircularProgressIndicator(color = CinemaPalette.Accent)
                        Text(
                            text = "Loading cinema catalog...",
                            style = MaterialTheme.typography.bodyMedium,
                            color = CinemaPalette.Muted
                        )
                    }
                }
            }

            is HomeUiState.Error -> {
                Box(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(24.dp),
                    contentAlignment = Alignment.Center
                ) {
                    Surface(
                        color = CinemaPalette.Surface,
                        shape = RoundedCornerShape(22.dp),
                        modifier = Modifier
                            .widthIn(max = 440.dp)
                            .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(22.dp))
                    ) {
                        Column(
                            modifier = Modifier.padding(24.dp),
                            horizontalAlignment = Alignment.CenterHorizontally,
                            verticalArrangement = Arrangement.spacedBy(12.dp)
                        ) {
                            Icon(
                                imageVector = Icons.Rounded.WifiOff,
                                contentDescription = null,
                                tint = CinemaPalette.Warning,
                                modifier = Modifier.size(40.dp)
                            )
                            Text(
                                text = "Catalog Unavailable",
                                style = MaterialTheme.typography.titleLarge,
                                textAlign = TextAlign.Center
                            )
                            Text(
                                text = state.message,
                                style = MaterialTheme.typography.bodyMedium,
                                color = CinemaPalette.Muted,
                                textAlign = TextAlign.Center
                            )
                            Button(
                                onClick = onRefresh,
                                colors = ButtonDefaults.buttonColors(
                                    containerColor = CinemaPalette.Accent,
                                    contentColor = CinemaPalette.OnAccent
                                ),
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Text("Retry")
                            }
                            OutlinedButton(
                                onClick = onOpenOffline,
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Icon(
                                    imageVector = Icons.Rounded.DownloadForOffline,
                                    contentDescription = null,
                                    modifier = Modifier.size(18.dp)
                                )
                                Spacer(modifier = Modifier.width(8.dp))
                                Text(stringResource(R.string.startup_watch_offline))
                            }
                        }
                    }
                }
            }

            is HomeUiState.Success -> {
                PullToRefreshBox(
                    isRefreshing = state.isRefreshing,
                    onRefresh = onRefresh,
                    modifier = Modifier.fillMaxSize()
                ) {
                    LazyColumn(
                        contentPadding = PaddingValues(bottom = 24.dp),
                        verticalArrangement = Arrangement.spacedBy(22.dp),
                        modifier = Modifier.fillMaxSize()
                    ) {
                        state.featured?.let { hero ->
                            item(key = "hero_${hero.identifier}") {
                                FeaturedHeroBanner(
                                    title = hero,
                                    onClick = { onSelectTitle(hero) },
                                    onPlay = { onQuickPlayFeatured(hero) },
                                    onDownload = { onQuickDownloadFeatured(hero) }
                                )
                            }
                        }

                        if (completedOffline.isNotEmpty()) {
                            item(key = "continue_offline") {
                                ContinueOfflineSection(
                                    items = completedOffline.take(10),
                                    onPlay = onPlayOfflineItem,
                                    onViewAll = onOpenOffline
                                )
                            }
                        }

                        items(state.sections, key = { it.title }) { section ->
                            CatalogCarouselSection(
                                section = section,
                                onSelectTitle = onSelectTitle
                            )
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun FeaturedHeroBanner(
    title: CinemaTitle,
    onClick: () -> Unit,
    onPlay: () -> Unit,
    onDownload: () -> Unit
) {
    Box(
        modifier = Modifier
            .fillMaxWidth()
            .padding(horizontal = 16.dp)
            .height(270.dp)
            .clip(RoundedCornerShape(22.dp))
            .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(22.dp))
            .clickable { onClick() }
            .testTag("home_featured_hero")
    ) {
        AsyncImage(
            model = title.posterUrl,
            contentDescription = title.title,
            contentScale = ContentScale.Crop,
            modifier = Modifier.fillMaxSize()
        )

        Box(
            modifier = Modifier
                .fillMaxSize()
                .background(
                    Brush.verticalGradient(
                        colors = listOf(
                            CinemaPalette.Bg.copy(alpha = 0.15f),
                            CinemaPalette.Bg.copy(alpha = 0.55f),
                            CinemaPalette.Bg.copy(alpha = 0.96f)
                        )
                    )
                )
        )

        Column(
            modifier = Modifier
                .align(Alignment.BottomStart)
                .padding(18.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            Row(
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Surface(
                    color = CinemaPalette.AccentContainer,
                    shape = RoundedCornerShape(8.dp)
                ) {
                    Text(
                        text = "FEATURED",
                        style = MaterialTheme.typography.labelSmall,
                        color = CinemaPalette.Accent,
                        modifier = Modifier.padding(horizontal = 8.dp, vertical = 4.dp)
                    )
                }
                if (title.year.isNotBlank()) {
                    Surface(
                        color = CinemaPalette.Raised.copy(alpha = 0.9f),
                        shape = RoundedCornerShape(8.dp)
                    ) {
                        Text(
                            text = title.year,
                            style = MaterialTheme.typography.labelSmall,
                            color = CinemaPalette.Ink,
                            modifier = Modifier.padding(horizontal = 8.dp, vertical = 4.dp)
                        )
                    }
                }
            }

            Text(
                text = title.title,
                style = MaterialTheme.typography.headlineSmall,
                color = CinemaPalette.Ink,
                maxLines = 2,
                overflow = TextOverflow.Ellipsis
            )

            if (title.description.isNotBlank()) {
                Text(
                    text = title.description,
                    style = MaterialTheme.typography.bodySmall,
                    color = CinemaPalette.Muted,
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis
                )
            }

            Row(
                horizontalArrangement = Arrangement.spacedBy(10.dp),
                modifier = Modifier.padding(top = 4.dp)
            ) {
                Button(
                    onClick = onPlay,
                    colors = ButtonDefaults.buttonColors(
                        containerColor = CinemaPalette.Accent,
                        contentColor = CinemaPalette.OnAccent
                    ),
                    modifier = Modifier.testTag("hero_play_button")
                ) {
                    Icon(
                        imageVector = Icons.Rounded.PlayArrow,
                        contentDescription = null,
                        modifier = Modifier.size(18.dp)
                    )
                    Spacer(modifier = Modifier.width(6.dp))
                    Text("Play Now")
                }

                OutlinedButton(
                    onClick = onDownload,
                    modifier = Modifier.testTag("hero_download_button")
                ) {
                    Icon(
                        imageVector = Icons.Rounded.Download,
                        contentDescription = null,
                        tint = CinemaPalette.Ink,
                        modifier = Modifier.size(18.dp)
                    )
                    Spacer(modifier = Modifier.width(6.dp))
                    Text("Download", color = CinemaPalette.Ink)
                }
            }
        }
    }
}

@Composable
private fun ContinueOfflineSection(
    items: List<DownloadItem>,
    onPlay: (DownloadItem) -> Unit,
    onViewAll: () -> Unit
) {
    Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 16.dp),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            Text(
                text = "Offline Library Ready",
                style = MaterialTheme.typography.titleMedium,
                color = CinemaPalette.Ink
            )
            Text(
                text = "See all",
                style = MaterialTheme.typography.labelLarge,
                color = CinemaPalette.Accent,
                modifier = Modifier
                    .clip(RoundedCornerShape(8.dp))
                    .clickable { onViewAll() }
                    .padding(horizontal = 8.dp, vertical = 4.dp)
            )
        }

        LazyRow(
            contentPadding = PaddingValues(horizontal = 16.dp),
            horizontalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            items(items, key = { it.id }) { item ->
                Surface(
                    color = CinemaPalette.Surface,
                    shape = RoundedCornerShape(14.dp),
                    modifier = Modifier
                        .width(190.dp)
                        .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(14.dp))
                        .clickable { onPlay(item) }
                ) {
                    Column {
                        Box(
                            modifier = Modifier
                                .fillMaxWidth()
                                .height(106.dp)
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
                            Box(
                                modifier = Modifier
                                    .size(36.dp)
                                    .clip(RoundedCornerShape(18.dp))
                                    .background(CinemaPalette.Bg.copy(alpha = 0.8f)),
                                contentAlignment = Alignment.Center
                            ) {
                                Icon(
                                    imageVector = Icons.Rounded.PlayArrow,
                                    contentDescription = stringResource(R.string.cd_play_pause),
                                    tint = CinemaPalette.Accent
                                )
                            }
                        }

                        if (item.durationMs > 0L && item.lastPositionMs > 0L) {
                            LinearProgressIndicator(
                                progress = { (item.lastPositionMs.toFloat() / item.durationMs.toFloat()).coerceIn(0f, 1f) },
                                color = CinemaPalette.Accent,
                                trackColor = CinemaPalette.Raised,
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .height(3.dp)
                            )
                        }

                        Column(modifier = Modifier.padding(10.dp)) {
                            Text(
                                text = item.title,
                                style = MaterialTheme.typography.titleSmall,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis
                            )
                            Text(
                                text = item.qualityLabel,
                                style = MaterialTheme.typography.labelSmall,
                                color = CinemaPalette.Muted
                            )
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun CatalogCarouselSection(
    section: CinemaSection,
    onSelectTitle: (CinemaTitle) -> Unit
) {
    Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Text(
            text = section.title,
            style = MaterialTheme.typography.titleMedium,
            color = CinemaPalette.Ink,
            modifier = Modifier.padding(horizontal = 16.dp)
        )

        LazyRow(
            contentPadding = PaddingValues(horizontal = 16.dp),
            horizontalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            items(section.items, key = { "${section.title}_${it.identifier}" }) { item ->
                CinemaPosterCard(
                    item = item,
                    onClick = { onSelectTitle(item) },
                    modifier = Modifier.width(134.dp)
                )
            }
        }
    }
}

@Composable
fun CinemaPosterCard(
    item: CinemaTitle,
    onClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    Column(
        modifier = modifier
            .clip(RoundedCornerShape(14.dp))
            .clickable { onClick() }
            .testTag("poster_card_${item.identifier}"),
        verticalArrangement = Arrangement.spacedBy(6.dp)
    ) {
        Box(
            modifier = Modifier
                .fillMaxWidth()
                .aspectRatio(0.68f)
                .clip(RoundedCornerShape(14.dp))
                .background(CinemaPalette.Raised)
                .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(14.dp))
        ) {
            AsyncImage(
                model = item.posterUrl,
                contentDescription = item.title,
                contentScale = ContentScale.Crop,
                modifier = Modifier.fillMaxSize()
            )
            if (item.year.isNotBlank()) {
                Surface(
                    color = CinemaPalette.Bg.copy(alpha = 0.85f),
                    shape = RoundedCornerShape(6.dp),
                    modifier = Modifier
                        .align(Alignment.TopEnd)
                        .padding(6.dp)
                ) {
                    Text(
                        text = item.year,
                        style = MaterialTheme.typography.labelSmall,
                        color = CinemaPalette.Accent,
                        modifier = Modifier.padding(horizontal = 6.dp, vertical = 2.dp)
                    )
                }
            }
        }
        Text(
            text = item.title,
            style = MaterialTheme.typography.bodyMedium,
            color = CinemaPalette.Ink,
            fontWeight = FontWeight.Medium,
            maxLines = 2,
            overflow = TextOverflow.Ellipsis
        )
    }
}
