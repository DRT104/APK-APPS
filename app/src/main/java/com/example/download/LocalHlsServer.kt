package com.example.download

import java.io.BufferedInputStream
import java.io.BufferedReader
import java.io.File
import java.io.InputStreamReader
import java.io.RandomAccessFile
import java.net.InetAddress
import java.net.ServerSocket
import java.net.Socket
import java.util.Locale
import java.util.concurrent.Executors

/**
 * Lightweight localhost HTTP server for serving offline HLS manifests and segments
 * to ExoPlayer/Media3 cleanly over http://127.0.0.1:<port>/...
 */
class LocalHlsServer(private val rootDir: File) {

    private var serverSocket: ServerSocket? = null
    private val executor = Executors.newCachedThreadPool()
    @Volatile
    private var running = false
    @Volatile
    var port: Int = 0
        private set

    fun ensureStarted(): Int {
        if (running && port > 0) return port
        synchronized(this) {
            if (running && port > 0) return port
            val socket = ServerSocket(0, 32, InetAddress.getByName("127.0.0.1"))
            serverSocket = socket
            port = socket.localPort
            running = true
            executor.execute { acceptLoop(socket) }
            return port
        }
    }

    fun urlForLocalFile(file: File): String {
        val activePort = ensureStarted()
        val rel = file.relativeTo(rootDir).invariantSeparatorsPath
        return "http://127.0.0.1:$activePort/$rel"
    }

    fun stop() {
        running = false
        runCatching { serverSocket?.close() }
        serverSocket = null
        port = 0
    }

    private fun acceptLoop(socket: ServerSocket) {
        while (running && !socket.isClosed) {
            try {
                val client = socket.accept()
                executor.execute { handleClient(client) }
            } catch (_: Exception) {
                if (!running) break
            }
        }
    }

    private fun handleClient(client: Socket) {
        client.use { sock ->
            sock.soTimeout = 10_000
            val reader = BufferedReader(InputStreamReader(BufferedInputStream(sock.getInputStream())))
            val requestLine = reader.readLine() ?: return
            val parts = requestLine.split(" ")
            if (parts.size < 2) return
            val rawPath = parts[1].substringBefore("?").trimStart('/')

            var rangeHeader: String? = null
            while (true) {
                val line = reader.readLine() ?: break
                if (line.isEmpty()) break
                if (line.startsWith("Range:", ignoreCase = true)) {
                    rangeHeader = line.substringAfter(":").trim()
                }
            }

            val requestedFile = File(rootDir, rawPath).canonicalFile
            val canonicalRoot = rootDir.canonicalFile
            if (!requestedFile.path.startsWith(canonicalRoot.path) || !requestedFile.exists() || !requestedFile.isFile) {
                val out = sock.getOutputStream()
                out.write("HTTP/1.1 404 Not Found\r\nContent-Length: 0\r\nConnection: close\r\n\r\n".toByteArray())
                out.flush()
                return
            }

            val totalLen = requestedFile.length()
            val mime = guessMime(requestedFile.name)
            val out = sock.getOutputStream()

            if (rangeHeader != null && rangeHeader.startsWith("bytes=")) {
                val rangeSpec = rangeHeader.removePrefix("bytes=")
                val bounds = rangeSpec.split("-")
                val start = bounds.getOrNull(0)?.toLongOrNull() ?: 0L
                val end = bounds.getOrNull(1)?.toLongOrNull()?.coerceAtMost(totalLen - 1) ?: (totalLen - 1)
                if (start > end || start < 0 || start >= totalLen) {
                    out.write("HTTP/1.1 416 Range Not Satisfiable\r\nContent-Range: bytes */$totalLen\r\nConnection: close\r\n\r\n".toByteArray())
                    out.flush()
                    return
                }
                val contentLen = end - start + 1
                val header = buildString {
                    append("HTTP/1.1 206 Partial Content\r\n")
                    append("Content-Type: $mime\r\n")
                    append("Accept-Ranges: bytes\r\n")
                    append("Content-Length: $contentLen\r\n")
                    append("Content-Range: bytes $start-$end/$totalLen\r\n")
                    append("Connection: close\r\n\r\n")
                }
                out.write(header.toByteArray())
                RandomAccessFile(requestedFile, "r").use { raf ->
                    raf.seek(start)
                    val buf = ByteArray(16 * 1024)
                    var remaining = contentLen
                    while (remaining > 0) {
                        val read = raf.read(buf, 0, minOf(buf.size.toLong(), remaining).toInt())
                        if (read <= 0) break
                        out.write(buf, 0, read)
                        remaining -= read
                    }
                }
                out.flush()
            } else {
                val header = buildString {
                    append("HTTP/1.1 200 OK\r\n")
                    append("Content-Type: $mime\r\n")
                    append("Accept-Ranges: bytes\r\n")
                    append("Content-Length: $totalLen\r\n")
                    append("Connection: close\r\n\r\n")
                }
                out.write(header.toByteArray())
                requestedFile.inputStream().use { input ->
                    val buf = ByteArray(16 * 1024)
                    while (true) {
                        val read = input.read(buf)
                        if (read <= 0) break
                        out.write(buf, 0, read)
                    }
                }
                out.flush()
            }
        }
    }

    private fun guessMime(name: String): String {
        val low = name.lowercase(Locale.US)
        return when {
            low.endsWith(".m3u8") -> "application/vnd.apple.mpegurl"
            low.endsWith(".ts") -> "video/mp2t"
            low.endsWith(".m4s") -> "video/iso.segment"
            low.endsWith(".mp4") -> "video/mp4"
            low.endsWith(".webm") -> "video/webm"
            low.endsWith(".aac") -> "audio/aac"
            low.endsWith(".key") -> "application/octet-stream"
            else -> "application/octet-stream"
        }
    }
}
