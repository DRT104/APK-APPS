package com.example.data

import android.content.Context
import androidx.datastore.core.DataStore
import androidx.datastore.preferences.core.Preferences
import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.floatPreferencesKey
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import com.example.model.UserPreferences
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map

private val Context.dataStore: DataStore<Preferences> by preferencesDataStore(name = "drt_preferences")

class PreferencesRepository(private val context: Context) {

    private object Keys {
        val PORTAL_URL = stringPreferencesKey("portal_url")
        val NIGHT_DIM_ENABLED = booleanPreferencesKey("night_dim_enabled")
        val NIGHT_DIM_INTENSITY = floatPreferencesKey("night_dim_intensity")
        val FAST_STARTUP = booleanPreferencesKey("fast_startup")
        val WIFI_ONLY = booleanPreferencesKey("wifi_only_downloads")
        val PREFERRED_QUALITY = stringPreferencesKey("preferred_quality")
        val PREFERRED_AUDIO = stringPreferencesKey("preferred_audio")
    }

    val preferences: Flow<UserPreferences> = context.dataStore.data.map { prefs ->
        UserPreferences(
            portalUrl = prefs[Keys.PORTAL_URL]?.takeIf { it.isNotBlank() }
                ?: UserPreferences.DEFAULT_PORTAL_URL,
            nightDimEnabled = prefs[Keys.NIGHT_DIM_ENABLED] ?: false,
            nightDimIntensity = (prefs[Keys.NIGHT_DIM_INTENSITY] ?: 0.35f).coerceIn(0.1f, 0.8f),
            fastStartup = prefs[Keys.FAST_STARTUP] ?: false,
            wifiOnlyDownloads = prefs[Keys.WIFI_ONLY] ?: false,
            preferredQuality = prefs[Keys.PREFERRED_QUALITY] ?: "Auto",
            preferredAudio = prefs[Keys.PREFERRED_AUDIO] ?: ""
        )
    }

    suspend fun setPortalUrl(url: String) {
        val normalized = normalizePortalUrl(url)
        context.dataStore.edit { it[Keys.PORTAL_URL] = normalized }
    }

    suspend fun setNightDimEnabled(enabled: Boolean) {
        context.dataStore.edit { it[Keys.NIGHT_DIM_ENABLED] = enabled }
    }

    suspend fun setNightDimIntensity(intensity: Float) {
        context.dataStore.edit { it[Keys.NIGHT_DIM_INTENSITY] = intensity.coerceIn(0.1f, 0.8f) }
    }

    suspend fun setFastStartup(enabled: Boolean) {
        context.dataStore.edit { it[Keys.FAST_STARTUP] = enabled }
    }

    suspend fun setWifiOnlyDownloads(enabled: Boolean) {
        context.dataStore.edit { it[Keys.WIFI_ONLY] = enabled }
    }

    suspend fun setPreferredQuality(quality: String) {
        context.dataStore.edit { it[Keys.PREFERRED_QUALITY] = quality }
    }

    suspend fun setPreferredAudio(audio: String) {
        context.dataStore.edit { it[Keys.PREFERRED_AUDIO] = audio }
    }

    private fun normalizePortalUrl(raw: String): String {
        val trimmed = raw.trim()
        if (trimmed.isEmpty()) return UserPreferences.DEFAULT_PORTAL_URL
        return if (trimmed.startsWith("http://") || trimmed.startsWith("https://")) {
            trimmed
        } else {
            "https://$trimmed"
        }
    }
}
