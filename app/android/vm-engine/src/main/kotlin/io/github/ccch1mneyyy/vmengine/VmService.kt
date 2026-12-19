package io.github.ccch1mneyyy.vmengine

import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.IBinder

/** M1 stub: the :vm process host for the future Android VM engine. */
class VmService : Service() {
    override fun onCreate() {
        super.onCreate()
        running = true
    }

    override fun onDestroy() {
        running = false
        super.onDestroy()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int = START_STICKY

    override fun onBind(intent: Intent?): IBinder? = null

    companion object {
        @Volatile
        var running: Boolean = false

        fun start(context: Context) {
            try {
                context.startService(Intent(context, VmService::class.java))
            } catch (_: Throwable) {
            }
        }
    }
}
