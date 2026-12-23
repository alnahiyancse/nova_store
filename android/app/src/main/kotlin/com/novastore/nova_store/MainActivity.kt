package com.novastore.nova_store

import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {
    private val ioExecutor = Executors.newCachedThreadPool()

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            INSTALLER_EVENT_CHANNEL,
        ).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    NovaPackageInstaller.eventSink = events
                }

                override fun onCancel(arguments: Any?) {
                    NovaPackageInstaller.eventSink = null
                }
            },
        )

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            PLATFORM_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "canRequestPackageInstalls" -> {
                    result.success(AppManagerHelper.canRequestPackageInstalls(this))
                }

                "openInstallPermissionSettings" -> {
                    AppManagerHelper.openInstallPermissionSettings(this)
                    result.success(null)
                }

                "installApk" -> {
                    val apkPath = call.argument<String>("apkPath")
                    val packageName = call.argument<String>("packageName")
                    if (apkPath.isNullOrBlank() || packageName.isNullOrBlank()) {
                        result.error("INVALID_ARGS", "apkPath and packageName required", null)
                        return@setMethodCallHandler
                    }
                    ioExecutor.execute {
                        try {
                            val ok = NovaPackageInstaller.installApk(this, apkPath, packageName)
                            runOnUiThread { result.success(ok) }
                        } catch (e: Exception) {
                            runOnUiThread {
                                result.error("INSTALL_FAILED", e.message, null)
                            }
                        }
                    }
                }

                "uninstallApp" -> {
                    val packageName = call.argument<String>("packageName") ?: ""
                    AppManagerHelper.uninstallApp(this, packageName)
                    result.success(null)
                }

                "launchApp" -> {
                    val packageName = call.argument<String>("packageName") ?: ""
                    result.success(AppManagerHelper.launchApp(this, packageName))
                }

                "openAppSettings" -> {
                    val packageName = call.argument<String>("packageName") ?: ""
                    AppManagerHelper.openAppSettings(this, packageName)
                    result.success(null)
                }

                "getInstalledApps" -> {
                    val includeSystem = call.argument<Boolean>("includeSystem") ?: false
                    val includeIcons = call.argument<Boolean>("includeIcons") ?: true
                    ioExecutor.execute {
                        try {
                            val apps = AppManagerHelper.getInstalledApps(
                                this,
                                includeSystem,
                                includeIcons,
                            )
                            runOnUiThread { result.success(apps) }
                        } catch (e: Exception) {
                            runOnUiThread {
                                result.error("QUERY_FAILED", e.message, null)
                            }
                        }
                    }
                }

                "getApkArchiveInfo" -> {
                    val apkPath = call.argument<String>("apkPath") ?: ""
                    ioExecutor.execute {
                        val info = AppManagerHelper.getApkArchiveInfo(this, apkPath)
                        runOnUiThread { result.success(info) }
                    }
                }

                "verifyJarSignature" -> {
                    val jarPath = call.argument<String>("jarPath") ?: ""
                    val expected = call.argument<String>("expectedFingerprint")
                    ioExecutor.execute {
                        val verification = JarSignatureVerifier.verify(jarPath, expected)
                        runOnUiThread { result.success(verification) }
                    }
                }

                "getAndroidSdkInt" -> {
                    result.success(Build.VERSION.SDK_INT)
                }

                else -> result.notImplemented()
            }
        }
    }

    override fun onDestroy() {
        ioExecutor.shutdown()
        super.onDestroy()
    }

    companion object {
        private const val PLATFORM_CHANNEL = "com.novastore.nova_store/platform"
        private const val INSTALLER_EVENT_CHANNEL = "com.novastore.nova_store/installer_events"
    }
}
