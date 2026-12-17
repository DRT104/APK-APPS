package com.example.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Clear
import androidx.compose.material.icons.rounded.Download
import androidx.compose.material.icons.rounded.Link
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.rounded.Search
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.FilterChip
import androidx.compose.material3.FilterChipDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import com.example.model.CatalogCategory
import com.example.model.CinemaTitle
import com.example.ui.SearchUiState
import com.example.ui.theme.CinemaPalette

@Composable
fun SearchScreen(
    query: String,
    selectedCategory: CatalogCategory,
    state: SearchUiState,
    onQueryChange: (String) -> Unit,
    onSelectCategory: (CatalogCategory) -> Unit,
    onRetrySearch: () -> Unit,
    onSelectTitle: (CinemaTitle) -> Unit,
    onPlayCustomStreamUrl: (url: String, title: String) -> Unit,
    onDownloadCustomStreamUrl: (url: String, title: String) -> Unit
) {
    val keyboard = LocalSoftwareKeyboardController.current
    var customUrlDialogOpen by remember { mutableStateOf(false) }
    var customUrl by remember { mutableStateOf("") }
    var customTitle by remember { mutableStateOf("") }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .background(CinemaPalette.Bg)
            .statusBarsPadding()
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 16.dp, vertical = 12.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.SpaceBetween
        ) {
            Text(
                text = "Explore Cinema",
                style = MaterialTheme.typography.headlineMedium,
                color = CinemaPalette.Ink
            )
            OutlinedButton(
                onClick = { customUrlDialogOpen = true },
                modifier = Modifier.testTag("search_open_stream_url_button")
            ) {
                Icon(
                    imageVector = Icons.Rounded.Link,
                    contentDescription = null,
                    tint = CinemaPalette.Accent
                )
                Spacer(modifier = Modifier.width(6.dp))
                Text("Stream URL", color = CinemaPalette.Ink)
            }
        }

        OutlinedTextField(
            value = query,
            onValueChange = onQueryChange,
            placeholder = { Text("Search movies, sci-fi, noir, series...") },
            leadingIcon = {
                Icon(Icons.Rounded.Search, contentDescription = null, tint = CinemaPalette.Accent)
            },
            trailingIcon = {
                if (query.isNotEmpty()) {
                    IconButton(onClick = { onQueryChange("") }) {
                        Icon(Icons.Rounded.Clear, contentDescription = "Clear search")
                    }
                }
            },
            singleLine = true,
            shape = RoundedCornerShape(16.dp),
            keyboardOptions = KeyboardOptions(imeAction = ImeAction.Search),
            keyboardActions = KeyboardActions(onSearch = {
                keyboard?.hide()
                onRetrySearch()
            }),
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 16.dp)
                .testTag("search_input")
        )

        LazyRow(
            contentPadding = PaddingValues(horizontal = 16.dp, vertical = 12.dp),
            horizontalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            items(CatalogCategory.entries) { cat ->
                val selected = cat == selectedCategory
                FilterChip(
                    selected = selected,
                    onClick = { onSelectCategory(cat) },
                    label = { Text(cat.label) },
                    colors = FilterChipDefaults.filterChipColors(
                        selectedContainerColor = CinemaPalette.AccentContainer,
                        selectedLabelColor = CinemaPalette.Accent
                    )
                )
            }
        }

        when (state) {
            is SearchUiState.Loading -> {
                Box(
                    modifier = Modifier.fillMaxSize(),
                    contentAlignment = Alignment.Center
                ) {
                    CircularProgressIndicator(color = CinemaPalette.Accent)
                }
            }

            is SearchUiState.Error -> {
                Box(
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(24.dp),
                    contentAlignment = Alignment.Center
                ) {
                    Column(
                        horizontalAlignment = Alignment.CenterHorizontally,
                        verticalArrangement = Arrangement.spacedBy(10.dp)
                    ) {
                        Text(
                            text = state.message,
                            style = MaterialTheme.typography.bodyMedium,
                            color = CinemaPalette.Muted,
                            textAlign = TextAlign.Center
                        )
                        Button(
                            onClick = onRetrySearch,
                            colors = ButtonDefaults.buttonColors(
                                containerColor = CinemaPalette.Accent,
                                contentColor = CinemaPalette.OnAccent
                            )
                        ) {
                            Text("Retry")
                        }
                    }
                }
            }

            is SearchUiState.Success -> {
                if (state.items.isEmpty()) {
                    Box(
                        modifier = Modifier
                            .fillMaxSize()
                            .padding(24.dp),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(
                            text = "No matching titles found. Try another keyword or category.",
                            style = MaterialTheme.typography.bodyMedium,
                            color = CinemaPalette.Muted,
                            textAlign = TextAlign.Center
                        )
                    }
                } else {
                    LazyVerticalGrid(
                        columns = GridCells.Adaptive(minSize = 136.dp),
                        contentPadding = PaddingValues(horizontal = 16.dp, vertical = 8.dp),
                        horizontalArrangement = Arrangement.spacedBy(12.dp),
                        verticalArrangement = Arrangement.spacedBy(16.dp),
                        modifier = Modifier.fillMaxSize()
                    ) {
                        items(state.items, key = { it.identifier }) { item ->
                            CinemaPosterCard(
                                item = item,
                                onClick = { onSelectTitle(item) }
                            )
                        }
                    }
                }
            }
        }
    }

    if (customUrlDialogOpen) {
        AlertDialog(
            onDismissRequest = { customUrlDialogOpen = false },
            containerColor = CinemaPalette.Surface,
            titleContentColor = CinemaPalette.Ink,
            title = { Text("Direct Stream or HLS Link") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    OutlinedTextField(
                        value = customTitle,
                        onValueChange = { customTitle = it },
                        label = { Text("Title (optional)") },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    OutlinedTextField(
                        value = customUrl,
                        onValueChange = { customUrl = it },
                        label = { Text(".mp4, .webm, or .m3u8 URL") },
                        placeholder = { Text("https://...") },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                }
            },
            confirmButton = {
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedButton(
                        onClick = {
                            val u = customUrl.trim()
                            if (u.startsWith("http://") || u.startsWith("https://")) {
                                customUrlDialogOpen = false
                                onDownloadCustomStreamUrl(u, customTitle.trim())
                            }
                        }
                    ) {
                        Icon(Icons.Rounded.Download, contentDescription = null)
                        Spacer(Modifier.width(4.dp))
                        Text("Download")
                    }
                    Button(
                        onClick = {
                            val u = customUrl.trim()
                            if (u.startsWith("http://") || u.startsWith("https://")) {
                                customUrlDialogOpen = false
                                onPlayCustomStreamUrl(u, customTitle.trim().ifBlank { "Live Stream" })
                            }
                        },
                        colors = ButtonDefaults.buttonColors(
                            containerColor = CinemaPalette.Accent,
                            contentColor = CinemaPalette.OnAccent
                        )
                    ) {
                        Icon(Icons.Rounded.PlayArrow, contentDescription = null)
                        Spacer(Modifier.width(4.dp))
                        Text("Play")
                    }
                }
            },
            dismissButton = {
                TextButton(onClick = { customUrlDialogOpen = false }) {
                    Text("Cancel")
                }
            }
        )
    }
}
