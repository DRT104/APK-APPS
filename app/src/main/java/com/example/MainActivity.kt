package com.example

import android.Manifest
import android.app.PictureInPictureParams
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.util.Rational
import androidx.activity.ComponentActivity
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.activity.viewModels
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.DownloadForOffline
import androidx.compose.material.icons.outlined.Explore
import androidx.compose.material.icons.outlined.Home
import androidx.compose.material.icons.outlined.Settings
import androidx.compose.material.icons.rounded.DownloadForOffline
import androidx.compose.material.icons.rounded.Explore
import androidx.compose.material.icons.rounded.Home
import androidx.compose.material.icons.rounded.Settings
import androidx.compose.material3.Badge
import androidx.compose.material3.BadgedBox
import androidx.compose.material3.Icon
import androidx.compose.material3.NavigationBar
import androidx.compose.material3.NavigationBarItem
import androidx.compose.material3.NavigationBarItemDefaults
import androidx.compose.material3.NavigationRail
import androidx.compose.material3.NavigationRailItem
import androidx.compose.material3.NavigationRailItemDefaults
import androidx.compose.material3.Scaffold
import androidx.compose.material3.SnackbarHost
import androidx.compose.material3.SnackbarHostState
import androidx.compose.material3.Text
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.core.content.ContextCompat
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.navigation.NavDestination.Companion.hasRoute
import androidx.navigation.NavGraph.Companion.findStartDestination
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.navigation.compose.rememberNavController
import androidx.navigation.toRoute
import com.example.model.CinemaVideoFile
import com.example.model.DownloadStatus
import com.example.model.MediaKind
import com.example.ui.DrtViewModel
import com.example.ui.components.DownloadOptionsSheet
import com.example.ui.components.NightDimOverlay
import com.example.ui.screens.CinemaPlayerScreen
import com.example.ui.screens.HomeScreen
import com.example.ui.screens.OfflineLibraryScreen
import com.example.ui.screens.SearchScreen
import com.example.ui.screens.SettingsScreen
import com.example.ui.screens.StartupScreen
import com.example.ui.screens.TitleDetailScreen
import com.example.ui.theme.CinemaPalette
import com.example.ui.theme.DrtTheme
import kotlinx.serialization.Serializable
import java.io.File

sealed interface DrtRoute {
    @Serializable
    data object Startup : DrtRoute

    @Serializable
    data object Home : DrtRoute

    @Serializable
    data object Search : DrtRoute

    @Serializable
    data object OfflineLibrary : DrtRoute

    @Serializable
    data object Settings : DrtRoute

    @Serializable
    data class TitleDetail(val identifier: String) : DrtRoute

    @Serializable
    data class CinemaPlayer(
        val url: String,
        val title: String,
        val subtitle: String = "",
        val isOffline: Boolean = false,
        val downloadId: String = "",
        val isSeriesEpisode: Boolean = false
    ) : DrtRoute
}

private data class TopTabItem(
    val route: DrtRoute,
    val labelRes: Int,
    val selectedIcon: ImageVector,
    val unselectedIcon: ImageVector
)

class MainActivity : ComponentActivity() {

    private val viewModel: DrtViewModel by viewModels()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()

        val startAtOffline = intent?.action == ACTION_OPEN_OFFLINE

        setContent {
            DrtTheme {
                val navController = rememberNavController()
                val preferences by viewModel.preferences.collectAsStateWithLifecycle()
                val downloads by viewModel.downloads.collectAsStateWithLifecycle()
                val isOnline by viewModel.isOnline.collectAsStateWithLifecycle()
                val homeState by viewModel.homeState.collectAsStateWithLifecycle()
                val searchQuery by viewModel.searchQuery.collectAsStateWithLifecycle()
                val selectedCategory by viewModel.selectedCategory.collectAsStateWithLifecycle()
                val searchState by viewModel.searchState.collectAsStateWithLifecycle()
                val detailState by viewModel.detailState.collectAsStateWithLifecycle()
                val inspectionState by viewModel.inspectionState.collectAsStateWithLifecycle()
                val statusBanner by viewModel.statusBanner.collectAsStateWithLifecycle()

                var onlineEpisodeQueue by remember { mutableStateOf<List<CinemaVideoFile>>(emptyList()) }
                var onlineEpisodeIndex by remember { mutableIntStateOf(0) }

                val snackbarHostState = remember { SnackbarHostState() }

                val notifPermissionLauncher = rememberLauncherForActivityResult(
                    ActivityResultContracts.RequestPermission()
                ) { _ -> }

                fun ensureNotificationPermission() {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                        val granted = ContextCompat.checkSelfPermission(
                            this@MainActivity,
                            Manifest.permission.POST_NOTIFICATIONS
                        ) == PackageManager.PERMISSION_GRANTED
                        if (!granted) {
                            notifPermissionLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
                        }
                    }
                }

                LaunchedEffect(statusBanner) {
                    statusBanner?.let { msg ->
                        snackbarHostState.showSnackbar(msg)
                        viewModel.clearBanner()
                    }
                }

                val activeDownloadCount = remember(downloads) {
                    downloads.count {
                        it.status == DownloadStatus.DOWNLOADING || it.status == DownloadStatus.QUEUED
                    }
                }

                val navBackStackEntry by navController.currentBackStackEntryAsState()
                val currentDestination = navBackStackEntry?.destination

                val topTabs = remember {
                    listOf(
                        TopTabItem(DrtRoute.Home, R.string.nav_home, Icons.Rounded.Home, Icons.Outlined.Home),
                        TopTabItem(DrtRoute.Search, R.string.nav_search, Icons.Rounded.Explore, Icons.Outlined.Explore),
                        TopTabItem(DrtRoute.OfflineLibrary, R.string.nav_downloads, Icons.Rounded.DownloadForOffline, Icons.Outlined.DownloadForOffline),
                        TopTabItem(DrtRoute.Settings, R.string.nav_settings, Icons.Rounded.Settings, Icons.Outlined.Settings)
                    )
                }

                val showPrimaryNav = currentDestination?.let { dest ->
                    dest.hasRoute<DrtRoute.Home>() ||
                        dest.hasRoute<DrtRoute.Search>() ||
                        dest.hasRoute<DrtRoute.OfflineLibrary>() ||
                        dest.hasRoute<DrtRoute.Settings>()
                } ?: false

                fun navigateToTab(route: DrtRoute) {
                    navController.navigate(route) {
                        popUpTo(navController.graph.findStartDestination().id) {
                            saveState = true
                        }
                        launchSingleTop = true
                        restoreState = true
                    }
                }

                BoxWithConstraints(modifier = Modifier.fillMaxSize()) {
                    val useNavRail = maxWidth >= 600.dp

                    Scaffold(
                        containerColor = CinemaPalette.Bg,
                        contentWindowInsets = WindowInsets(0, 0, 0, 0),
                        snackbarHost = { SnackbarHost(snackbarHostState) },
                        bottomBar = {
                            if (showPrimaryNav && !useNavRail) {
                                NavigationBar(
                                    containerColor = CinemaPalette.Surface,
                                    windowInsets = WindowInsets.navigationBars
                                ) {
                                    topTabs.forEach { tab ->
                                        val selected = when (tab.route) {
                                            DrtRoute.Home -> currentDestination?.hasRoute<DrtRoute.Home>() == true
                                            DrtRoute.Search -> currentDestination?.hasRoute<DrtRoute.Search>() == true
                                            DrtRoute.OfflineLibrary -> currentDestination?.hasRoute<DrtRoute.OfflineLibrary>() == true
                                            DrtRoute.Settings -> currentDestination?.hasRoute<DrtRoute.Settings>() == true
                                            else -> false
                                        }
                                        NavigationBarItem(
                                            selected = selected,
                                            onClick = { navigateToTab(tab.route) },
                                            icon = {
                                                val iconVec = if (selected) tab.selectedIcon else tab.unselectedIcon
                                                if (tab.route is DrtRoute.OfflineLibrary && activeDownloadCount > 0) {
                                                    BadgedBox(
                                                        badge = {
                                                            Badge(containerColor = CinemaPalette.Accent) {
                                                                Text(activeDownloadCount.toString(), color = CinemaPalette.OnAccent)
                                                            }
                                                        }
                                                    ) {
                                                        Icon(iconVec, contentDescription = stringResource(tab.labelRes))
                                                    }
                                                } else {
                                                    Icon(iconVec, contentDescription = stringResource(tab.labelRes))
                                                }
                                            },
                                            label = { Text(stringResource(tab.labelRes)) },
                                            colors = NavigationBarItemDefaults.colors(
                                                selectedIconColor = CinemaPalette.Accent,
                                                selectedTextColor = CinemaPalette.Accent,
                                                indicatorColor = CinemaPalette.AccentContainer,
                                                unselectedIconColor = CinemaPalette.Muted,
                                                unselectedTextColor = CinemaPalette.Muted
                                            )
                                        )
                                    }
                                }
                            }
                        }
                    ) { innerPadding ->
                        Row(
                            modifier = Modifier
                                .fillMaxSize()
                                .padding(innerPadding)
                        ) {
                            if (showPrimaryNav && useNavRail) {
                                NavigationRail(containerColor = CinemaPalette.Surface) {
                                    topTabs.forEach { tab ->
                                        val selected = when (tab.route) {
                                            DrtRoute.Home -> currentDestination?.hasRoute<DrtRoute.Home>() == true
                                            DrtRoute.Search -> currentDestination?.hasRoute<DrtRoute.Search>() == true
                                            DrtRoute.OfflineLibrary -> currentDestination?.hasRoute<DrtRoute.OfflineLibrary>() == true
                                            DrtRoute.Settings -> currentDestination?.hasRoute<DrtRoute.Settings>() == true
                                            else -> false
                                        }
                                        NavigationRailItem(
                                            selected = selected,
                                            onClick = { navigateToTab(tab.route) },
                                            icon = {
                                                val iconVec = if (selected) tab.selectedIcon else tab.unselectedIcon
                                                Icon(iconVec, contentDescription = stringResource(tab.labelRes))
                                            },
                                            label = { Text(stringResource(tab.labelRes)) },
                                            colors = NavigationRailItemDefaults.colors(
                                                selectedIconColor = CinemaPalette.Accent,
                                                selectedTextColor = CinemaPalette.Accent,
                                                indicatorColor = CinemaPalette.AccentContainer,
                                                unselectedIconColor = CinemaPalette.Muted,
                                                unselectedTextColor = CinemaPalette.Muted
                                            )
                                        )
                                    }
                                }
                            }

                            Box(modifier = Modifier.weight(1f).fillMaxSize()) {
                                NavHost(
                                    navController = navController,
                                    startDestination = if (startAtOffline) DrtRoute.OfflineLibrary else DrtRoute.Startup
                                ) {
                                    composable<DrtRoute.Startup> {
                                        StartupScreen(
                                            isOnline = isOnline,
                                            fastStartup = preferences.fastStartup,
                                            hasOfflineDownloads = downloads.any { it.status == DownloadStatus.COMPLETED },
                                            onRetryOnline = { viewModel.refreshConnectivity() },
                                            onProceedOnline = {
                                                navController.navigate(DrtRoute.Home) {
                                                    popUpTo(DrtRoute.Startup) { inclusive = true }
                                                }
                                            },
                                            onOpenOffline = {
                                                navController.navigate(DrtRoute.OfflineLibrary) {
                                                    popUpTo(DrtRoute.Startup) { inclusive = true }
                                                }
                                            }
                                        )
                                    }

                                    composable<DrtRoute.Home> {
                                        HomeScreen(
                                            state = homeState,
                                            offlineItems = downloads,
                                            onRefresh = { viewModel.loadHome(isRefresh = true) },
                                            onOpenSearch = { navigateToTab(DrtRoute.Search) },
                                            onOpenOffline = { navigateToTab(DrtRoute.OfflineLibrary) },
                                            onSelectTitle = { title ->
                                                navController.navigate(DrtRoute.TitleDetail(title.identifier))
                                            },
                                            onQuickPlayFeatured = { hero ->
                                                viewModel.quickPlayTitle(hero.identifier) { url, title ->
                                                    onlineEpisodeQueue = emptyList()
                                                    onlineEpisodeIndex = 0
                                                    navController.navigate(
                                                        DrtRoute.CinemaPlayer(
                                                            url = url,
                                                            title = title,
                                                            isOffline = false
                                                        )
                                                    )
                                                }
                                            },
                                            onQuickDownloadFeatured = { hero ->
                                                ensureNotificationPermission()
                                                viewModel.quickDownloadTitle(hero.identifier)
                                            },
                                            onPlayOfflineItem = { item ->
                                                navController.navigate(
                                                    DrtRoute.CinemaPlayer(
                                                        url = "",
                                                        title = item.title,
                                                        subtitle = if (item.isSeriesEpisode) "${item.seriesTitle} • ${item.episodeLabel}" else "",
                                                        isOffline = true,
                                                        downloadId = item.id,
                                                        isSeriesEpisode = item.isSeriesEpisode
                                                    )
                                                )
                                            }
                                        )
                                    }

                                    composable<DrtRoute.Search> {
                                        SearchScreen(
                                            query = searchQuery,
                                            selectedCategory = selectedCategory,
                                            state = searchState,
                                            onQueryChange = { viewModel.updateSearchQuery(it) },
                                            onSelectCategory = { viewModel.selectCategory(it) },
                                            onRetrySearch = { viewModel.runSearch() },
                                            onSelectTitle = { title ->
                                                navController.navigate(DrtRoute.TitleDetail(title.identifier))
                                            },
                                            onPlayCustomStreamUrl = { url, title ->
                                                onlineEpisodeQueue = emptyList()
                                                onlineEpisodeIndex = 0
                                                navController.navigate(
                                                    DrtRoute.CinemaPlayer(
                                                        url = url,
                                                        title = title,
                                                        isOffline = false
                                                    )
                                                )
                                            },
                                            onDownloadCustomStreamUrl = { url, title ->
                                                ensureNotificationPermission()
                                                viewModel.openDownloadOptions(url, title)
                                            }
                                        )
                                    }

                                    composable<DrtRoute.TitleDetail> { backStackEntry ->
                                        val route = backStackEntry.toRoute<DrtRoute.TitleDetail>()
                                        TitleDetailScreen(
                                            identifier = route.identifier,
                                            state = detailState,
                                            onLoadDetail = { viewModel.loadDetail(it) },
                                            onBack = { navController.popBackStack() },
                                            onPlayStream = { url, title, epList, epIndex ->
                                                onlineEpisodeQueue = epList
                                                onlineEpisodeIndex = epIndex
                                                val ep = epList.getOrNull(epIndex)
                                                navController.navigate(
                                                    DrtRoute.CinemaPlayer(
                                                        url = url,
                                                        title = title,
                                                        subtitle = ep?.episodeLabel ?: "",
                                                        isOffline = false,
                                                        isSeriesEpisode = epList.isNotEmpty()
                                                    )
                                                )
                                            },
                                            onDownloadStream = { url, title, seriesTitle, epLabel ->
                                                ensureNotificationPermission()
                                                viewModel.openDownloadOptions(
                                                    url = url,
                                                    suggestedTitle = title,
                                                    suggestedSeries = seriesTitle,
                                                    suggestedEpisode = epLabel
                                                )
                                            }
                                        )
                                    }

                                    composable<DrtRoute.OfflineLibrary> {
                                        OfflineLibraryScreen(
                                            downloads = downloads,
                                            totalStorageBytes = remember(downloads) {
                                                viewModel.downloadStore.totalStorageUsedBytes()
                                            },
                                            onBack = null,
                                            onPlayItem = { item ->
                                                navController.navigate(
                                                    DrtRoute.CinemaPlayer(
                                                        url = "",
                                                        title = item.title,
                                                        subtitle = if (item.isSeriesEpisode) "${item.seriesTitle} • ${item.episodeLabel}" else "",
                                                        isOffline = true,
                                                        downloadId = item.id,
                                                        isSeriesEpisode = item.isSeriesEpisode
                                                    )
                                                )
                                            },
                                            onPauseItem = { viewModel.pauseDownload(it) },
                                            onResumeItem = {
                                                ensureNotificationPermission()
                                                viewModel.resumeDownload(it)
                                            },
                                            onDeleteItem = { viewModel.cancelOrDeleteDownload(it) },
                                            onDeleteSeries = { viewModel.deleteSeries(it) },
                                            onAddStreamUrl = { url, title ->
                                                ensureNotificationPermission()
                                                viewModel.openDownloadOptions(url, title)
                                            }
                                        )
                                    }

                                    composable<DrtRoute.CinemaPlayer> { backStackEntry ->
                                        val route = backStackEntry.toRoute<DrtRoute.CinemaPlayer>()
                                        val offlineItem = if (route.isOffline) {
                                            downloads.firstOrNull { it.id == route.downloadId }
                                        } else null

                                        if (route.isOffline && offlineItem == null) {
                                            LaunchedEffect(Unit) { navController.popBackStack() }
                                        } else {
                                            val playbackUri = remember(route, offlineItem) {
                                                if (offlineItem != null) {
                                                    when (offlineItem.mediaKind) {
                                                        MediaKind.DIRECT_FILE -> Uri.fromFile(File(offlineItem.localMediaPath))
                                                        MediaKind.HLS_STREAM -> Uri.parse(
                                                            viewModel.localHlsServer.urlForLocalFile(File(offlineItem.localManifestPath))
                                                        )
                                                    }
                                                } else {
                                                    Uri.parse(route.url)
                                                }
                                            }

                                            val nextOfflineEpisode = remember(downloads, offlineItem) {
                                                if (offlineItem == null || !offlineItem.isSeriesEpisode) null
                                                else {
                                                    val siblings = downloads
                                                        .filter {
                                                            it.seriesTitle.equals(offlineItem.seriesTitle, ignoreCase = true) &&
                                                                it.status == DownloadStatus.COMPLETED
                                                        }
                                                        .sortedBy { it.createdAt }
                                                    val idx = siblings.indexOfFirst { it.id == offlineItem.id }
                                                    if (idx >= 0 && idx + 1 < siblings.size) siblings[idx + 1] else null
                                                }
                                            }

                                            val nextOnlineEpisode = remember(onlineEpisodeQueue, onlineEpisodeIndex, route.isOffline) {
                                                if (!route.isOffline && onlineEpisodeIndex + 1 < onlineEpisodeQueue.size) {
                                                    onlineEpisodeQueue[onlineEpisodeIndex + 1]
                                                } else null
                                            }

                                            CinemaPlayerScreen(
                                                playbackUri = playbackUri,
                                                title = offlineItem?.title ?: route.title,
                                                subtitle = route.subtitle,
                                                initialPositionMs = offlineItem?.lastPositionMs ?: 0L,
                                                isOffline = route.isOffline,
                                                isSeriesEpisode = offlineItem?.isSeriesEpisode ?: route.isSeriesEpisode,
                                                hasNextEpisode = nextOfflineEpisode != null || nextOnlineEpisode != null,
                                                downloadableUrl = if (route.isOffline) null else route.url,
                                                preferences = preferences,
                                                onBack = { navController.popBackStack() },
                                                onSaveProgress = { pos, dur ->
                                                    if (offlineItem != null) {
                                                        viewModel.updatePlaybackProgress(offlineItem.id, pos, dur)
                                                    }
                                                },
                                                onNextEpisode = {
                                                    if (nextOfflineEpisode != null) {
                                                        navController.navigate(
                                                            DrtRoute.CinemaPlayer(
                                                                url = "",
                                                                title = nextOfflineEpisode.title,
                                                                subtitle = "${nextOfflineEpisode.seriesTitle} • ${nextOfflineEpisode.episodeLabel}",
                                                                isOffline = true,
                                                                downloadId = nextOfflineEpisode.id,
                                                                isSeriesEpisode = true
                                                            )
                                                        ) {
                                                            popUpTo(route) { inclusive = true }
                                                        }
                                                    } else if (nextOnlineEpisode != null) {
                                                        onlineEpisodeIndex += 1
                                                        navController.navigate(
                                                            DrtRoute.CinemaPlayer(
                                                                url = nextOnlineEpisode.url,
                                                                title = nextOnlineEpisode.displayTitle,
                                                                subtitle = nextOnlineEpisode.episodeLabel,
                                                                isOffline = false,
                                                                isSeriesEpisode = true
                                                            )
                                                        ) {
                                                            popUpTo(route) { inclusive = true }
                                                        }
                                                    }
                                                },
                                                onDownloadStream = { url, title ->
                                                    ensureNotificationPermission()
                                                    viewModel.openDownloadOptions(url, title)
                                                },
                                                onToggleNightDim = {
                                                    viewModel.setNightDimEnabled(!preferences.nightDimEnabled)
                                                },
                                                onRequestPip = { enterCinemaPip() }
                                            )
                                        }
                                    }

                                    composable<DrtRoute.Settings> {
                                        SettingsScreen(
                                            preferences = preferences,
                                            onSelectPreferredQuality = { viewModel.setPreferredQuality(it) },
                                            onToggleNightDim = { viewModel.setNightDimEnabled(it) },
                                            onChangeNightDimIntensity = { viewModel.setNightDimIntensity(it) },
                                            onToggleFastStartup = { viewModel.setFastStartup(it) },
                                            onToggleWifiOnly = { viewModel.setWifiOnly(it) },
                                            onClearCache = { viewModel.clearCaches() }
                                        )
                                    }
                                }

                                if (currentDestination?.hasRoute<DrtRoute.CinemaPlayer>() != true) {
                                    NightDimOverlay(
                                        enabled = preferences.nightDimEnabled,
                                        intensity = preferences.nightDimIntensity
                                    )
                                }

                                DownloadOptionsSheet(
                                    state = inspectionState,
                                    preferredQuality = preferences.preferredQuality,
                                    onDismiss = { viewModel.dismissDownloadOptions() },
                                    onConfirm = { url, title, seriesTitle, epLabel, headers, parsed, quality, audio ->
                                        ensureNotificationPermission()
                                        viewModel.startConfiguredDownload(
                                            sourceUrl = url,
                                            title = title,
                                            seriesTitle = seriesTitle,
                                            episodeLabel = epLabel,
                                            headers = headers,
                                            parseResult = parsed,
                                            selectedQuality = quality,
                                            selectedAudio = audio
                                        )
                                    }
                                )
                            }
                        }
                    }
                }
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
    }

    private fun enterCinemaPip() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val params = PictureInPictureParams.Builder()
                .setAspectRatio(Rational(16, 9))
                .build()
            enterPictureInPictureMode(params)
        }
    }

    companion object {
        const val ACTION_OPEN_OFFLINE = "com.example.action.OFFLINE_DOWNLOADS"
    }
}
