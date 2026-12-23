package com.novastore.nova_store

import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageInstaller
import android.os.Build
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.EventChannel
import java.io.File
import java.io.FileInputStream

/**
 * Official Android [PackageInstaller] session-based APK installer.
 * Streams the verified APK file directly into a PackageInstaller session and
 * commits it with a [PendingIntent] targeting [InstallResultReceiver].
 */
object NovaPackageInstaller {
    private val mainHandler = Handler(Looper.getMainLooper())
    @Volatile
    var eventSink: EventChannel.EventSink? = null

    fun emitEvent(
        packageName: String,
        status: String,
        sessionId: Int,
        message: String? = null,
    ) {
        mainHandler.post {
            eventSink?.success(
                mapOf(
                    "packageName" to packageName,
                    "status" to status,
                    "sessionId" to sessionId,
                    "message" to message,
                ),
            )
        }
    }

    fun installApk(context: Context, apkPath: String, packageName: String): Boolean {
        val apkFile = File(apkPath)
        if (!apkFile.exists() || !apkFile.isFile) {
            throw IllegalArgumentException("APK file not found: $apkPath")
        }

        val packageInstaller = context.packageManager.packageInstaller
        val params = PackageInstaller.SessionParams(
            PackageInstaller.SessionParams.MODE_FULL_INSTALL,
        ).apply {
            setAppPackageName(packageName)
            setSize(apkFile.length())
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                setRequireUserAction(PackageInstaller.SessionParams.USER_ACTION_REQUIRED)
            }
        }

        val sessionId = packageInstaller.createSession(params)
        packageInstaller.openSession(sessionId).use { session ->
            session.openWrite("base.apk", 0, apkFile.length()).use { out ->
                FileInputStream(apkFile).use { input ->
                    val buffer = ByteArray(64 * 1024)
                    var read: Int
                    while (input.read(buffer).also { read = it } != -1) {
                        out.write(buffer, 0, read)
                    }
                    session.fsync(out)
                }
            }

            val intent = Intent(context, InstallResultReceiver::class.java).apply {
                action = InstallResultReceiver.ACTION_INSTALL_RESULT
                putExtra(InstallResultReceiver.EXTRA_PACKAGE_NAME, packageName)
            }

            val flags = PendingIntent.FLAG_UPDATE_CURRENT or
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    PendingIntent.FLAG_MUTABLE
                } else {
                    0
                }

            val pendingIntent = PendingIntent.getBroadcast(
                context,
                sessionId,
                intent,
                flags,
            )

            session.commit(pendingIntent.intentSender)
        }

        return true
    }
}
