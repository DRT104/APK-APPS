package com.example.ui.screens

import android.net.Uri
import android.widget.VideoView
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.DownloadForOffline
import androidx.compose.material.icons.rounded.Refresh
import androidx.compose.material.icons.rounded.WifiOff
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import com.example.R
import com.example.ui.theme.CinemaPalette
import kotlinx.coroutines.delay

@Composable
fun StartupScreen(
    isOnline: Boolean,
    fastStartup: Boolean,
    hasOfflineDownloads: Boolean,
    onRetryOnline: () -> Boolean,
    onProceedOnline: () -> Unit,
    onOpenOffline: () -> Unit
) {
    val context = LocalContext.current
    var introDone by remember { mutableStateOf(fastStartup) }
    var offlinePromptVisible by remember { mutableStateOf(false) }

    LaunchedEffect(introDone, isOnline) {
        if (introDone) {
            if (isOnline) {
                onProceedOnline()
            } else {
                offlinePromptVisible = true
            }
        }
    }

    LaunchedEffect(fastStartup) {
        if (!fastStartup) {
            delay(4200L)
            introDone = true
        }
    }

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(
                Brush.verticalGradient(
                    colors = listOf(CinemaPalette.Bg, CinemaPalette.Surface, CinemaPalette.Bg)
                )
            ),
        contentAlignment = Alignment.Center
    ) {
        if (!introDone && !offlinePromptVisible) {
            AndroidView(
                factory = { ctx ->
                    VideoView(ctx).apply {
                        val videoUri = Uri.parse("android.resource://${ctx.packageName}/${R.raw.drt_intro}")
                        setVideoURI(videoUri)
                        setOnPreparedListener { mp ->
                            mp.isLooping = false
                            start()
                        }
                        setOnCompletionListener {
                            introDone = true
                        }
                        setOnErrorListener { _, _, _ ->
                            introDone = true
                            true
                        }
                    }
                },
                modifier = Modifier.fillMaxSize()
            )

            Image(
                painter = painterResource(id = R.drawable.drt_logo),
                contentDescription = stringResource(R.string.cd_drt_logo),
                contentScale = ContentScale.Fit,
                modifier = Modifier
                    .align(Alignment.BottomCenter)
                    .padding(bottom = 84.dp)
                    .size(120.dp)
            )

            TextButton(
                onClick = { introDone = true },
                modifier = Modifier
                    .align(Alignment.TopEnd)
                    .statusBarsPadding()
                    .padding(16.dp)
                    .testTag("skip_intro_button")
            ) {
                Text(
                    text = stringResource(R.string.startup_skip),
                    color = CinemaPalette.Accent
                )
            }
        } else if (offlinePromptVisible) {
            Surface(
                color = CinemaPalette.Surface,
                shape = RoundedCornerShape(24.dp),
                modifier = Modifier
                    .padding(24.dp)
                    .widthIn(max = 460.dp)
                    .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(24.dp))
            ) {
                Column(
                    modifier = Modifier.padding(28.dp),
                    horizontalAlignment = Alignment.CenterHorizontally,
                    verticalArrangement = Arrangement.spacedBy(14.dp)
                ) {
                    Image(
                        painter = painterResource(id = R.drawable.drt_logo),
                        contentDescription = stringResource(R.string.cd_drt_logo),
                        modifier = Modifier.size(64.dp)
                    )
                    Icon(
                        imageVector = Icons.Rounded.WifiOff,
                        contentDescription = null,
                        tint = CinemaPalette.Warning,
                        modifier = Modifier.size(36.dp)
                    )
                    Text(
                        text = stringResource(R.string.startup_offline_title),
                        style = MaterialTheme.typography.headlineSmall,
                        textAlign = TextAlign.Center
                    )
                    Text(
                        text = stringResource(R.string.startup_offline_subtitle),
                        style = MaterialTheme.typography.bodyMedium,
                        color = CinemaPalette.Muted,
                        textAlign = TextAlign.Center
                    )
                    Spacer(modifier = Modifier.height(4.dp))
                    Button(
                        onClick = onOpenOffline,
                        colors = ButtonDefaults.buttonColors(
                            containerColor = CinemaPalette.Accent,
                            contentColor = CinemaPalette.OnAccent
                        ),
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(50.dp)
                            .testTag("offline_startup_downloads_button")
                    ) {
                        Icon(
                            imageVector = Icons.Rounded.DownloadForOffline,
                            contentDescription = null,
                            modifier = Modifier.size(20.dp)
                        )
                        Spacer(modifier = Modifier.size(8.dp))
                        Text(
                            text = if (hasOfflineDownloads) {
                                stringResource(R.string.startup_watch_offline)
                            } else {
                                stringResource(R.string.offline_title)
                            }
                        )
                    }
                    OutlinedButton(
                        onClick = {
                            if (onRetryOnline()) {
                                onProceedOnline()
                            }
                        },
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(48.dp)
                            .testTag("offline_startup_retry_button")
                    ) {
                        Icon(
                            imageVector = Icons.Rounded.Refresh,
                            contentDescription = null,
                            modifier = Modifier.size(18.dp)
                        )
                        Spacer(modifier = Modifier.size(8.dp))
                        Text(stringResource(R.string.startup_retry_online))
                    }
                }
            }
        }
    }
}
