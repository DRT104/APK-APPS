package com.example.ui.screens

import android.app.Activity
import android.content.Context
import android.content.pm.ActivityInfo
import android.media.AudioManager
import android.net.Uri
import android.view.ViewGroup
import androidx.activity.compose.BackHandler
import androidx.annotation.OptIn
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.detectVerticalDragGestures
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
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
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.ArrowBack
import androidx.compose.material.icons.rounded.AspectRatio
import androidx.compose.material.icons.rounded.Brightness6
import androidx.compose.material.icons.rounded.DarkMode
import androidx.compose.material.icons.rounded.Download
import androidx.compose.material.icons.rounded.Forward10
import androidx.compose.material.icons.rounded.Lock
import androidx.compose.material.icons.rounded.LockOpen
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material.icons.rounded.PictureInPictureAlt
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.rounded.Replay10
import androidx.compose.material.icons.rounded.SkipNext
import androidx.compose.material.icons.rounded.Speed
import androidx.compose.material.icons.rounded.Subtitles
import androidx.compose.material.icons.rounded.Timer
import androidx.compose.material.icons.rounded.VolumeUp
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.RadioButton
import androidx.compose.material3.Slider
import androidx.compose.material3.SliderDefaults
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.media3.common.C
import androidx.media3.common.MediaItem
import androidx.media3.common.PlaybackException
import androidx.media3.common.Player
import androidx.media3.common.TrackSelectionOverride
import androidx.media3.common.Tracks
import androidx.media3.common.util.UnstableApi
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.ui.AspectRatioFrameLayout
import androidx.media3.ui.PlayerView
import com.example.R
import com.example.model.UserPreferences
import com.example.ui.components.NightDimOverlay
import com.example.ui.components.SideLevelBar
import com.example.ui.components.formatTimeMs
import com.example.ui.theme.CinemaPalette
import kotlinx.coroutines.delay

private enum class CinemaSheetType { NONE, TRACKS, SPEED, SLEEP }

private data class CinemaTrackEntry(
    val group: Tracks.Group,
    val trackIndex: Int,
    val label: String,
    val selected: Boolean
)

@OptIn(UnstableApi::class)
@Composable
fun CinemaPlayerScreen(
    playbackUri: Uri,
    title: String,
    subtitle: String,
    initialPositionMs: Long,
    isOffline: Boolean,
    isSeriesEpisode: Boolean,
    hasNextEpisode: Boolean,
    downloadableUrl: String?,
    preferences: UserPreferences,
    onBack: () -> Unit,
    onSaveProgress: (positionMs: Long, durationMs: Long) -> Unit,
    onNextEpisode: () -> Unit,
    onDownloadStream: (url: String, title: String) -> Unit,
    onToggleNightDim: () -> Unit,
    onRequestPip: () -> Unit
) {
    val context = LocalContext.current
    val activity = context as? Activity
    val audioManager = remember { context.getSystemService(Context.AUDIO_SERVICE) as AudioManager }

    val exoPlayer = remember(playbackUri) {
        ExoPlayer.Builder(context).build().apply {
            setMediaItem(MediaItem.fromUri(playbackUri))
            prepare()
            if (initialPositionMs > 2_000L) {
                seekTo(initialPositionMs)
            }
            playWhenReady = true
        }
    }

    var isPlaying by remember { mutableStateOf(true) }
    var isBuffering by remember { mutableStateOf(true) }
    var playerError by remember { mutableStateOf<String?>(null) }
    var positionMs by remember { mutableLongStateOf(initialPositionMs) }
    var durationMs by remember { mutableLongStateOf(1L) }
    var currentSpeed by remember { mutableFloatStateOf(1.0f) }
    var fitFill by remember { mutableStateOf(false) }
    var controlsVisible by remember { mutableStateOf(true) }
    var controlsLocked by remember { mutableStateOf(false) }
    var activeSheet by remember { mutableStateOf(CinemaSheetType.NONE) }
    var sleepMinutes by remember { mutableIntStateOf(0) }

    var audioEntries by remember { mutableStateOf<List<CinemaTrackEntry>>(emptyList()) }
    var subtitleEntries by remember { mutableStateOf<List<CinemaTrackEntry>>(emptyList()) }

    var sideBarVisible by remember { mutableStateOf(false) }
    var sideBarIsVolume by remember { mutableStateOf(false) }
    var sideBarLevel by remember { mutableFloatStateOf(0.5f) }

    DisposableEffect(activity) {
        activity?.requestedOrientation = ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
        onDispose {
            activity?.requestedOrientation = ActivityInfo.SCREEN_ORIENTATION_UNSPECIFIED
        }
    }

    DisposableEffect(exoPlayer) {
        val listener = object : Player.Listener {
            override fun onIsPlayingChanged(playing: Boolean) {
                isPlaying = playing
            }

            override fun onPlaybackStateChanged(playbackState: Int) {
                isBuffering = playbackState == Player.STATE_BUFFERING
                if (playbackState == Player.STATE_READY) {
                    playerError = null
                }
            }

            override fun onPlayerError(error: PlaybackException) {
                playerError = error.localizedMessage ?: "Unable to play stream"
                isBuffering = false
            }

            override fun onTracksChanged(tracks: Tracks) {
                val audios = mutableListOf<CinemaTrackEntry>()
                val subs = mutableListOf<CinemaTrackEntry>()
                for (group in tracks.groups) {
                    if (group.type == C.TRACK_TYPE_AUDIO) {
                        for (i in 0 until group.length) {
                            val fmt = group.getTrackFormat(i)
                            val label = fmt.label ?: fmt.language ?: "Audio ${audios.size + 1}"
                            audios.add(CinemaTrackEntry(group, i, label, group.isTrackSelected(i)))
                        }
                    } else if (group.type == C.TRACK_TYPE_TEXT) {
                        for (i in 0 until group.length) {
                            val fmt = group.getTrackFormat(i)
                            val label = fmt.label ?: fmt.language ?: "Subtitle ${subs.size + 1}"
                            subs.add(CinemaTrackEntry(group, i, label, group.isTrackSelected(i)))
                        }
                    }
                }
                audioEntries = audios
                subtitleEntries = subs
            }
        }
        exoPlayer.addListener(listener)
        onDispose {
            onSaveProgress(exoPlayer.currentPosition, exoPlayer.duration)
            exoPlayer.removeListener(listener)
            exoPlayer.release()
        }
    }

    LaunchedEffect(exoPlayer) {
        while (true) {
            positionMs = exoPlayer.currentPosition.coerceAtLeast(0L)
            if (exoPlayer.duration > 0L) {
                durationMs = exoPlayer.duration
            }
            onSaveProgress(positionMs, durationMs)
            delay(800L)
        }
    }

    LaunchedEffect(sleepMinutes) {
        if (sleepMinutes > 0) {
            delay(60_000L)
            val next = sleepMinutes - 1
            sleepMinutes = next
            if (next == 0) exoPlayer.pause()
        }
    }

    LaunchedEffect(sideBarVisible, sideBarLevel) {
        if (sideBarVisible) {
            delay(1200L)
            sideBarVisible = false
        }
    }

    BackHandler {
        onSaveProgress(exoPlayer.currentPosition, exoPlayer.duration)
        onBack()
    }

    var scrubbing by remember { mutableStateOf(false) }
    var scrubMs by remember { mutableFloatStateOf(0f) }

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(Color.Black)
    ) {
        AndroidView(
            factory = { ctx ->
                PlayerView(ctx).apply {
                    layoutParams = ViewGroup.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT
                    )
                    useController = false
                    player = exoPlayer
                    resizeMode = AspectRatioFrameLayout.RESIZE_MODE_FIT
                }
            },
            update = { view ->
                view.resizeMode = if (fitFill) {
                    AspectRatioFrameLayout.RESIZE_MODE_ZOOM
                } else {
                    AspectRatioFrameLayout.RESIZE_MODE_FIT
                }
            },
            modifier = Modifier.fillMaxSize()
        )

        if (isBuffering && playerError == null) {
            CircularProgressIndicator(
                color = CinemaPalette.Accent,
                modifier = Modifier.align(Alignment.Center)
            )
        }

        playerError?.let { err ->
            Column(
                modifier = Modifier
                    .align(Alignment.Center)
                    .padding(24.dp),
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.spacedBy(10.dp)
            ) {
                Text(
                    text = err,
                    style = MaterialTheme.typography.bodyLarge,
                    color = CinemaPalette.Error
                )
                Button(
                    onClick = {
                        playerError = null
                        exoPlayer.prepare()
                        exoPlayer.play()
                    },
                    colors = ButtonDefaults.buttonColors(
                        containerColor = CinemaPalette.Accent,
                        contentColor = CinemaPalette.OnAccent
                    )
                ) {
                    Text("Retry Playback")
                }
            }
        }

        Box(
            modifier = Modifier
                .fillMaxSize()
                .pointerInput(controlsLocked) {
                    detectTapGestures(
                        onTap = { controlsVisible = !controlsVisible },
                        onDoubleTap = { offset ->
                            if (!controlsLocked) {
                                val delta = if (offset.x < size.width / 2f) -10_000L else 10_000L
                                val target = (exoPlayer.currentPosition + delta).coerceIn(0L, durationMs)
                                exoPlayer.seekTo(target)
                            }
                        }
                    )
                }
                .pointerInput(controlsLocked) {
                    if (!controlsLocked) {
                        detectVerticalDragGestures { change, dragAmount ->
                            change.consume()
                            val delta = -dragAmount / (size.height.coerceAtLeast(300) * 0.65f)
                            if (change.position.x < size.width / 2f) {
                                activity?.window?.let { win ->
                                    val lp = win.attributes
                                    val cur = if (lp.screenBrightness < 0f) 0.5f else lp.screenBrightness
                                    val next = (cur + delta).coerceIn(0.05f, 1f)
                                    lp.screenBrightness = next
                                    win.attributes = lp
                                    sideBarIsVolume = false
                                    sideBarLevel = next
                                    sideBarVisible = true
                                }
                            } else {
                                val maxVol = audioManager.getStreamMaxVolume(AudioManager.STREAM_MUSIC).coerceAtLeast(1)
                                val curVol = audioManager.getStreamVolume(AudioManager.STREAM_MUSIC)
                                val curFrac = curVol.toFloat() / maxVol.toFloat()
                                val nextFrac = (curFrac + delta).coerceIn(0f, 1f)
                                audioManager.setStreamVolume(
                                    AudioManager.STREAM_MUSIC,
                                    (nextFrac * maxVol).toInt().coerceIn(0, maxVol),
                                    0
                                )
                                sideBarIsVolume = true
                                sideBarLevel = nextFrac
                                sideBarVisible = true
                            }
                        }
                    }
                }
        ) {
            AnimatedVisibility(
                visible = controlsVisible,
                enter = fadeIn(),
                exit = fadeOut(),
                modifier = Modifier.fillMaxSize()
            ) {
                Box(
                    modifier = Modifier
                        .fillMaxSize()
                        .background(
                            Brush.verticalGradient(
                                listOf(
                                    CinemaPalette.Bg.copy(alpha = 0.78f),
                                    Color.Transparent,
                                    CinemaPalette.Bg.copy(alpha = 0.88f)
                                )
                            )
                        )
                        .statusBarsPadding()
                        .navigationBarsPadding()
                ) {
                    if (controlsLocked) {
                        IconButton(
                            onClick = { controlsLocked = false },
                            modifier = Modifier
                                .align(Alignment.TopEnd)
                                .padding(16.dp)
                                .background(CinemaPalette.Surface.copy(alpha = 0.85f), CircleShape)
                        ) {
                            Icon(
                                imageVector = Icons.Rounded.Lock,
                                contentDescription = stringResource(R.string.cd_unlock_controls),
                                tint = CinemaPalette.Accent
                            )
                        }
                    } else {
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .align(Alignment.TopCenter)
                                .padding(horizontal = 12.dp, vertical = 8.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            IconButton(
                                onClick = {
                                    onSaveProgress(exoPlayer.currentPosition, exoPlayer.duration)
                                    onBack()
                                },
                                modifier = Modifier.testTag("player_back_button")
                            ) {
                                Icon(
                                    imageVector = Icons.AutoMirrored.Rounded.ArrowBack,
                                    contentDescription = stringResource(R.string.cd_back),
                                    tint = CinemaPalette.Ink
                                )
                            }

                            Column(modifier = Modifier.weight(1f)) {
                                Text(
                                    text = title,
                                    style = MaterialTheme.typography.titleMedium,
                                    color = CinemaPalette.Ink,
                                    maxLines = 1,
                                    overflow = TextOverflow.Ellipsis
                                )
                                if (subtitle.isNotBlank()) {
                                    Text(
                                        text = subtitle,
                                        style = MaterialTheme.typography.bodySmall,
                                        color = CinemaPalette.Muted,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis
                                    )
                                }
                            }

                            if (!isOffline && !downloadableUrl.isNullOrBlank()) {
                                IconButton(
                                    onClick = { onDownloadStream(downloadableUrl, title) },
                                    modifier = Modifier.testTag("player_download_button")
                                ) {
                                    Icon(
                                        imageVector = Icons.Rounded.Download,
                                        contentDescription = stringResource(R.string.cd_download_stream),
                                        tint = CinemaPalette.Accent
                                    )
                                }
                            }

                            IconButton(onClick = onToggleNightDim) {
                                Icon(
                                    imageVector = Icons.Rounded.DarkMode,
                                    contentDescription = stringResource(R.string.cd_night_dim),
                                    tint = if (preferences.nightDimEnabled) CinemaPalette.Accent else CinemaPalette.Ink
                                )
                            }
                            IconButton(onClick = onRequestPip) {
                                Icon(
                                    imageVector = Icons.Rounded.PictureInPictureAlt,
                                    contentDescription = stringResource(R.string.cd_pip),
                                    tint = CinemaPalette.Ink
                                )
                            }
                            IconButton(onClick = { controlsLocked = true }) {
                                Icon(
                                    imageVector = Icons.Rounded.LockOpen,
                                    contentDescription = stringResource(R.string.cd_lock_controls),
                                    tint = CinemaPalette.Ink
                                )
                            }
                        }

                        if (!isBuffering || playerError == null) {
                            Row(
                                modifier = Modifier.align(Alignment.Center),
                                horizontalArrangement = Arrangement.spacedBy(30.dp),
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                IconButton(
                                    onClick = {
                                        exoPlayer.seekTo((exoPlayer.currentPosition - 10_000L).coerceAtLeast(0L))
                                    },
                                    modifier = Modifier
                                        .size(54.dp)
                                        .background(CinemaPalette.Surface.copy(alpha = 0.72f), CircleShape)
                                ) {
                                    Icon(
                                        imageVector = Icons.Rounded.Replay10,
                                        contentDescription = stringResource(R.string.cd_rewind),
                                        tint = CinemaPalette.Ink,
                                        modifier = Modifier.size(30.dp)
                                    )
                                }

                                IconButton(
                                    onClick = {
                                        if (exoPlayer.isPlaying) exoPlayer.pause() else exoPlayer.play()
                                    },
                                    modifier = Modifier
                                        .size(68.dp)
                                        .background(CinemaPalette.Accent, CircleShape)
                                        .testTag("player_play_pause_button")
                                ) {
                                    Icon(
                                        imageVector = if (isPlaying) Icons.Rounded.Pause else Icons.Rounded.PlayArrow,
                                        contentDescription = stringResource(R.string.cd_play_pause),
                                        tint = CinemaPalette.OnAccent,
                                        modifier = Modifier.size(40.dp)
                                    )
                                }

                                IconButton(
                                    onClick = {
                                        exoPlayer.seekTo((exoPlayer.currentPosition + 10_000L).coerceAtMost(durationMs))
                                    },
                                    modifier = Modifier
                                        .size(54.dp)
                                        .background(CinemaPalette.Surface.copy(alpha = 0.72f), CircleShape)
                                ) {
                                    Icon(
                                        imageVector = Icons.Rounded.Forward10,
                                        contentDescription = stringResource(R.string.cd_forward),
                                        tint = CinemaPalette.Ink,
                                        modifier = Modifier.size(30.dp)
                                    )
                                }
                            }
                        }

                        val showSkipIntro = isSeriesEpisode &&
                            positionMs in 5_000L until 85_000L &&
                            durationMs > 120_000L

                        if (showSkipIntro) {
                            Button(
                                onClick = { exoPlayer.seekTo(85_000L) },
                                colors = ButtonDefaults.buttonColors(
                                    containerColor = CinemaPalette.Surface.copy(alpha = 0.9f),
                                    contentColor = CinemaPalette.Accent
                                ),
                                modifier = Modifier
                                    .align(Alignment.BottomEnd)
                                    .padding(end = 20.dp, bottom = 104.dp)
                            ) {
                                Text("Skip Intro")
                            }
                        }

                        Column(
                            modifier = Modifier
                                .fillMaxWidth()
                                .align(Alignment.BottomCenter)
                                .padding(horizontal = 16.dp, vertical = 10.dp)
                        ) {
                            val displayPos = if (scrubbing) scrubMs.toLong() else positionMs
                            Row(
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(10.dp)
                            ) {
                                Text(
                                    text = formatTimeMs(displayPos),
                                    style = MaterialTheme.typography.labelMedium,
                                    color = CinemaPalette.Ink
                                )
                                Slider(
                                    value = displayPos.toFloat().coerceIn(0f, durationMs.toFloat()),
                                    onValueChange = {
                                        scrubbing = true
                                        scrubMs = it
                                    },
                                    onValueChangeFinished = {
                                        exoPlayer.seekTo(scrubMs.toLong())
                                        scrubbing = false
                                    },
                                    valueRange = 0f..durationMs.toFloat(),
                                    colors = SliderDefaults.colors(
                                        thumbColor = CinemaPalette.Accent,
                                        activeTrackColor = CinemaPalette.Accent,
                                        inactiveTrackColor = CinemaPalette.CardBorder
                                    ),
                                    modifier = Modifier.weight(1f)
                                )
                                Text(
                                    text = formatTimeMs(durationMs),
                                    style = MaterialTheme.typography.labelMedium,
                                    color = CinemaPalette.Muted
                                )
                            }

                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Row(horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                                    IconButton(onClick = { activeSheet = CinemaSheetType.TRACKS }) {
                                        Icon(
                                            imageVector = Icons.Rounded.Subtitles,
                                            contentDescription = stringResource(R.string.cd_audio_subtitles),
                                            tint = CinemaPalette.Ink
                                        )
                                    }
                                    IconButton(onClick = { activeSheet = CinemaSheetType.SPEED }) {
                                        Icon(
                                            imageVector = Icons.Rounded.Speed,
                                            contentDescription = stringResource(R.string.cd_speed),
                                            tint = if (currentSpeed != 1.0f) CinemaPalette.Accent else CinemaPalette.Ink
                                        )
                                    }
                                    IconButton(onClick = { activeSheet = CinemaSheetType.SLEEP }) {
                                        Icon(
                                            imageVector = Icons.Rounded.Timer,
                                            contentDescription = stringResource(R.string.cd_sleep_timer),
                                            tint = if (sleepMinutes > 0) CinemaPalette.Accent else CinemaPalette.Ink
                                        )
                                    }
                                    IconButton(onClick = { fitFill = !fitFill }) {
                                        Icon(
                                            imageVector = Icons.Rounded.AspectRatio,
                                            contentDescription = stringResource(R.string.cd_fit_mode),
                                            tint = if (fitFill) CinemaPalette.Accent else CinemaPalette.Ink
                                        )
                                    }
                                }

                                if (hasNextEpisode) {
                                    Button(
                                        onClick = {
                                            onSaveProgress(exoPlayer.currentPosition, exoPlayer.duration)
                                            onNextEpisode()
                                        },
                                        colors = ButtonDefaults.buttonColors(
                                            containerColor = CinemaPalette.AccentContainer,
                                            contentColor = CinemaPalette.Accent
                                        )
                                    ) {
                                        Icon(
                                            imageVector = Icons.Rounded.SkipNext,
                                            contentDescription = stringResource(R.string.cd_next_episode),
                                            modifier = Modifier.size(18.dp)
                                        )
                                        Spacer(modifier = Modifier.width(6.dp))
                                        Text("Next Ep")
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        SideLevelBar(
            visible = sideBarVisible,
            icon = if (sideBarIsVolume) Icons.Rounded.VolumeUp else Icons.Rounded.Brightness6,
            label = if (sideBarIsVolume) "Volume" else "Brightness",
            level = sideBarLevel,
            modifier = Modifier
                .align(if (sideBarIsVolume) Alignment.CenterEnd else Alignment.CenterStart)
                .padding(horizontal = 24.dp)
        )

        NightDimOverlay(
            enabled = preferences.nightDimEnabled,
            intensity = preferences.nightDimIntensity
        )
    }

    if (activeSheet != CinemaSheetType.NONE) {
        CinemaPlayerModalSheet(
            sheet = activeSheet,
            audioEntries = audioEntries,
            subtitleEntries = subtitleEntries,
            currentSpeed = currentSpeed,
            sleepMinutes = sleepMinutes,
            onDismiss = { activeSheet = CinemaSheetType.NONE },
            onSelectAudio = { entry ->
                exoPlayer.trackSelectionParameters = exoPlayer.trackSelectionParameters
                    .buildUpon()
                    .setOverrideForType(TrackSelectionOverride(entry.group.mediaTrackGroup, entry.trackIndex))
                    .build()
            },
            onSelectSubtitle = { entry ->
                val builder = exoPlayer.trackSelectionParameters.buildUpon()
                if (entry == null) {
                    builder.setTrackTypeDisabled(C.TRACK_TYPE_TEXT, true)
                } else {
                    builder.setTrackTypeDisabled(C.TRACK_TYPE_TEXT, false)
                    builder.setOverrideForType(TrackSelectionOverride(entry.group.mediaTrackGroup, entry.trackIndex))
                }
                exoPlayer.trackSelectionParameters = builder.build()
            },
            onSelectSpeed = { spd ->
                currentSpeed = spd
                exoPlayer.setPlaybackSpeed(spd)
            },
            onSelectSleep = { mins -> sleepMinutes = mins }
        )
    }
}

@kotlin.OptIn(ExperimentalMaterial3Api::class)
@Composable
private fun CinemaPlayerModalSheet(
    sheet: CinemaSheetType,
    audioEntries: List<CinemaTrackEntry>,
    subtitleEntries: List<CinemaTrackEntry>,
    currentSpeed: Float,
    sleepMinutes: Int,
    onDismiss: () -> Unit,
    onSelectAudio: (CinemaTrackEntry) -> Unit,
    onSelectSubtitle: (CinemaTrackEntry?) -> Unit,
    onSelectSpeed: (Float) -> Unit,
    onSelectSleep: (Int) -> Unit
) {
    ModalBottomSheet(
        onDismissRequest = onDismiss,
        containerColor = CinemaPalette.Surface,
        contentColor = CinemaPalette.Ink
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 20.dp)
                .padding(bottom = 28.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            when (sheet) {
                CinemaSheetType.TRACKS -> {
                    Text("Audio & Subtitles", style = MaterialTheme.typography.titleLarge)
                    if (audioEntries.isEmpty() && subtitleEntries.isEmpty()) {
                        Text(
                            text = "No alternate audio or subtitle tracks found in this stream.",
                            style = MaterialTheme.typography.bodyMedium,
                            color = CinemaPalette.Muted
                        )
                    } else {
                        LazyColumn(
                            modifier = Modifier.height(260.dp),
                            verticalArrangement = Arrangement.spacedBy(6.dp)
                        ) {
                            if (audioEntries.isNotEmpty()) {
                                item {
                                    Text("Audio Tracks", style = MaterialTheme.typography.titleSmall, color = CinemaPalette.Accent)
                                }
                                items(audioEntries) { entry ->
                                    Row(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .clip(RoundedCornerShape(10.dp))
                                            .clickable {
                                                onSelectAudio(entry)
                                                onDismiss()
                                            }
                                            .padding(horizontal = 8.dp, vertical = 6.dp),
                                        verticalAlignment = Alignment.CenterVertically
                                    ) {
                                        RadioButton(selected = entry.selected, onClick = null)
                                        Spacer(modifier = Modifier.width(8.dp))
                                        Text(entry.label)
                                    }
                                }
                            }
                            if (subtitleEntries.isNotEmpty()) {
                                item {
                                    Text(
                                        "Subtitles",
                                        style = MaterialTheme.typography.titleSmall,
                                        color = CinemaPalette.Accent,
                                        modifier = Modifier.padding(top = 8.dp)
                                    )
                                }
                                item {
                                    Row(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .clip(RoundedCornerShape(10.dp))
                                            .clickable {
                                                onSelectSubtitle(null)
                                                onDismiss()
                                            }
                                            .padding(horizontal = 8.dp, vertical = 6.dp),
                                        verticalAlignment = Alignment.CenterVertically
                                    ) {
                                        RadioButton(selected = subtitleEntries.none { it.selected }, onClick = null)
                                        Spacer(modifier = Modifier.width(8.dp))
                                        Text("Off")
                                    }
                                }
                                items(subtitleEntries) { entry ->
                                    Row(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .clip(RoundedCornerShape(10.dp))
                                            .clickable {
                                                onSelectSubtitle(entry)
                                                onDismiss()
                                            }
                                            .padding(horizontal = 8.dp, vertical = 6.dp),
                                        verticalAlignment = Alignment.CenterVertically
                                    ) {
                                        RadioButton(selected = entry.selected, onClick = null)
                                        Spacer(modifier = Modifier.width(8.dp))
                                        Text(entry.label)
                                    }
                                }
                            }
                        }
                    }
                }

                CinemaSheetType.SPEED -> {
                    Text("Playback Speed", style = MaterialTheme.typography.titleLarge)
                    listOf(0.5f, 0.75f, 1.0f, 1.25f, 1.5f, 2.0f).forEach { spd ->
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clip(RoundedCornerShape(10.dp))
                                .clickable {
                                    onSelectSpeed(spd)
                                    onDismiss()
                                }
                                .padding(horizontal = 8.dp, vertical = 8.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            RadioButton(selected = currentSpeed == spd, onClick = null)
                            Spacer(modifier = Modifier.width(8.dp))
                            Text("${spd}x")
                        }
                    }
                }

                CinemaSheetType.SLEEP -> {
                    Text("Sleep Timer", style = MaterialTheme.typography.titleLarge)
                    listOf(0 to "Off", 15 to "15 minutes", 30 to "30 minutes", 45 to "45 minutes", 60 to "60 minutes").forEach { (mins, label) ->
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clip(RoundedCornerShape(10.dp))
                                .clickable {
                                    onSelectSleep(mins)
                                    onDismiss()
                                }
                                .padding(horizontal = 8.dp, vertical = 8.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            RadioButton(selected = sleepMinutes == mins, onClick = null)
                            Spacer(modifier = Modifier.width(8.dp))
                            Text(label)
                        }
                    }
                }

                CinemaSheetType.NONE -> Unit
            }
        }
    }
}
