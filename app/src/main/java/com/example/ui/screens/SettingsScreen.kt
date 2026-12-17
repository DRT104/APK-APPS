package com.example.ui.screens

import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.CleaningServices
import androidx.compose.material3.CenterAlignedTopAppBar
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilterChip
import androidx.compose.material3.FilterChipDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Slider
import androidx.compose.material3.SliderDefaults
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import com.example.R
import com.example.model.UserPreferences
import com.example.ui.theme.CinemaPalette

@OptIn(ExperimentalMaterial3Api::class, ExperimentalLayoutApi::class)
@Composable
fun SettingsScreen(
    preferences: UserPreferences,
    onSelectPreferredQuality: (String) -> Unit,
    onToggleNightDim: (Boolean) -> Unit,
    onChangeNightDimIntensity: (Float) -> Unit,
    onToggleFastStartup: (Boolean) -> Unit,
    onToggleWifiOnly: (Boolean) -> Unit,
    onClearCache: () -> Unit
) {
    Scaffold(
        containerColor = CinemaPalette.Bg,
        topBar = {
            CenterAlignedTopAppBar(
                title = { Text(stringResource(R.string.settings_title)) },
                colors = TopAppBarDefaults.centerAlignedTopAppBarColors(
                    containerColor = CinemaPalette.Surface,
                    titleContentColor = CinemaPalette.Ink
                )
            )
        }
    ) { innerPadding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(innerPadding)
                .verticalScroll(rememberScrollState())
                .padding(16.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .widthIn(max = 600.dp),
                verticalArrangement = Arrangement.spacedBy(16.dp)
            ) {
                Surface(
                    color = CinemaPalette.Surface,
                    shape = RoundedCornerShape(16.dp),
                    modifier = Modifier
                        .fillMaxWidth()
                        .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(16.dp))
                ) {
                    Column(
                        modifier = Modifier.padding(16.dp),
                        verticalArrangement = Arrangement.spacedBy(14.dp)
                    ) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(
                                    text = stringResource(R.string.settings_night_dim),
                                    style = MaterialTheme.typography.titleSmall
                                )
                                Text(
                                    text = "Soft screen dimming filter for dark-room viewing",
                                    style = MaterialTheme.typography.bodySmall,
                                    color = CinemaPalette.Muted
                                )
                            }
                            Switch(
                                checked = preferences.nightDimEnabled,
                                onCheckedChange = onToggleNightDim
                            )
                        }

                        if (preferences.nightDimEnabled) {
                            Column {
                                Row(
                                    modifier = Modifier.fillMaxWidth(),
                                    horizontalArrangement = Arrangement.SpaceBetween
                                ) {
                                    Text(
                                        text = stringResource(R.string.settings_night_dim_level),
                                        style = MaterialTheme.typography.bodyMedium,
                                        color = CinemaPalette.Muted
                                    )
                                    Text(
                                        text = "${(preferences.nightDimIntensity * 100).toInt()}%",
                                        style = MaterialTheme.typography.labelMedium,
                                        color = CinemaPalette.Accent
                                    )
                                }
                                Slider(
                                    value = preferences.nightDimIntensity,
                                    onValueChange = onChangeNightDimIntensity,
                                    valueRange = 0.1f..0.8f,
                                    colors = SliderDefaults.colors(
                                        thumbColor = CinemaPalette.Accent,
                                        activeTrackColor = CinemaPalette.Accent
                                    )
                                )
                            }
                        }

                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(
                                    text = stringResource(R.string.settings_skip_intro),
                                    style = MaterialTheme.typography.titleSmall
                                )
                                Text(
                                    text = "Jump straight into Home without playing the intro video",
                                    style = MaterialTheme.typography.bodySmall,
                                    color = CinemaPalette.Muted
                                )
                            }
                            Switch(
                                checked = preferences.fastStartup,
                                onCheckedChange = onToggleFastStartup
                            )
                        }

                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(
                                    text = stringResource(R.string.settings_wifi_only),
                                    style = MaterialTheme.typography.titleSmall
                                )
                                Text(
                                    text = "Pause background downloads when not on Wi-Fi",
                                    style = MaterialTheme.typography.bodySmall,
                                    color = CinemaPalette.Muted
                                )
                            }
                            Switch(
                                checked = preferences.wifiOnlyDownloads,
                                onCheckedChange = onToggleWifiOnly
                            )
                        }
                    }
                }

                Surface(
                    color = CinemaPalette.Surface,
                    shape = RoundedCornerShape(16.dp),
                    modifier = Modifier
                        .fillMaxWidth()
                        .border(1.dp, CinemaPalette.CardBorder, RoundedCornerShape(16.dp))
                ) {
                    Column(
                        modifier = Modifier.padding(16.dp),
                        verticalArrangement = Arrangement.spacedBy(10.dp)
                    ) {
                        Text(
                            text = stringResource(R.string.settings_default_quality),
                            style = MaterialTheme.typography.titleSmall,
                            color = CinemaPalette.Accent
                        )
                        FlowRow(
                            horizontalArrangement = Arrangement.spacedBy(8.dp),
                            verticalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            listOf("Auto", "1080p", "720p", "480p").forEach { q ->
                                val selected = preferences.preferredQuality.equals(q, ignoreCase = true)
                                FilterChip(
                                    selected = selected,
                                    onClick = { onSelectPreferredQuality(q) },
                                    label = { Text(q) },
                                    colors = FilterChipDefaults.filterChipColors(
                                        selectedContainerColor = CinemaPalette.AccentContainer,
                                        selectedLabelColor = CinemaPalette.Accent
                                    )
                                )
                            }
                        }
                    }
                }

                OutlinedButton(
                    onClick = onClearCache,
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(50.dp)
                        .testTag("settings_clear_cache_button")
                ) {
                    Icon(
                        imageVector = Icons.Rounded.CleaningServices,
                        contentDescription = null,
                        tint = CinemaPalette.Accent
                    )
                    Spacer(modifier = Modifier.padding(4.dp))
                    Text(stringResource(R.string.settings_clear_cache))
                }
            }
        }
    }
}
