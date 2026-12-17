package com.example.download

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

class TransferActionsReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val downloadId = intent.getStringExtra(HlsDownloadService.EXTRA_DOWNLOAD_ID) ?: return
        when (intent.action) {
            ACTION_PAUSE -> HlsDownloadService.pause(context, downloadId)
            ACTION_RESUME -> HlsDownloadService.resume(context, downloadId)
            ACTION_CANCEL -> HlsDownloadService.cancel(context, downloadId)
        }
    }

    companion object {
        const val ACTION_PAUSE = "com.example.download.ACTION_PAUSE"
        const val ACTION_RESUME = "com.example.download.ACTION_RESUME"
        const val ACTION_CANCEL = "com.example.download.ACTION_CANCEL"
    }
}
