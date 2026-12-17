package com.example.model

import kotlinx.serialization.Serializable

enum class CatalogCategory(val label: String, val queryClause: String) {
    ALL("All", "(collection:(feature_films) OR collection:(SciFi_Horror) OR collection:(Film_Noir) OR collection:(animationandcartoons) OR collection:(classic_tv))"),
    FEATURE_FILMS("Movies", "collection:(feature_films)"),
    SCI_FI("Sci-Fi", "collection:(SciFi_Horror)"),
    FILM_NOIR("Thrillers", "collection:(Film_Noir)"),
    COMEDY("Comedy", "collection:(Comedy_Films)"),
    ANIMATION("Animation", "collection:(animationandcartoons)"),
    CLASSIC_TV("Series", "collection:(classic_tv)")
}

@Serializable
data class CinemaTitle(
    val identifier: String,
    val title: String,
    val year: String = "",
    val description: String = "",
    val posterUrl: String,
    val categoryLabel: String = "",
    val downloadsCount: Long = 0L
)

data class CinemaSection(
    val title: String,
    val category: CatalogCategory,
    val items: List<CinemaTitle>
)

data class CinemaVideoFile(
    val name: String,
    val displayTitle: String,
    val episodeLabel: String,
    val url: String,
    val qualityLabel: String,
    val height: Int,
    val sizeBytes: Long,
    val durationSeconds: Double
)

data class CinemaDetail(
    val identifier: String,
    val title: String,
    val year: String,
    val description: String,
    val posterUrl: String,
    val genres: List<String>,
    val runtimeLabel: String,
    val primaryStreams: List<CinemaVideoFile>,
    val episodes: List<CinemaVideoFile>
)
