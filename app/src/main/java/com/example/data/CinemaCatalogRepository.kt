package com.example.data

import com.example.model.CatalogCategory
import com.example.model.CinemaDetail
import com.example.model.CinemaSection
import com.example.model.CinemaTitle
import com.example.model.CinemaVideoFile
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.async
import kotlinx.coroutines.awaitAll
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder
import java.util.Locale
import java.util.concurrent.ConcurrentHashMap

class CinemaCatalogRepository {

    private val detailCache = ConcurrentHashMap<String, CinemaDetail>()

    suspend fun loadHomeSections(): List<CinemaSection> = coroutineScope {
        val sectionSpecs = listOf(
            "Popular Cinema" to CatalogCategory.FEATURE_FILMS,
            "Film Noir & Thrillers" to CatalogCategory.FILM_NOIR,
            "Sci-Fi & Mystery" to CatalogCategory.SCI_FI,
            "Animation & Shorts" to CatalogCategory.ANIMATION,
            "Classic Series & TV" to CatalogCategory.CLASSIC_TV
        )

        sectionSpecs.map { (title, category) ->
            async(Dispatchers.IO) {
                val items = queryCatalog(
                    query = "",
                    category = category,
                    rows = 12
                )
                CinemaSection(title = title, category = category, items = items)
            }
        }.awaitAll().filter { it.items.isNotEmpty() }
    }

    suspend fun searchCatalog(
        query: String,
        category: CatalogCategory,
        rows: Int = 24
    ): List<CinemaTitle> = withContext(Dispatchers.IO) {
        queryCatalog(query = query, category = category, rows = rows)
    }

    suspend fun loadTitleDetail(identifier: String): CinemaDetail = withContext(Dispatchers.IO) {
        detailCache[identifier]?.let { return@withContext it }

        val url = "https://archive.org/metadata/${URLEncoder.encode(identifier, "UTF-8")}"
        val raw = fetchJsonString(url) ?: throw IllegalStateException("Unable to load title details")
        val root = JSONObject(raw)
        val meta = root.optJSONObject("metadata") ?: JSONObject()

        val title = meta.optString("title", identifier).ifBlank { identifier }
        val year = meta.optString("year", "")
        val rawDesc = meta.optString("description", "")
        val cleanDesc = rawDesc.replace(Regex("<[^>]*>"), " ")
            .replace(Regex("\\s+"), " ")
            .trim()
            .ifBlank { "Public cinema feature available for instant streaming and offline download." }

        val subjects = buildList {
            val subAny = meta.opt("subject")
            when (subAny) {
                is org.json.JSONArray -> {
                    for (i in 0 until minOf(subAny.length(), 5)) {
                        val s = subAny.optString(i).trim()
                        if (s.isNotBlank()) add(s)
                    }
                }
                is String -> {
                    subAny.split(";", ",").take(5).forEach { part ->
                        if (part.trim().isNotBlank()) add(part.trim())
                    }
                }
            }
        }

        val filesArr = root.optJSONArray("files")
        val mp4Files = mutableListOf<CinemaVideoFile>()
        if (filesArr != null) {
            for (i in 0 until filesArr.length()) {
                val f = filesArr.optJSONObject(i) ?: continue
                val name = f.optString("name", "")
                if (!name.endsWith(".mp4", ignoreCase = true)) continue
                val format = f.optString("format", "")
                val height = f.optString("height", "").toIntOrNull() ?: 0
                val size = f.optString("size", "").toLongOrNull() ?: 0L
                val lengthSec = f.optString("length", "").toDoubleOrNull() ?: 0.0

                val encodedName = name.split("/").joinToString("/") { seg ->
                    URLEncoder.encode(seg, "UTF-8").replace("+", "%20")
                }
                val fileUrl = "https://archive.org/download/$identifier/$encodedName"
                val epLabel = extractEpisodeLabel(name)
                val cleanEpTitle = name.substringAfterLast("/")
                    .substringBeforeLast(".")
                    .replace('_', ' ')
                    .trim()

                val qLabel = when {
                    height >= 1080 -> "1080p HD"
                    height >= 720 -> "720p HD"
                    height >= 480 -> "480p SD"
                    height > 0 -> "${height}p"
                    format.contains("512Kb", ignoreCase = true) -> "Compact (512kbps)"
                    else -> "Standard MP4"
                }

                mp4Files.add(
                    CinemaVideoFile(
                        name = name,
                        displayTitle = cleanEpTitle,
                        episodeLabel = epLabel,
                        url = fileUrl,
                        qualityLabel = qLabel,
                        height = height,
                        sizeBytes = size,
                        durationSeconds = lengthSec
                    )
                )
            }
        }

        // Group into episodes if multiple distinct episodes exist, otherwise quality variants of a single movie
        val distinctEpisodes = mp4Files
            .groupBy { normalizeBaseFileKey(it.name) }
            .values
            .map { variants ->
                variants.sortedByDescending { it.height * 1_000_000L + it.sizeBytes }.first()
            }
            .sortedBy { it.name.lowercase(Locale.US) }

        val isSeries = distinctEpisodes.size > 1 &&
            distinctEpisodes.any { it.episodeLabel.isNotBlank() || distinctEpisodes.size >= 3 }

        val primaryStreams = if (isSeries) {
            listOfNotNull(distinctEpisodes.firstOrNull())
        } else {
            mp4Files.sortedByDescending { it.height * 1_000_000L + it.sizeBytes }
        }

        val totalSec = primaryStreams.firstOrNull()?.durationSeconds ?: 0.0
        val runtimeLabel = if (totalSec > 60.0) {
            val mins = (totalSec / 60).toInt()
            if (mins >= 60) "${mins / 60}h ${mins % 60}m" else "${mins}m"
        } else {
            meta.optString("runtime", "")
        }

        val detail = CinemaDetail(
            identifier = identifier,
            title = title,
            year = year,
            description = cleanDesc,
            posterUrl = "https://archive.org/services/img/$identifier",
            genres = subjects,
            runtimeLabel = runtimeLabel,
            primaryStreams = primaryStreams,
            episodes = if (isSeries) distinctEpisodes else emptyList()
        )
        detailCache[identifier] = detail
        detail
    }

    fun clearCache() {
        detailCache.clear()
    }

    private fun queryCatalog(
        query: String,
        category: CatalogCategory,
        rows: Int
    ): List<CinemaTitle> {
        val cleanQ = query.trim()
        val filterSafe = "mediatype:(movies) AND format:(\"h.264\") -title:\"sex\" -subject:\"exploitation\""
        val fullQuery = if (cleanQ.isNotEmpty()) {
            val safeTerm = cleanQ.replace("\"", "")
            "(title:(\"$safeTerm\") OR subject:(\"$safeTerm\") OR description:(\"$safeTerm\")) AND ${category.queryClause} AND $filterSafe"
        } else {
            "${category.queryClause} AND $filterSafe"
        }

        val url = buildString {
            append("https://archive.org/advancedsearch.php?q=")
            append(URLEncoder.encode(fullQuery, "UTF-8"))
            append("&fl[]=identifier&fl[]=title&fl[]=year&fl[]=description&fl[]=downloads")
            append("&sort[]=downloads+desc")
            append("&rows=$rows&output=json")
        }

        val raw = fetchJsonString(url) ?: return emptyList()
        return runCatching {
            val root = JSONObject(raw)
            val docs = root.getJSONObject("response").getJSONArray("docs")
            buildList {
                for (i in 0 until docs.length()) {
                    val doc = docs.getJSONObject(i)
                    val id = doc.optString("identifier", "").trim()
                    val title = doc.optString("title", "").trim()
                    if (id.isEmpty() || title.isEmpty()) continue
                    val year = doc.optString("year", "")
                    val desc = doc.optString("description", "")
                        .replace(Regex("<[^>]*>"), " ")
                        .replace(Regex("\\s+"), " ")
                        .trim()
                    add(
                        CinemaTitle(
                            identifier = id,
                            title = title,
                            year = year,
                            description = desc,
                            posterUrl = "https://archive.org/services/img/$id",
                            categoryLabel = category.label,
                            downloadsCount = doc.optLong("downloads", 0L)
                        )
                    )
                }
            }
        }.getOrDefault(emptyList())
    }

    private fun normalizeBaseFileKey(name: String): String {
        return name.substringAfterLast("/")
            .removeSuffix(".ia.mp4")
            .removeSuffix("_512kb.mp4")
            .removeSuffix(".mp4")
            .lowercase(Locale.US)
    }

    private fun extractEpisodeLabel(name: String): String {
        val match = Regex("""S\d{1,2}E\d{1,2}|Episode\s*\d+|Ep\.?\s*\d+""", RegexOption.IGNORE_CASE)
            .find(name)
        return match?.value?.uppercase(Locale.US) ?: ""
    }

    private fun fetchJsonString(url: String): String? {
        return runCatching {
            val conn = (URL(url).openConnection() as HttpURLConnection).apply {
                connectTimeout = 10_000
                readTimeout = 12_000
                instanceFollowRedirects = true
                setRequestProperty("User-Agent", "DRT-Android/1.1")
            }
            conn.inputStream.bufferedReader().use { it.readText() }
        }.getOrNull()
    }
}
