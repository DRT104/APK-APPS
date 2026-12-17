# DRT (Kotlin & Jetpack Compose)

Native Android rewrite of the DRT streaming and offline cinema application using **Kotlin**, **Jetpack Compose**, **Material 3**, and **Media3 ExoPlayer**.

## Implemented Features

- **Startup & Offline Routing**: Plays the branded intro sequence (with optional skip/fast-startup preference) and checks network connectivity, routing directly to Offline Downloads when offline.
- **Streaming WebView Browser & Embedded Cinema Controls**: Loads the configurable streaming portal (`https://netmirror.app` by default), injects `drt-embedded-controls.js` for native playback transport, seekbar, ±10s double-tap skip, speed (0.5x–2.0x), fit/fill aspect ratio, audio/subtitle track sheet, sleep timer, lock screen, Picture-in-Picture, and left/right edge brightness/volume swipe meters.
- **Download Options & HLS Manifest Parser**: Inspects `.m3u8` master/media playlists and direct `.mp4`/`.webm` links to list video quality variants, audio tracks, and estimated download sizes.
- **Background HLS & Direct File Download Service**: Foreground `dataSync` service (`HlsDownloadService`) with notification Pause/Resume/Cancel actions (`TransferActionsReceiver`), HTTP Range resume, local `.m3u8` playlist rewriting, and poster frame extraction.
- **Offline Downloads Library & Native Offline Player**: Filterable library (`All`, `Movies`, `Series`, `Active`) with series grouping, circular transfer progress rings, storage usage display, embedded `LocalHlsServer`, and Media3 `ExoPlayer` cinema playback with Skip Intro, Next Episode, Night Dim overlay, and resume position persistence.
