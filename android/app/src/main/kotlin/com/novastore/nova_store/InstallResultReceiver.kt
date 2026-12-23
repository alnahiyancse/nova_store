package com.novastore.nova_store

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.pm.PackageInstaller
import android.os.Build

/**
 * Receives real status callbacks from Android's [PackageInstaller] session API
 * and forwards them to [NovaPackageInstaller.eventSink] on the main thread.
 */
class InstallResultReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val status = intent.getIntExtra(
            PackageInstaller.EXTRA_STATUS,
            PackageInstaller.STATUS_FAILURE,
        )
        val packageName = intent.getStringExtra(EXTRA_PACKAGE_NAME)
            ?: intent.getStringExtra(PackageInstaller.EXTRA_PACKAGE_NAME)
            ?: ""
        val sessionId = intent.getIntExtra(PackageInstaller.EXTRA_SESSION_ID, -1)
        val message = intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE)

        when (status) {
            PackageInstaller.STATUS_PENDING_USER_ACTION -> {
                val confirmIntent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                    intent.getParcelableExtra(Intent.EXTRA_INTENT, Intent::class.java)
                } else {
                    @Suppress("DEPRECATION")
                    intent.getParcelableExtra(Intent.EXTRA_INTENT)
                }
                if (confirmIntent != null) {
                    confirmIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                    context.startActivity(confirmIntent)
                }
                NovaPackageInstaller.emitEvent(
                    packageName = packageName,
                    status = "pending_user_action",
                    sessionId = sessionId,
                    message = "Waiting for user confirmation",
                )
            }

            PackageInstaller.STATUS_SUCCESS -> {
                NovaPackageInstaller.emitEvent(
                    packageName = packageName,
                    status = "success",
                    sessionId = sessionId,
                    message = "Installation succeeded",
                )
            }

            PackageInstaller.STATUS_FAILURE_ABORTED -> {
                NovaPackageInstaller.emitEvent(
                    packageName = packageName,
                    status = "aborted",
                    sessionId = sessionId,
                    message = message ?: "Installation cancelled by user",
                )
            }

            else -> {
                NovaPackageInstaller.emitEvent(
                    packageName = packageName,
                    status = "failure",
                    sessionId = sessionId,
                    message = message ?: "Installation failed (code $status)",
                )
            }
        }
    }

    companion object {
        const val ACTION_INSTALL_RESULT = "com.novastore.nova_store.INSTALL_RESULT"
        const val EXTRA_PACKAGE_NAME = "com.novastore.nova_store.EXTRA_PACKAGE_NAME"
    }
}
